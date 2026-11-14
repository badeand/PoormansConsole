#!/usr/bin/env bash
# Build vst3host~ and install it into Max's Packages folder.
#
#   ./build.sh                 # fetch SDKs if missing, build Release, install
#   ./build.sh --debug         # Debug build
#   ./build.sh --no-install    # build only
#
# Environment overrides:
#   MAX_PACKAGES   Max packages folder (default: ~/Documents/Max 9/Packages)
#   SDK_DIR        where max-sdk/ and vst3sdk/ live (default: parent of this folder)

set -euo pipefail

CONFIG=Release
INSTALL=1
for arg in "$@"; do
	case "$arg" in
		--debug)      CONFIG=Debug ;;
		--no-install) INSTALL=0 ;;
		-h|--help)    sed -n '2,11p' "$0"; exit 0 ;;
		*) echo "unknown option: $arg" >&2; exit 1 ;;
	esac
done

EXT_DIR="$(cd "$(dirname "$0")" && pwd)"          # .../vst3host~
SDK_DIR="${SDK_DIR:-$(dirname "$EXT_DIR")}"
MAX_SDK="$SDK_DIR/max-sdk"
VST3_SDK="$SDK_DIR/vst3sdk"
BUILD_DIR="$MAX_SDK/build"
MAX_PACKAGES="${MAX_PACKAGES:-$HOME/Documents/Max 9/Packages}"
PRODUCT="$MAX_SDK/externals/vst3host~.mxo"

step() { printf '\n\033[1m==> %s\033[0m\n' "$*"; }

#--- tools --------------------------------------------------------------------
step "Checking tools"
[[ "$(uname)" == Darwin ]] || { echo "macOS only" >&2; exit 1; }
xcode-select -p >/dev/null 2>&1 || { echo "Install Xcode, then: xcode-select --install" >&2; exit 1; }
command -v git >/dev/null || { echo "git not found" >&2; exit 1; }
if ! command -v cmake >/dev/null; then
	command -v brew >/dev/null || { echo "cmake not found and Homebrew not installed (https://brew.sh)" >&2; exit 1; }
	echo "Installing cmake via Homebrew"
	brew install cmake
fi
cmake --version | head -1

#--- SDKs ---------------------------------------------------------------------
fetch() { # <url> <dir>
	if [[ -d "$2/.git" ]]; then
		echo "$(basename "$2"): present"
		git -C "$2" submodule update --init --recursive --quiet
	else
		echo "$(basename "$2"): cloning"
		git clone --recursive --depth 1 --shallow-submodules "$1" "$2"
	fi
}
step "Fetching SDKs into $SDK_DIR"
fetch https://github.com/Cycling74/max-sdk.git      "$MAX_SDK"
fetch https://github.com/steinbergmedia/vst3sdk.git "$VST3_SDK"

#--- register external in max-sdk ---------------------------------------------
step "Registering vst3host~ in max-sdk"
LINK="$MAX_SDK/source/audio/vst3host~"
if [[ -L "$LINK" ]]; then
	:
elif [[ -e "$LINK" ]]; then
	echo "$LINK exists and is not a symlink; remove it and re-run" >&2; exit 1
else
	ln -s "$EXT_DIR" "$LINK"
fi
AUDIO_CMAKE="$MAX_SDK/source/audio/CMakeLists.txt"
grep -qx 'add_subdirectory(vst3host~)' "$AUDIO_CMAKE" || echo 'add_subdirectory(vst3host~)' >> "$AUDIO_CMAKE"

#--- configure + build --------------------------------------------------------
step "Configuring"
cmake -S "$MAX_SDK" -B "$BUILD_DIR" -G Xcode -DVST3_SDK_ROOT="$VST3_SDK" \
	| grep -v 'Code signing with ad-hoc identity' || true
[[ -f "$BUILD_DIR/MaxSDK.xcodeproj/project.pbxproj" ]] || { echo "configure failed" >&2; exit 1; }

step "Building vst3host~ ($CONFIG)"
LOG="$BUILD_DIR/vst3host-build.log"
if ! cmake --build "$BUILD_DIR" --config "$CONFIG" --target vst3host_tilde >"$LOG" 2>&1; then
	grep -E 'error:|Undefined symbols|^  "' "$LOG" | sort -u | head -40
	echo "Build failed - full log: $LOG" >&2
	exit 1
fi
echo "Built $PRODUCT"
lipo -archs "$PRODUCT/Contents/MacOS/vst3host~"

#--- install ------------------------------------------------------------------
if (( INSTALL )); then
	DEST="$MAX_PACKAGES/vst3host/externals"
	step "Installing to $DEST"
	if pgrep -xq Max || pgrep -xq Live; then
		echo "Note: Max/Live is running - restart it to load the new build."
	fi
	mkdir -p "$DEST"
	rm -rf "$DEST/vst3host~.mxo"
	cp -R "$PRODUCT" "$DEST/"
	xattr -dr com.apple.quarantine "$DEST/vst3host~.mxo" 2>/dev/null || true
	echo "Installed $DEST/vst3host~.mxo"
fi
