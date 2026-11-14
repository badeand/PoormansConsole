// vst3host~ — a small VST3 host for Max / Max for Live (macOS)
//
// Loads one VST3 effect, runs its audio, lets you set/read parameters,
// opens the plug-in's own editor, saves/restores its full state, and
// reports gain reduction via the PreSonus IGainReductionInfo extension.
//
// Inlets : 1 in L, 2 in R, 3 sidechain L, 4 sidechain R  (+ messages in inlet 1)
// Outlets: 1 out L, 2 out R, 3 gain reduction (float, dB, <= 0), 4 info (messages)

#include <algorithm>
#include <atomic>
#include <cmath>
#include <cstdlib>
#include <cstring>
#include <memory>
#include <mutex>
#include <string>
#include <thread>
#include <unordered_map>
#include <vector>
#include <unistd.h>

#include "public.sdk/source/vst/hosting/module.h"
#include "public.sdk/source/vst/hosting/plugprovider.h"
#include "public.sdk/source/vst/hosting/hostclasses.h"
#include "public.sdk/source/vst/hosting/processdata.h"
#include "public.sdk/source/vst/hosting/parameterchanges.h"
#include "public.sdk/source/vst/utility/stringconvert.h"
#include "public.sdk/source/common/memorystream.h"
#include "pluginterfaces/base/ibstream.h"
#include "pluginterfaces/gui/iplugview.h"
#include "pluginterfaces/vst/ivstaudioprocessor.h"
#include "pluginterfaces/vst/ivstcomponent.h"
#include "pluginterfaces/vst/ivsteditcontroller.h"
#include "pluginterfaces/vst/ivstprocesscontext.h"
#include "pluginterfaces/vst/vstspeaker.h"

#include "ipslgainreduction.h" // PreSonus extension (public domain), fetched by CMake
#include "editor_mac.h"

// Max headers last: they define a few macros we don't want leaking into the SDK headers.
#include "ext.h"
#include "ext_obex.h"
#include "ext_systhread.h"
#include "z_dsp.h"

using namespace Steinberg;
using namespace Steinberg::Vst;

//------------------------------------------------------------------------
// helpers
//------------------------------------------------------------------------
namespace {

struct ParamMsg
{
	ParamID id;
	ParamValue value;
};

// Single-producer / single-consumer ring. Producers on the Max side are
// serialised with a mutex; the audio thread only ever pops (or only pushes).
template <size_t N>
struct Fifo
{
	ParamMsg buf[N];
	std::atomic<size_t> w {0}, r {0};

	bool push (const ParamMsg& m)
	{
		size_t wi = w.load (std::memory_order_relaxed);
		size_t next = (wi + 1) % N;
		if (next == r.load (std::memory_order_acquire))
			return false; // full: drop
		buf[wi] = m;
		w.store (next, std::memory_order_release);
		return true;
	}
	bool pop (ParamMsg& m)
	{
		size_t ri = r.load (std::memory_order_relaxed);
		if (ri == w.load (std::memory_order_acquire))
			return false;
		m = buf[ri];
		r.store ((ri + 1) % N, std::memory_order_release);
		return true;
	}
	void clear () { r.store (w.load ()); }
};

const char* kB64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";

std::string b64encode (const uint8_t* d, size_t n)
{
	std::string out;
	out.reserve ((n + 2) / 3 * 4);
	for (size_t i = 0; i < n; i += 3)
	{
		uint32_t v = d[i] << 16;
		if (i + 1 < n) v |= d[i + 1] << 8;
		if (i + 2 < n) v |= d[i + 2];
		out += kB64[(v >> 18) & 63];
		out += kB64[(v >> 12) & 63];
		out += (i + 1 < n) ? kB64[(v >> 6) & 63] : '=';
		out += (i + 2 < n) ? kB64[v & 63] : '=';
	}
	return out;
}

std::vector<uint8_t> b64decode (const std::string& s)
{
	int T[256];
	for (int& t : T) t = -1;
	for (int i = 0; i < 64; ++i) T[(unsigned char)kB64[i]] = i;
	std::vector<uint8_t> out;
	uint32_t v = 0;
	int bits = 0;
	for (unsigned char c : s)
	{
		if (T[c] < 0) continue; // skips '=' and whitespace
		v = (v << 6) | T[c];
		bits += 6;
		if (bits >= 8)
		{
			bits -= 8;
			out.push_back ((v >> bits) & 0xFF);
		}
	}
	return out;
}

std::string resolvePluginPath (const std::string& s)
{
	if (s.find ('/') != std::string::npos)
		return s;
	std::string name = s;
	if (name.size () < 5 || name.substr (name.size () - 5) != ".vst3")
		name += ".vst3";
	std::vector<std::string> candidates;
	if (const char* home = getenv ("HOME"))
		candidates.push_back (std::string (home) + "/Library/Audio/Plug-Ins/VST3/" + name);
	candidates.push_back ("/Library/Audio/Plug-Ins/VST3/" + name);
	for (auto& c : candidates)
		if (access (c.c_str (), F_OK) == 0)
			return c;
	return {};
}

} // namespace

//------------------------------------------------------------------------
// Max object
//------------------------------------------------------------------------
class Host;

typedef struct _vst3host
{
	t_pxobject ob;
	Host* host;
	void* outInfo;
	void* outGR;
	void* clock;
	void* qelem;
	long grinterval; // ms
} t_vst3host;

static t_class* s_class = nullptr;
static t_symbol* ps_param;
static t_symbol* ps_paraminfo;

//------------------------------------------------------------------------
class ComponentHandler : public IComponentHandler
{
public:
	explicit ComponentHandler (Host* h) : host (h) {}
	tresult PLUGIN_API beginEdit (ParamID) override { return kResultOk; }
	tresult PLUGIN_API performEdit (ParamID id, ParamValue v) override;
	tresult PLUGIN_API endEdit (ParamID) override { return kResultOk; }
	tresult PLUGIN_API restartComponent (int32 flags) override;

	tresult PLUGIN_API queryInterface (const TUID _iid, void** obj) override
	{
		QUERY_INTERFACE (_iid, obj, FUnknown::iid, IComponentHandler)
		QUERY_INTERFACE (_iid, obj, IComponentHandler::iid, IComponentHandler)
		*obj = nullptr;
		return kNoInterface;
	}
	uint32 PLUGIN_API addRef () override { return 1000; }
	uint32 PLUGIN_API release () override { return 1000; }

private:
	Host* host;
};

//------------------------------------------------------------------------
class Host
{
public:
	explicit Host (t_vst3host* o) : owner (o), handler (this) {}
	~Host () { unload (); }

	//--- lifetime (main thread) -------------------------------------------
	bool load (const std::string& nameOrPath)
	{
		unload ();
		std::string path = resolvePluginPath (nameOrPath);
		if (path.empty ())
		{
			object_error ((t_object*)owner, "plug-in not found: %s", nameOrPath.c_str ());
			return false;
		}
		std::string err;
		module = VST3::Hosting::Module::create (path, err);
		if (!module)
		{
			object_error ((t_object*)owner, "could not load %s: %s", path.c_str (), err.c_str ());
			return false;
		}
		auto factory = module->getFactory ();
		for (auto& info : factory.classInfos ())
		{
			if (info.category () != kVstAudioEffectClass)
				continue;
			provider = owned (new PlugProvider (factory, info, true));
			if (!provider->initialize ())
			{
				provider = nullptr;
				continue;
			}
			pluginName = info.name ();
			break;
		}
		if (!provider)
		{
			object_error ((t_object*)owner, "no audio effect class in %s", path.c_str ());
			module = nullptr;
			return false;
		}

		component = owned (provider->getComponent ());
		controller = owned (provider->getController ());
		FUnknownPtr<IAudioProcessor> proc (component);
		processor = proc;
		if (!component || !controller || !processor)
		{
			object_error ((t_object*)owner, "plug-in has no component/controller/processor");
			unload ();
			return false;
		}
		controller->setComponentHandler (&handler);

		// parameters
		int32 n = controller->getParameterCount ();
		params.clear ();
		idToIndex.clear ();
		for (int32 i = 0; i < n; ++i)
		{
			ParameterInfo pi {};
			controller->getParameterInfo (i, pi);
			params.push_back ({pi.id, VST3::StringConvert::convert (pi.title), pi.defaultNormalizedValue, pi.flags});
			idToIndex[pi.id] = i;
		}

		// PreSonus gain reduction: usually on the controller, try component too
		void* p = nullptr;
		if (controller->queryInterface (Presonus::IGainReductionInfo_iid, &p) == kResultOk && p)
			gr = static_cast<Presonus::IGainReductionInfo*> (p);
		else if (component->queryInterface (Presonus::IGainReductionInfo_iid, &p) == kResultOk && p)
			gr = static_cast<Presonus::IGainReductionInfo*> (p);

		activate ();

		if (!pendingState.empty ())
		{
			auto s = std::move (pendingState);
			pendingState.clear ();
			setStateBase64 (s);
		}

		t_atom a[1];
		atom_setsym (a, gensym (pluginName.c_str ()));
		outlet_anything (owner->outInfo, gensym ("loaded"), 1, a);
		atom_setlong (a, (t_atom_long)params.size ());
		outlet_anything (owner->outInfo, gensym ("numparams"), 1, a);
		atom_setlong (a, gr ? 1 : 0);
		outlet_anything (owner->outInfo, gensym ("gr_supported"), 1, a);
		reportLatency ();
		return true;
	}

	void unload ()
	{
		closeEditor ();
		deactivate ();
		if (gr)
		{
			gr->release ();
			gr = nullptr;
		}
		if (controller)
			controller->setComponentHandler (nullptr);
		processor = nullptr;
		controller = nullptr;
		component = nullptr;
		provider = nullptr;
		module = nullptr;
		params.clear ();
		idToIndex.clear ();
		toAudio.clear ();
		toMain.clear ();
	}

	bool isLoaded () const { return component != nullptr; }

	//--- audio setup (main thread) -----------------------------------------
	void prepare (double sampleRate, long blockSize)
	{
		if (sampleRate == sr && blockSize <= maxBlock && active.load ())
			return;
		sr = sampleRate;
		maxBlock = std::max (blockSize, maxBlock);
		if (isLoaded ())
			activate ();
	}

	void activate ()
	{
		deactivate ();
		if (!isLoaded ())
			return;

		int32 nIn = component->getBusCount (kAudio, kInput);
		int32 nOut = component->getBusCount (kAudio, kOutput);
		std::vector<SpeakerArrangement> ins (nIn, SpeakerArr::kStereo), outs (nOut, SpeakerArr::kStereo);
		processor->setBusArrangements (ins.data (), nIn, outs.data (), nOut);
		for (int32 b = 0; b < nIn; ++b)
			component->activateBus (kAudio, kInput, b, b < 2); // main + sidechain
		for (int32 b = 0; b < nOut; ++b)
			component->activateBus (kAudio, kOutput, b, b == 0);

		ProcessSetup setup {kRealtime, kSample32, (int32)maxBlock, sr};
		if (processor->setupProcessing (setup) != kResultOk)
			object_warn ((t_object*)owner, "setupProcessing failed");

		data.prepare (*component, (int32)maxBlock, kSample32);
		inChanges.setMaxParameters ((int32)std::max<size_t> (params.size (), 16));
		outChanges.setMaxParameters ((int32)std::max<size_t> (params.size (), 16));
		data.inputParameterChanges = &inChanges;
		data.outputParameterChanges = &outChanges;
		data.processContext = &ctx;
		data.inputEvents = nullptr;
		data.outputEvents = nullptr;
		ctx = {};
		ctx.sampleRate = sr;

		component->setActive (true);
		processor->setProcessing (true);
		processing = true;
		active.store (true);
	}

	void deactivate ()
	{
		// seq_cst on both flags (Dekker-style handshake with process())
		active.store (false);
		while (inProcess.load ())
			std::this_thread::yield ();
		if (processing)
		{
			processor->setProcessing (false);
			component->setActive (false);
			processing = false;
		}
	}

	//--- audio thread ------------------------------------------------------
	void process (double** ins, long nins, double** outs, long nouts, long n)
	{
		inProcess.store (true);
		if (!active.load () || n > maxBlock)
		{
			inProcess.store (false);
			passthrough (ins, nins, outs, nouts, n);
			return;
		}

		ParamMsg m;
		while (toAudio.pop (m))
		{
			int32 qi = 0, pi = 0;
			if (auto* q = inChanges.addParameterData (m.id, qi))
				q->addPoint (0, m.value, pi);
		}

		for (int32 b = 0; b < data.numInputs && b < 2; ++b)
		{
			auto& bus = data.inputs[b];
			bus.silenceFlags = 0;
			for (int32 c = 0; c < bus.numChannels; ++c)
			{
				float* dst = bus.channelBuffers32[c];
				long src = b * 2 + std::min (c, 1);
				if (src < nins && ins[src])
					for (long i = 0; i < n; ++i) dst[i] = (float)ins[src][i];
				else
					std::memset (dst, 0, sizeof (float) * n);
			}
		}

		data.numSamples = (int32)n;
		processor->process (data);
		ctx.continousTimeSamples += n;

		if (data.numOutputs > 0)
		{
			auto& bus = data.outputs[0];
			for (long c = 0; c < nouts; ++c)
			{
				if (bus.numChannels == 0) { std::memset (outs[c], 0, sizeof (double) * n); continue; }
				const float* src = bus.channelBuffers32[std::min<long> (c, bus.numChannels - 1)];
				for (long i = 0; i < n; ++i) outs[c][i] = src[i];
			}
		}

		for (int32 i = 0; i < outChanges.getParameterCount (); ++i)
		{
			auto* q = outChanges.getParameterData (i);
			int32 pts = q ? q->getPointCount () : 0;
			if (pts > 0)
			{
				int32 off = 0;
				ParamValue v = 0;
				q->getPoint (pts - 1, off, v);
				toMain.push ({q->getParameterId (), v});
			}
		}
		inChanges.clearQueue ();
		outChanges.clearQueue ();
		inProcess.store (false);
	}

	static void passthrough (double** ins, long nins, double** outs, long nouts, long n)
	{
		for (long c = 0; c < nouts; ++c)
		{
			if (c < nins && ins[c] != outs[c])
				std::memcpy (outs[c], ins[c], sizeof (double) * n);
			else if (c >= nins)
				std::memset (outs[c], 0, sizeof (double) * n);
		}
	}

	//--- parameters --------------------------------------------------------
	int findParam (t_atom* a) const
	{
		if (atom_gettype (a) == A_SYM)
		{
			const char* s = atom_getsym (a)->s_name;
			for (size_t i = 0; i < params.size (); ++i)
				if (strcasecmp (params[i].name.c_str (), s) == 0)
					return (int)i;
			return -1;
		}
		long i = (long)atom_getlong (a);
		return (i >= 0 && i < (long)params.size ()) ? (int)i : -1;
	}

	// any thread: queue for the processor
	void setParamToProcessor (int idx, double v)
	{
		std::lock_guard<std::mutex> lock (pushMutex);
		toAudio.push ({params[idx].id, v});
	}

	// main thread only
	void setParamToController (int idx, double v)
	{
		if (controller)
			controller->setParamNormalized (params[idx].id, v);
	}

	std::string paramDisplay (int idx, double v)
	{
		String128 s {};
		if (controller && controller->getParamStringByValue (params[idx].id, v, s) == kResultOk)
			return VST3::StringConvert::convert (s);
		return {};
	}

	void dumpParams ()
	{
		for (size_t i = 0; i < params.size (); ++i)
		{
			double v = controller->getParamNormalized (params[i].id);
			std::string disp = paramDisplay ((int)i, v);
			t_atom a[6];
			atom_setlong (a + 0, (t_atom_long)i);
			atom_setlong (a + 1, (t_atom_long)params[i].id);
			atom_setsym (a + 2, gensym (params[i].name.c_str ()));
			atom_setfloat (a + 3, v);
			atom_setsym (a + 4, gensym (disp.c_str ()));
			atom_setlong (a + 5, (params[i].flags & ParameterInfo::kIsReadOnly) ? 1 : 0);
			outlet_anything (owner->outInfo, ps_paraminfo, 6, a);
		}
	}

	void outputParam (ParamID id, double v)
	{
		auto it = idToIndex.find (id);
		if (it == idToIndex.end ())
			return;
		t_atom a[2];
		atom_setlong (a, it->second);
		atom_setfloat (a + 1, v);
		outlet_anything (owner->outInfo, ps_param, 2, a);
	}

	//--- called from the qelem on the main thread --------------------------
	void idle ()
	{
		ParamMsg m;
		while (toMain.pop (m))
		{
			if (controller)
				controller->setParamNormalized (m.id, m.value);
			outputParam (m.id, m.value);
		}
		if (latencyDirty.exchange (false))
			reportLatency ();
		if (gr && active.load ())
			outlet_float (owner->outGR, gr->getGainReductionValueInDb ());
	}

	void reportLatency ()
	{
		if (!processor)
			return;
		t_atom a;
		atom_setlong (&a, (t_atom_long)processor->getLatencySamples ());
		outlet_anything (owner->outInfo, gensym ("latency"), 1, &a);
	}

	//--- editor (main thread) ----------------------------------------------
	void openEditor ()
	{
		if (editor)
		{
			editorFront (editor);
			return;
		}
		if (!controller)
			return;
		IPlugView* v = controller->createView (ViewType::kEditor);
		if (!v)
		{
			object_error ((t_object*)owner, "plug-in has no editor");
			return;
		}
		view = owned (v);
		editor = editorOpen (v, pluginName.c_str (), &Host::onEditorClosed, this);
		if (!editor)
		{
			view = nullptr;
			object_error ((t_object*)owner, "could not open editor");
		}
	}

	void closeEditor ()
	{
		if (editor)
			editorClose (editor);
		editor = nullptr;
		view = nullptr;
	}

	static void onEditorClosed (void* ctx)
	{
		auto* h = static_cast<Host*> (ctx);
		h->editor = nullptr;
		h->view = nullptr;
	}

	//--- state (main thread) -----------------------------------------------
	// blob = [u32 compSize][comp][u32 ctrlSize][ctrl], base64-encoded
	std::string getStateBase64 ()
	{
		if (!isLoaded ())
			return {};
		MemoryStream cs, es;
		component->getState (&cs);
		controller->getState (&es);
		std::vector<uint8_t> blob;
		auto put = [&] (MemoryStream& s) {
			uint32_t n = (uint32_t)s.getSize ();
			for (int i = 0; i < 4; ++i) blob.push_back ((n >> (8 * i)) & 0xFF);
			const uint8_t* d = (const uint8_t*)s.getData ();
			blob.insert (blob.end (), d, d + n);
		};
		put (cs);
		put (es);
		return b64encode (blob.data (), blob.size ());
	}

	bool setStateBase64 (const std::string& b64)
	{
		if (!isLoaded ())
		{
			pendingState = b64; // apply after load
			return true;
		}
		auto blob = b64decode (b64);
		size_t pos = 0;
		auto take = [&] (std::vector<uint8_t>& out) {
			if (pos + 4 > blob.size ()) return false;
			uint32_t n = blob[pos] | (blob[pos + 1] << 8) | (blob[pos + 2] << 16) | ((uint32_t)blob[pos + 3] << 24);
			pos += 4;
			if (pos + n > blob.size ()) return false;
			out.assign (blob.begin () + pos, blob.begin () + pos + n);
			pos += n;
			return true;
		};
		std::vector<uint8_t> comp, ctrl;
		if (!take (comp) || !take (ctrl))
		{
			object_error ((t_object*)owner, "invalid state data");
			return false;
		}
		{
			MemoryStream s (comp.data (), (TSize)comp.size ());
			component->setState (&s);
			s.seek (0, IBStream::kIBSeekSet, nullptr);
			controller->setComponentState (&s);
		}
		if (!ctrl.empty ())
		{
			MemoryStream s (ctrl.data (), (TSize)ctrl.size ());
			controller->setState (&s);
		}
		dumpCurrentValues ();
		return true;
	}

	void dumpCurrentValues ()
	{
		for (auto& p : params)
			outputParam (p.id, controller->getParamNormalized (p.id));
	}

	//--- data ----------------------------------------------------------------
	struct Param
	{
		ParamID id;
		std::string name;
		double defaultValue;
		int32 flags;
	};

	t_vst3host* owner;
	ComponentHandler handler;

	VST3::Hosting::Module::Ptr module;
	IPtr<PlugProvider> provider;
	IPtr<IComponent> component;
	IPtr<IAudioProcessor> processor;
	IPtr<IEditController> controller;
	IPtr<IPlugView> view;
	EditorWindow* editor = nullptr;
	Presonus::IGainReductionInfo* gr = nullptr;
	std::string pluginName;

	std::vector<Param> params;
	std::unordered_map<ParamID, int> idToIndex;

	HostProcessData data;
	ParameterChanges inChanges, outChanges;
	ProcessContext ctx {};
	double sr = 44100.0;
	long maxBlock = 64;
	bool processing = false;
	std::atomic<bool> active {false};
	std::atomic<bool> inProcess {false};
	std::atomic<bool> latencyDirty {false};

	Fifo<4096> toAudio; // Max/editor -> processor
	Fifo<4096> toMain;  // processor  -> controller/outlet
	std::mutex pushMutex;
	std::string pendingState;
};

//------------------------------------------------------------------------
tresult PLUGIN_API ComponentHandler::performEdit (ParamID id, ParamValue v)
{
	// called by the editor on the main thread: forward to the processor and echo
	auto it = host->idToIndex.find (id);
	if (it != host->idToIndex.end ())
	{
		host->setParamToProcessor (it->second, v);
		host->outputParam (id, v);
	}
	return kResultOk;
}

tresult PLUGIN_API ComponentHandler::restartComponent (int32 flags)
{
	if (flags & kLatencyChanged)
		host->latencyDirty.store (true);
	if (flags & kParamValuesChanged)
		host->dumpCurrentValues ();
	return kResultOk;
}

//------------------------------------------------------------------------
// Max glue
//------------------------------------------------------------------------
static void vst3host_doplug (t_vst3host* x, t_symbol* s, long argc, t_atom* argv)
{
	if (argc < 1 || atom_gettype (argv) != A_SYM)
	{
		object_error ((t_object*)x, "plug: expects a plug-in name or path");
		return;
	}
	x->host->load (atom_getsym (argv)->s_name);
}

static void vst3host_plug (t_vst3host* x, t_symbol* s, long argc, t_atom* argv)
{
	defer_low (x, (method)vst3host_doplug, s, (short)argc, argv);
}

static void vst3host_ctrlparam (t_vst3host* x, t_symbol* s, long argc, t_atom* argv)
{
	if (argc >= 2)
		x->host->setParamToController ((int)atom_getlong (argv), atom_getfloat (argv + 1));
}

// param <index|name> <0..1>
static void vst3host_param (t_vst3host* x, t_symbol* s, long argc, t_atom* argv)
{
	Host* h = x->host;
	if (!h->isLoaded () || argc < 2)
		return;
	int idx = h->findParam (argv);
	if (idx < 0)
	{
		object_error ((t_object*)x, "unknown parameter");
		return;
	}
	double v = std::min (1.0, std::max (0.0, (double)atom_getfloat (argv + 1)));
	h->setParamToProcessor (idx, v);
	if (systhread_ismainthread ())
		h->setParamToController (idx, v);
	else
	{
		t_atom a[2];
		atom_setlong (a, idx);
		atom_setfloat (a + 1, v);
		defer_low (x, (method)vst3host_ctrlparam, nullptr, 2, a);
	}
}

static void vst3host_doparams (t_vst3host* x, t_symbol*, long, t_atom*)
{
	if (x->host->isLoaded ())
		x->host->dumpParams ();
}

static void vst3host_params (t_vst3host* x)
{
	defer_low (x, (method)vst3host_doparams, nullptr, 0, nullptr);
}

static void vst3host_doopen (t_vst3host* x, t_symbol*, long, t_atom*) { x->host->openEditor (); }
static void vst3host_open (t_vst3host* x) { defer_low (x, (method)vst3host_doopen, nullptr, 0, nullptr); }
static void vst3host_doclose (t_vst3host* x, t_symbol*, long, t_atom*) { x->host->closeEditor (); }
static void vst3host_wclose (t_vst3host* x) { defer_low (x, (method)vst3host_doclose, nullptr, 0, nullptr); }
static void vst3host_dblclick (t_vst3host* x) { vst3host_open (x); }

// pattr / Max for Live "Blob" parameter support -----------------------
static const size_t kChunk = 2048;

static t_max_err vst3host_getvalueof (t_vst3host* x, long* ac, t_atom** av)
{
	std::string s = x->host->getStateBase64 ();
	long chunks = (long)((s.size () + kChunk - 1) / kChunk);
	if (chunks == 0)
		chunks = 1;
	char alloc;
	if (atom_alloc_array (chunks, ac, av, &alloc))
		return MAX_ERR_OUT_OF_MEM;
	if (s.empty ())
		atom_setsym (*av, gensym (""));
	else
		for (long i = 0; i < chunks; ++i)
			atom_setsym (*av + i, gensym (s.substr (i * kChunk, kChunk).c_str ()));
	*ac = chunks;
	return MAX_ERR_NONE;
}

static t_max_err vst3host_setvalueof (t_vst3host* x, long ac, t_atom* av)
{
	std::string s;
	for (long i = 0; i < ac; ++i)
		if (atom_gettype (av + i) == A_SYM)
			s += atom_getsym (av + i)->s_name;
	if (!s.empty ())
		x->host->setStateBase64 (s);
	return MAX_ERR_NONE;
}

// timer -> qelem (main thread) ----------------------------------------
static void vst3host_qfn (t_vst3host* x) { x->host->idle (); }

static void vst3host_tick (t_vst3host* x)
{
	qelem_set (x->qelem);
	clock_fdelay (x->clock, (double)std::max (10L, x->grinterval));
}

// DSP ---------------------------------------------------------------------
static void vst3host_perform64 (t_vst3host* x, t_object*, double** ins, long nins, double** outs,
                                long nouts, long n, long, void*)
{
	x->host->process (ins, nins, outs, nouts, n);
}

static void vst3host_dsp64 (t_vst3host* x, t_object* dsp64, short*, double sr, long maxvec, long)
{
	x->host->prepare (sr, maxvec);
	object_method (dsp64, gensym ("dsp_add64"), x, vst3host_perform64, 0, nullptr);
}

static void vst3host_assist (t_vst3host* x, void*, long m, long a, char* s)
{
	static const char* in[] = {"(signal) In L / messages", "(signal) In R", "(signal) Sidechain L", "(signal) Sidechain R"};
	static const char* out[] = {"(signal) Out L", "(signal) Out R", "(float) Gain reduction dB", "Info: param, paraminfo, latency, loaded"};
	if (m == ASSIST_INLET && a >= 0 && a < 4) snprintf (s, 256, "%s", in[a]);
	if (m == ASSIST_OUTLET && a >= 0 && a < 4) snprintf (s, 256, "%s", out[a]);
}

static void* vst3host_new (t_symbol* s, long argc, t_atom* argv)
{
	auto* x = (t_vst3host*)object_alloc (s_class);
	if (!x)
		return nullptr;
	dsp_setup ((t_pxobject*)x, 4);
	x->ob.z_misc |= Z_NO_INPLACE;
	// outlets are created right to left
	x->outInfo = outlet_new (x, nullptr);
	x->outGR = floatout (x);
	outlet_new (x, "signal");
	outlet_new (x, "signal");

	x->host = new Host (x);
	x->grinterval = 30;
	attr_args_process (x, (short)argc, argv);
	x->qelem = qelem_new (x, (method)vst3host_qfn);
	x->clock = clock_new (x, (method)vst3host_tick);
	clock_fdelay (x->clock, x->grinterval);

	long first = attr_args_offset ((short)argc, argv);
	if (first > 0 && atom_gettype (argv) == A_SYM)
		defer_low (x, (method)vst3host_doplug, nullptr, 1, argv);
	return x;
}

static void vst3host_free (t_vst3host* x)
{
	dsp_free ((t_pxobject*)x);
	clock_unset (x->clock);
	object_free (x->clock);
	qelem_free (x->qelem);
	delete x->host;
}

extern "C" C74_EXPORT void ext_main (void* r)
{
	t_class* c = class_new ("vst3host~", (method)vst3host_new, (method)vst3host_free,
	                        (long)sizeof (t_vst3host), 0L, A_GIMME, 0);

	class_addmethod (c, (method)vst3host_dsp64, "dsp64", A_CANT, 0);
	class_addmethod (c, (method)vst3host_assist, "assist", A_CANT, 0);
	class_addmethod (c, (method)vst3host_plug, "plug", A_GIMME, 0);
	class_addmethod (c, (method)vst3host_param, "param", A_GIMME, 0);
	class_addmethod (c, (method)vst3host_params, "params", 0);
	class_addmethod (c, (method)vst3host_open, "open", 0);
	class_addmethod (c, (method)vst3host_wclose, "wclose", 0);
	class_addmethod (c, (method)vst3host_dblclick, "dblclick", A_CANT, 0);
	class_addmethod (c, (method)vst3host_getvalueof, "getvalueof", A_CANT, 0);
	class_addmethod (c, (method)vst3host_setvalueof, "setvalueof", A_CANT, 0);

	CLASS_ATTR_LONG (c, "grinterval", 0, t_vst3host, grinterval);
	CLASS_ATTR_FILTER_CLIP (c, "grinterval", 10, 1000);
	CLASS_ATTR_LABEL (c, "grinterval", 0, "Meter update interval (ms)");

	class_dspinit (c);
	class_register (CLASS_BOX, c);
	s_class = c;

	ps_param = gensym ("param");
	ps_paraminfo = gensym ("paraminfo");

	static HostApplication hostApp;
	PluginContextFactory::instance ().setPluginContext (&hostApp);
}
