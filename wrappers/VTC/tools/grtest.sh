#!/usr/bin/env bash
# Builds tools/grtest and runs it on VM New York: Saturation 10 (3=1), Push on (2=1).
# The plug-ins report "IGainReductionInfo on controller" and "latency 0 samples", but GR stays
# at 0.00 dB, which is why the strip has no GR meter.
#   tools/grtest.sh                     # VM New York, settings above
#   PLUGIN=... tools/grtest.sh 1=0.5    # other plug-in / settings
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$HERE")"
SDK="${VST3_SDK:-$(dirname "$(dirname "$ROOT")")/vst3sdk}"
PSL="$(dirname "$(dirname "$ROOT")")/vst3host~/third_party/pslextensions"
PLUGIN="${PLUGIN:-/Library/Audio/Plug-Ins/VST3/Slate Digital/VM New York.vst3}"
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
if [[ $# -eq 0 ]]; then set -- 3=1 2=1; fi
"$OUT/grtest" "$PLUGIN" "$@"
