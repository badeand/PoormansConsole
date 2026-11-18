// grtest — offline check that a VST3 effect reports gain reduction through
// PreSonus IGainReductionInfo when hosted the way vst3host~ hosts it, and its latency.
// Sets the given parameters (<index>=<0..1>), feeds a -6 dBFS 1 kHz sine for 1 s, then
// silence for 1 s, and prints GR every 100 ms.   Build + run: tools/grtest.sh
//   tools/build/grtest "/Library/Audio/Plug-Ins/VST3/SSL Native Bus Compressor 2.vst3" 2=0 6=0.5 4=0 5=0

#include "public.sdk/source/vst/hosting/module.h"
#include "public.sdk/source/vst/hosting/plugprovider.h"
#include "public.sdk/source/vst/hosting/hostclasses.h"
#include "public.sdk/source/vst/hosting/processdata.h"
#include "public.sdk/source/vst/hosting/parameterchanges.h"
#include "pluginterfaces/vst/ivsteditcontroller.h"
#include "pluginterfaces/vst/ivstcomponent.h"
#include "pluginterfaces/vst/ivstaudioprocessor.h"
#include "pluginterfaces/vst/ivstprocesscontext.h"
#include "pluginterfaces/vst/vstspeaker.h"
#include "ipslgainreduction.h"

#include <CoreFoundation/CoreFoundation.h>
#include <cmath>
#include <cstdlib>
#include <cstdio>
#include <cstring>
#include <vector>

using namespace Steinberg;
using namespace Steinberg::Vst;

int main (int argc, char** argv)
{
	if (argc < 2) { fprintf (stderr, "usage: grtest <plugin.vst3>\n"); return 1; }
	static HostApplication hostApp;
	PluginContextFactory::instance ().setPluginContext (&hostApp);
	std::string err;
	auto module = VST3::Hosting::Module::create (argv[1], err);
	if (!module) { fprintf (stderr, "%s\n", err.c_str ()); return 1; }
	auto factory = module->getFactory ();
	IPtr<PlugProvider> provider;
	for (auto& info : factory.classInfos ())
		if (info.category () == kVstAudioEffectClass)
		{
			provider = owned (new PlugProvider (factory, info, true));
			if (provider->initialize ()) break;
			provider = nullptr;
		}
	if (!provider) return 1;
	IPtr<IComponent> comp = owned (provider->getComponent ());
	IPtr<IEditController> ctl = owned (provider->getController ());
	FUnknownPtr<IAudioProcessor> proc (comp);

	Presonus::IGainReductionInfo* gr = nullptr;
	void* p = nullptr;
	if (ctl->queryInterface (Presonus::IGainReductionInfo_iid, &p) == kResultOk && p)
		gr = (Presonus::IGainReductionInfo*)p, printf ("IGainReductionInfo on controller\n");
	else if (comp->queryInterface (Presonus::IGainReductionInfo_iid, &p) == kResultOk && p)
		gr = (Presonus::IGainReductionInfo*)p, printf ("IGainReductionInfo on component\n");
	if (!gr) { printf ("no IGainReductionInfo\n"); return 2; }

	const double sr = 48000;
	const int32 bs = 128;
	int32 nIn = comp->getBusCount (kAudio, kInput), nOut = comp->getBusCount (kAudio, kOutput);
	std::vector<SpeakerArrangement> ins (nIn, SpeakerArr::kStereo), outs (nOut, SpeakerArr::kStereo);
	proc->setBusArrangements (ins.data (), nIn, outs.data (), nOut);
	for (int32 b = 0; b < nIn; ++b) comp->activateBus (kAudio, kInput, b, b < 2);
	for (int32 b = 0; b < nOut; ++b) comp->activateBus (kAudio, kOutput, b, b == 0);
	ProcessSetup setup {kRealtime, kSample32, bs, sr};
	printf ("buses in %d out %d, canProcess32 %d, canProcess64 %d\n", nIn, nOut,
	        proc->canProcessSampleSize (kSample32) == kResultOk, proc->canProcessSampleSize (kSample64) == kResultOk);
	for (int32 b = 0; b < nIn; ++b) { BusInfo bi {}; comp->getBusInfo (kAudio, kInput, b, bi); printf ("  in %d: ch %d type %d flags %d\n", b, bi.channelCount, bi.busType, bi.flags); }
	printf ("setupProcessing -> %d\n", proc->setupProcessing (setup));
	HostProcessData data;
	data.prepare (*comp, bs, kSample32);
	ParameterChanges inCh (64), outCh (64);
	ProcessContext ctx {};
	ctx.sampleRate = sr;
	data.inputParameterChanges = &inCh;
	data.outputParameterChanges = &outCh;
	data.processContext = &ctx;
	printf ("setActive -> %d\n", comp->setActive (true));
	printf ("setProcessing -> %d\n", proc->setProcessing (true));
	printf ("latency %u samples\n", (unsigned)proc->getLatencySamples ());

	// parameter settings as "<index>=<0..1>" arguments
	struct Set { int idx; double v; };
	std::vector<Set> set;
	for (int a = 2; a < argc; ++a)
	{
		const char* eq = strchr (argv[a], '=');
		if (eq) set.push_back ({atoi (argv[a]), atof (eq + 1)});
	}
	auto idOf = [&] (int i) { ParameterInfo pi {}; ctl->getParameterInfo (i, pi); return pi.id; };
	// let the plug-in's licence/comms code run on the main run loop (Max/Live always have one)
	double wait = getenv ("WAIT") ? atof (getenv ("WAIT")) : 3.0;
	CFRunLoopRunInMode (kCFRunLoopDefaultMode, wait, false);
	bool first = true;
	double ph = 0;
	int blocksPer100ms = (int)(sr * 0.1 / bs);
	for (int blk = 0; blk < blocksPer100ms * 20; ++blk)
	{
		if (first)
			for (auto& s : set)
			{
				int32 qi, pi;
				ctl->setParamNormalized (idOf (s.idx), s.v);
				if (auto* q = inCh.addParameterData (idOf (s.idx), qi)) q->addPoint (0, s.v, pi);
			}
		first = false;
		bool loud = blk < blocksPer100ms * 10; // 1 s sine, then 1 s silence
		for (int32 b = 0; b < data.numInputs && b < 2; ++b)
			for (int32 c = 0; c < data.inputs[b].numChannels; ++c)
			{
				float* d = data.inputs[b].channelBuffers32[c];
				for (int i = 0; i < bs; ++i)
					d[i] = (b == 0 && loud) ? 0.5f * (float)std::sin (ph + 2 * M_PI * 1000 * i / sr) : 0.f;
			}
		ph += 2 * M_PI * 1000 * bs / sr;
		data.numSamples = bs;
		tresult pr = proc->process (data);
		if (blk < 2 || pr != kResultOk) printf ("process -> %d (ins %d outs %d)\n", pr, data.numInputs, data.numOutputs);
		ctx.continousTimeSamples += bs;
		inCh.clearQueue ();
		outCh.clearQueue ();
		if ((blk + 1) % blocksPer100ms == 0)
		{
			CFRunLoopRunInMode (kCFRunLoopDefaultMode, 0.1, false);
			float peak = 0;
			for (int i = 0; i < bs; ++i) peak = std::max (peak, std::fabs (data.outputs[0].channelBuffers32[0][i]));
			printf ("t=%.1fs  input %s  GR %.2f dB  out peak %.3f\n", (blk + 1) * bs / sr,
			        loud ? "-6 dBFS" : "silence", gr->getGainReductionValueInDb (), peak);
		}
	}
	printf ("latency after the run %u samples\n", (unsigned)proc->getLatencySamples ());
	proc->setProcessing (false);
	comp->setActive (false);
	printf ("latency after deactivate %u samples\n", (unsigned)proc->getLatencySamples ());
	gr->release ();
	return 0;
}
