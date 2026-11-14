#!/usr/bin/env bash
# Remove build leftovers once vst3host~ is installed.
#
#   ./clean.sh          # remove the CMake/Xcode build tree (max-sdk/build, ~100 MB)
#   ./clean.sh --all    # also remove the max-sdk and vst3sdk clones (~700 MB);
#                       # build.sh re-downloads them next time
#   ./clean.sh -n       # dry run: show what would be removed
#
# Never touches this folder's sources or the installed external in Max's Packages.

set -euo pipefail

ALL=0
DRY=0
for arg in "$@"; do
	case "$arg" in
		--all)        ALL=1 ;;
		-n|--dry-run) DRY=1 ;;
		-h|--help)    sed -n '2,9p' "$0"; exit 0 ;;
		*) echo "unknown option: $arg" >&2; exit 1 ;;
	esac
done

EXT_DIR="$(cd "$(dirname "$0")" && pwd)"
SDK_DIR="${SDK_DIR:-$(dirname "$EXT_DIR")}"
MAX_SDK="$SDK_DIR/max-sdk"
VST3_SDK="$SDK_DIR/vst3sdk"

remove() {
	[[ -e "$1" || -L "$1" ]] || return 0
	local size; size=$(du -sh "$1" 2>/dev/null | cut -f1)
	if (( DRY )); then echo "would remove  $1 ($size)"
	else rm -rf "$1"; echo "removed  $1 ($size)"; fi
}

if (( ALL )); then
	# Guard against deleting something that isn't an SDK clone.
	[[ ! -e "$MAX_SDK"  || -f "$MAX_SDK/source/audio/CMakeLists.txt" ]] || { echo "$MAX_SDK doesn't look like max-sdk, skipping" >&2; exit 1; }
	[[ ! -e "$VST3_SDK" || -f "$VST3_SDK/pluginterfaces/base/funknown.h" ]] || { echo "$VST3_SDK doesn't look like vst3sdk, skipping" >&2; exit 1; }
	remove "$MAX_SDK"
	remove "$VST3_SDK"
else
	remove "$MAX_SDK/build"
	remove "$MAX_SDK/externals/vst3host~.mxo"
fi

# Xcode intermediates for this target, if any ended up in DerivedData
for d in "$HOME/Library/Developer/Xcode/DerivedData"/MaxSDK-*; do
	[[ -d "$d" ]] && remove "$d"
done

(( DRY )) || echo "Done."
