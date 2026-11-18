#!/usr/bin/env bash
# Builds tools/vst3dump and writes other/vtc_params.json from VM New York, after checking that
# VM London and VM Hollywood have exactly the same parameters (the strip relies on that).
#   tools/build_dump.sh
#   VST3_SDK=... tools/build_dump.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$HERE")"
SDK="${VST3_SDK:-$(dirname "$(dirname "$ROOT")")/vst3sdk}"
VST3_DIR="/Library/Audio/Plug-Ins/VST3/Slate Digital"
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
for model in "New York" London Hollywood; do
	"$OUT/vst3dump" "$VST3_DIR/VM $model.vst3" 200 > "$OUT/$model.json"
done
python3 - "$OUT" <<'PY'
import json, os, sys
load = lambda m: json.load(open(os.path.join(sys.argv[1], m + ".json"), encoding="utf-8"))["params"]
ref = load("New York")
for m in ("London", "Hollywood"):
    if load(m) != ref:
        sys.exit("VM %s's parameters differ from VM New York's: the strip can't share one map" % m)
PY
cp "$OUT/New York.json" "$ROOT/other/vtc_params.json"
echo "wrote $ROOT/other/vtc_params.json"
