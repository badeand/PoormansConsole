#!/usr/bin/env bash
# Builds tools/grtest and runs it on SSL Native Bus Compressor 2: Threshold -20 dB (2=0),
# Ratio 4:1 (6=0.5), fastest Attack and Release (4=0 5=0). Expect "IGainReductionInfo on
# controller", latency 0 samples with Oversampling off, GR settling at -20 dB while the sine
# plays, recovering in the silence. Oversampling (1=0.5 for 2x, 1=1 for 4x) adds 35 and 41 samples.
#   tools/grtest.sh                     # settings above
#   PLUGIN=... tools/grtest.sh 1=0.5    # other plug-in / settings
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$HERE")"
SDK="${VST3_SDK:-$(dirname "$(dirname "$ROOT")")/vst3sdk}"
PSL="$(dirname "$(dirname "$ROOT")")/vst3host~/third_party/pslextensions"
PLUGIN="${PLUGIN:-/Library/Audio/Plug-Ins/VST3/SSL Native Bus Compressor 2.vst3}"
OUT="$HERE/build"
mkdir -p "$OUT"

SRC=(
	"$HERE/grtest.cpp"
	"$SDK"/pluginterfaces/base/*.cpp
	"$SDK"/base/source/*.cpp
	"$SDK"/base/thread/source/*.cpp
	"$SDK/public.sdk/source/vst/hosting/module.cpp"
	"$SDK/public.sdk/source/vst/hosting/plugprovider.cpp"
	"$SDK/public.sdk/source/vst/hosting/connectionproxy.cpp"
	"$SDK/public.sdk/source/vst/hosting/hostclasses.cpp"
	"$SDK/public.sdk/source/vst/hosting/pluginterfacesupport.cpp"
	"$SDK/public.sdk/source/vst/hosting/processdata.cpp"
	"$SDK/public.sdk/source/vst/hosting/parameterchanges.cpp"
	"$SDK/public.sdk/source/vst/vstinitiids.cpp"
	"$SDK/public.sdk/source/common/commoniids.cpp"
	"$SDK/public.sdk/source/common/memorystream.cpp"
	"$SDK/public.sdk/source/vst/utility/stringconvert.cpp"
)
[[ -f "$SDK/public.sdk/source/common/commonstringconvert.cpp" ]] && SRC+=("$SDK/public.sdk/source/common/commonstringconvert.cpp")
MM=("$SDK/public.sdk/source/vst/hosting/module_mac.mm" "$SDK/public.sdk/source/common/threadchecker_mac.mm")

if [[ ! -x "$OUT/grtest" || "$HERE/grtest.cpp" -nt "$OUT/grtest" ]]; then
	echo "building grtest"
	clang++ -std=c++17 -O1 -DRELEASE=1 -I"$SDK" -I"$PSL" -w "${SRC[@]}" -fobjc-arc -x objective-c++ "${MM[@]}" \
		-framework Cocoa -framework CoreFoundation -o "$OUT/grtest"
fi
if [[ $# -eq 0 ]]; then set -- 2=0 6=0.5 4=0 5=0; fi
"$OUT/grtest" "$PLUGIN" "$@"
