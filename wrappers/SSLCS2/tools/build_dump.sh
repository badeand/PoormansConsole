#!/usr/bin/env bash
# Builds tools/vst3dump and writes other/sslcs2_params.json (SSL Native Channel Strip 2).
#   tools/build_dump.sh
#   VST3_SDK=... tools/build_dump.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$HERE")"
SDK="${VST3_SDK:-$(dirname "$(dirname "$ROOT")")/vst3sdk}"
OUT="$HERE/build"
mkdir -p "$OUT"

SRC=(
	"$HERE/vst3dump.cpp"
	"$SDK"/pluginterfaces/base/*.cpp
	"$SDK"/base/source/*.cpp
	"$SDK"/base/thread/source/*.cpp
	"$SDK/public.sdk/source/vst/hosting/module.cpp"
	"$SDK/public.sdk/source/vst/hosting/plugprovider.cpp"
	"$SDK/public.sdk/source/vst/hosting/connectionproxy.cpp"
	"$SDK/public.sdk/source/vst/hosting/hostclasses.cpp"
	"$SDK/public.sdk/source/vst/hosting/pluginterfacesupport.cpp"
	"$SDK/public.sdk/source/vst/vstinitiids.cpp"
	"$SDK/public.sdk/source/common/commoniids.cpp"
	"$SDK/public.sdk/source/common/memorystream.cpp"
	"$SDK/public.sdk/source/vst/utility/stringconvert.cpp"
)
[[ -f "$SDK/public.sdk/source/common/commonstringconvert.cpp" ]] && SRC+=("$SDK/public.sdk/source/common/commonstringconvert.cpp")
MM=("$SDK/public.sdk/source/vst/hosting/module_mac.mm" "$SDK/public.sdk/source/common/threadchecker_mac.mm")

if [[ ! -x "$OUT/vst3dump" || "$HERE/vst3dump.cpp" -nt "$OUT/vst3dump" ]]; then
	echo "building vst3dump"
	clang++ -std=c++17 -O1 -DRELEASE=1 -I"$SDK" -w "${SRC[@]}" -fobjc-arc -x objective-c++ "${MM[@]}" \
		-framework Cocoa -framework CoreFoundation -o "$OUT/vst3dump"
fi
"$OUT/vst3dump" "/Library/Audio/Plug-Ins/VST3/SSL Native Channel Strip 2.vst3" 200 > "$ROOT/other/sslcs2_params.json"
echo "wrote $ROOT/other/sslcs2_params.json"
