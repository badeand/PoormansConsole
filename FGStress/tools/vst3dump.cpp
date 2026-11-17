// vst3dump — prints every parameter of a VST3 effect with its display string
// sampled at N+1 evenly spaced normalized values, as JSON on stdout.
// Used by other/build_device.py to map the panel's dB/Hz/s dials to the
// plug-in's normalized 0..1 values.   Build: tools/build_dump.sh
//
//   vst3dump "/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-Stress.vst3" [samples=200] > other/fgstress_params.json

#include "public.sdk/source/vst/hosting/module.h"
#include "public.sdk/source/vst/hosting/plugprovider.h"
#include "public.sdk/source/vst/hosting/hostclasses.h"
#include "public.sdk/source/vst/utility/stringconvert.h"
#include "pluginterfaces/vst/ivsteditcontroller.h"
#include "pluginterfaces/vst/ivstcomponent.h"
#include "pluginterfaces/vst/ivstaudioprocessor.h"

#include <cstdio>
#include <string>

using namespace Steinberg;
using namespace Steinberg::Vst;

static std::string esc (const std::string& s)
{
	std::string o;
	for (char c : s)
	{
		if (c == '"' || c == '\\') { o += '\\'; o += c; }
		else if ((unsigned char)c < 0x20) o += ' ';
		else o += c;
	}
	return o;
}

int main (int argc, char** argv)
{
	if (argc < 2) { fprintf (stderr, "usage: vst3dump <plugin.vst3> [samples]\n"); return 1; }
	int N = argc > 2 ? atoi (argv[2]) : 200;
	static HostApplication hostApp;
	PluginContextFactory::instance ().setPluginContext (&hostApp);

	std::string err;
	auto module = VST3::Hosting::Module::create (argv[1], err);
	if (!module) { fprintf (stderr, "load failed: %s\n", err.c_str ()); return 1; }
	auto factory = module->getFactory ();
	IPtr<PlugProvider> provider;
	std::string name;
	for (auto& info : factory.classInfos ())
	{
		if (info.category () != kVstAudioEffectClass) continue;
		provider = owned (new PlugProvider (factory, info, true));
		if (provider->initialize ()) { name = info.name (); break; }
		provider = nullptr;
	}
	if (!provider) { fprintf (stderr, "no effect class\n"); return 1; }
	IPtr<IEditController> ctl = owned (provider->getController ());

	printf ("{\"plugin\": \"%s\", \"samples\": %d, \"params\": [\n", esc (name).c_str (), N);
	int32 n = ctl->getParameterCount ();
	for (int32 i = 0; i < n; ++i)
	{
		ParameterInfo pi {};
		ctl->getParameterInfo (i, pi);
		printf (" {\"index\": %d, \"id\": %u, \"title\": \"%s\", \"units\": \"%s\", \"steps\": %d, "
		        "\"default\": %.6f, \"flags\": %d, \"current\": %.6f, \"display\": [",
		        i, (unsigned)pi.id, esc (VST3::StringConvert::convert (pi.title)).c_str (),
		        esc (VST3::StringConvert::convert (pi.units)).c_str (), pi.stepCount,
		        pi.defaultNormalizedValue, pi.flags, ctl->getParamNormalized (pi.id));
		int samples = (pi.stepCount > 0 && pi.stepCount < N) ? pi.stepCount : N;
		for (int k = 0; k <= samples; ++k)
		{
			double v = (double)k / samples;
			String128 s {};
			ctl->getParamStringByValue (pi.id, v, s);
			printf ("%s[%.6f, \"%s\"]", k ? ", " : "", v, esc (VST3::StringConvert::convert (s)).c_str ());
		}
		printf ("]}%s\n", i + 1 < n ? "," : "");
	}
	printf ("]}\n");
	ctl = nullptr;
	provider = nullptr;
	return 0;
}
