# vst3host~ — VST3 host external for Max / Max for Live (macOS)

Hosts one VST3 effect (built for **SSL 4K G**, works with others) inside a Max patch
or Max for Live device, and exposes the plug-in's **gain reduction** reported through
the PreSonus `IGainReductionInfo` extension — the same data REAPER shows in its mixer.

```
[plugin~ 2]
 |      |
[vst3host~ "SSL 4K G"]          <- inlets 3/4: sidechain L/R (optional)
 |   |        |          |
 L   R   gain red. dB   info (param / paraminfo / latency / loaded / gr_supported)
```

> Status: builds (universal) against the current vst3sdk and max-sdk (max-sdk-base
> FetchContent layout). Not yet tested in Max.

---

## Build

Requirements: macOS, Xcode (or Command Line Tools), CMake ≥ 3.25, git.

**Quick way:** `./build.sh` fetches both SDKs (next to this folder), builds, and installs
into `~/Documents/Max 9/Packages/vst3host/externals`. Options: `--debug`, `--no-install`;
override the destination with `MAX_PACKAGES=...`. Afterwards `./clean.sh` removes the
build tree (`--all` also removes the SDK clones, `-n` for a dry run).

Manual steps:

```bash
# 1. SDKs
git clone --recursive https://github.com/Cycling74/max-sdk.git
git clone --recursive https://github.com/steinbergmedia/vst3sdk.git

# 2. Put this folder inside the Max SDK's source tree (a symlink keeps one copy)
#    and register it — source/audio/CMakeLists.txt lists subfolders explicitly
ln -s "../../../vst3host~" "max-sdk/source/audio/vst3host~"
echo 'add_subdirectory(vst3host~)' >> max-sdk/source/audio/CMakeLists.txt

# 3. Configure + build only this target
cd max-sdk && mkdir -p build && cd build
cmake -G Xcode -DVST3_SDK_ROOT="$PWD/../../vst3sdk" ..
cmake --build . --config Release --target vst3host_tilde

```

The result is `max-sdk/externals/vst3host~.mxo` (universal arm64 + x86_64).

CMake downloads the public-domain PreSonus header `ipslgainreduction.h` from JUCE's
GitHub. If that fails, copy it manually into `vst3host~/third_party/pslextensions/`
(it's in JUCE `modules/juce_audio_processors/format_types/pslextensions/` and in
Ardour `libs/vst3/pslextensions/`).

### Install

Make a package folder and drop the external in:

```
~/Documents/Max 9/Packages/vst3host/externals/vst3host~.mxo
```

Max and Max for Live will find it after a restart. For unsigned local builds macOS may
quarantine it: `xattr -dr com.apple.quarantine vst3host~.mxo`.

---

## Reference

### Arguments / attributes
| | |
|---|---|
| `[vst3host~ "SSL 4K G"]` | plug-in name (searched in `~/Library/Audio/Plug-Ins/VST3` and `/Library/Audio/Plug-Ins/VST3`) or full path |
| `@grinterval 30` | ms between gain-reduction / parameter-feedback updates (10–1000) |

### Messages (left inlet)
| message | |
|---|---|
| `plug <name-or-path>` | load / replace the plug-in |
| `param <index or name> <0..1>` | set a parameter (normalized), e.g. `param 40 0.25` or `param "Compressor Threshold" 0.25` |
| `params` | dump every parameter out the info outlet as `paraminfo <index> <id> <name> <value> <display> <readonly>` |
| `open` / double-click | open the plug-in's own editor window |
| `wclose` | close the editor |

### Info outlet (rightmost)
| output | when |
|---|---|
| `param <index> <0..1>` | a parameter changed in the plug-in (editor, automation, state recall) — route via `[route param]` → `[prepend set]` into your dials to avoid feedback loops |
| `loaded <name>`, `numparams <n>`, `gr_supported <0/1>` | after loading |
| `latency <samples>` | after loading and whenever the plug-in reports a change |

### Gain-reduction outlet
A float in dB, `0.` = no reduction, negative = reduction (sum of compressor + gate for
the 4K G). Polled every `@grinterval` ms while audio is running. Feed it to a
`[live.meter~]`-style display, e.g. `[scale -20. 0. 1. 0.]` → `[live.slider]` or a `jsui`
needle.

---

## Max for Live notes

**Saving the plug-in state with the Live Set.** `vst3host~` supports
`getvalueof`/`setvalueof`, so you can bind it to a `pattr`:

```
[pattr state @bindto vst3host-obj @parameter_enable 1]
```
Set the pattr's Inspector *Type* to **Blob**, give the `vst3host~` the scripting name
`vst3host-obj`. Live then stores the plug-in's full state (component + controller
chunks, base64) in the Set and restores it on load — including settings changed
only in the SSL editor.

**Dials → plug-in.** For each `live.dial`, scale to 0–1 and send
`param <index> $1`. The index list for SSL 4K G 1.3.1 (from REAPER):

```
0 Bypass  1 External S/C  2 Filters to Input  3 Filters to S/C  4 EQ to S/C
5 Dynamics Pre-EQ  6 Input Trim  7 Impedance In  8 Impedance  9 Pre  10 Mic
11 Polarity  12 Fader Level  13 Analogue VCA  14 Output Trim  15 Width
16 Width Mode  17 Width Frequency  18 Pan  19 Filters In  20 High Pass Filter
21 Low Pass Filter  22 EQ In  23 EQ Colour  24 LF Frequency  25 LF Gain
26 LF Type  27 LMF div3  28 LMF Frequency  29 LMF Gain  30 LMF Q  31 HMF x3
32 HMF Frequency  33 HMF Gain  34 HMF Q  35 HF Frequency  36 HF Gain  37 HF Type
38 Dynamics In  39 Compressor Ratio  40 Compressor Threshold  41 Compressor Release
42 Compressor Mix  43 Compressor Fast Attack  44 Compressor Auto Make-up
45 Compressor Auto Make-up Offset  46 Gate Range  47 Gate Threshold
48 Gate Release  49 Gate Fast Attack  50 Gate Expander  51 S/C Listen
52 GroupSense  53 Lock Routing  54 Lock Filters  55 Lock EQ  56 Lock Compressor
57 Lock Gate
```
Use `params` to see the display strings (dB / Hz) for any value when building scaling.

**Latency.** If `latency` reports a non-zero value, Live won't compensate for it
automatically inside an M4L device — check this for the 4K G (likely 0 unless
oversampling is on).

**Distribution.** Anyone using the device needs both the external and an SSL 4K G
licence. Test whether *Freeze Device* embeds the `.mxo` in your Max version; otherwise
ship it as a Max package next to the `.amxd`.

---

## Design notes

- Audio thread never locks: parameter changes go through lock-free FIFOs
  (Max/editor → processor, processor → controller/outlet). Max-side producers are
  serialised with a mutex.
- Controller calls (`setParamNormalized`, editor, state, gain-reduction polling) only
  happen on the main thread (`defer_low` / `qelem`).
- Edits made in the plug-in's editor are forwarded to the processor via
  `IComponentHandler::performEdit`, as the VST3 spec requires the host to do.
- Buses: main stereo in/out plus the first aux input (sidechain) on inlets 3–4.
- Processing is 32-bit float; Max's 64-bit signals are converted per block.
- macOS only (Cocoa editor window). A Windows port needs an HWND editor window and
  `module_win32.cpp`.
