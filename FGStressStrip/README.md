# FGStressStrip: ClassicStrip panel for Slate Digital's VM FG-Stress

A Max for Live audio effect that hosts the licensed **VM FG-Stress** VST3 (Slate Digital's
Distressor-style compressor) inside the `vst3host~` external, with a panel in the
ClassicStrip style: same knob painter and LED gain-reduction meter as `SSL4KGStrip`. The
**GR meter shows the gain reduction the plug-in itself reports** through the PreSonus
`IGainReductionInfo` extension.

```
plugin~ ─► vst3host~ ".../VM FG-Stress.vst3" ─► plugout~ / live.meter~
              │ outlet 3: GR dB ──────────────► cs_grmeter.js (LED meter)
              │ outlet 4: param/loaded ──► fgstress_map.js ──► panel (set, no feedback)
panel ─► [prepend name] ─► fgstress_map.js ─► param <index> <0..1> ─► vst3host~
pattr (Blob) ⇄ vst3host~   full plug-in state saved in the Live Set
GR ─► fgstress_map.js ─► [send pmc_meter] "<device id> <dB>"   ◄─ [r pmc_cmd] "editor <id>"
```

The strip also appears in **PoormansConsole** (`../PoormansConsole`). The console finds
the strip through the Live API by its parameter names, so **don't rename parameter
longnames** without updating `../PoormansConsole/profiles/fgstress.json`. The console
build fails if they don't match.

## Requirements
- `vst3host~.mxo` in `~/Documents/Max 9/Packages/vst3host/externals`. Build it with
  `../vst3host~/build.sh`.
- VM FG-Stress VST3 installed and licensed (iLok):
  `/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-Stress.vst3`. The bundle sits in a
  vendor subfolder, so the strip passes `vst3host~` the full path.

## Install
Drag `FGStressStrip.amxd` from `dist/PoormansConsole/` onto an audio track. It is frozen with `cs_knob.js`,
`cs_grmeter.js` and `fgstress_map.js` embedded. The `.mxo` is **not** embedded, so it must
be installed as described above.

## Panel → VM FG-Stress parameters
| Section | Control (longname) → parameter index |
|---|---|
| INPUT | INPUT (Input, 0–10.5) → 1 · IN dB (Input Gain, ±24 dB) → Main Input Gain 13 |
| COMPRESSOR | ATTACK → 2 · RELEASE → 3 (both 0–10.5) · RATIO → 5 (1:1, 2:1, 3:1, 4:1, 6:1, 10:1 Opto, 20:1, Nuke) · MIX → 11 · DET HP → Detector HP 6 · PEAK → Detector Peak 7 · LINK (Stereo Link) → Detector Link 8 |
| AUDIO | DIST (Distortion: Off, Dist 2, Dist 3) → 10 · AUDIO HP → 9 |
| OUTPUT | OUTPUT (Output, 0–10.5) → 4 · OUT dB (Output Gain, ±24 dB) → Main Output Gain 14 · EDIT opens the FG-Stress editor |

Settings that are not on the panel (Bypass, Sidechain Input, Sidechain Ext Input Gain) can
be set in the editor (**EDIT**). They are saved with the Live Set through the `pattr` blob.
Use Live's device on/off to switch the strip off. Changes made in the editor to panel
parameters move the panel knobs.

The 0–10.5 knobs and the dB/% dials are linear in the plug-in, so `fgstress_map.js` maps
them with straight lines taken from its display strings in `other/fgstress_params.json`.
RATIO and DIST are stepped (enum) dials: step *i* is the plug-in's normalized value
*i*/steps. The bottom LED of the GR meter (**IN**) is lit unless the plug-in is bypassed in
its editor.

## Rebuilding
```
tools/build_dump.sh            # only after an FG-Stress update: re-dumps other/fgstress_params.json
python3 other/build_device.py  # writes ../dist/PoormansConsole/FGStressStrip.amxd, code/fgstress_map.js, patchers/*.maxpat
```
Edit `other/fgstress_map_template.js`, not `code/fgstress_map.js`. The build checks the
parameter indices against the dump's titles and fails if an update moved them. The generic
strip builder is `../shared/strip.py`, shared with `SSL4KGStrip`. `code/cs_knob.js` and
`code/cs_grmeter.js` are copies of `SSL4KGStrip`'s.

To test in standalone Max, open `patchers/FGStressStrip_test.maxpat` with `dist/PoormansConsole` in Max's search path. It hosts the device
in `amxd~`, because `plugin~`/`plugout~` are silent outside Live.

## Tools
- `tools/vst3dump.cpp` prints every parameter with its display string at 201 normalized
  values, as JSON.
- `tools/grtest.sh` builds and runs `tools/grtest.cpp`, an offline check that the plug-in
  reports GR through `IGainReductionInfo` when hosted like `vst3host~`, and its latency.
  It takes the settings as `<index>=<0..1>` arguments. Result for FG-Stress: the interface
  is on the controller; with a −6 dBFS sine, Input 9.5 and ratio 20:1 it gives about
  −30 dB, then the release recovers. Latency is 0 samples.

## Notes
- FG-Stress processed audio at once in the offline test: no licence wait was needed
  (the test still spins `CFRunLoop` first, as for the SSL).
- GR is negative dB, polled every 30 ms (`@grinterval`). The meter ignores the sign and
  shows 1–20 dB.
- `fgstress_map.js` ignores the plug-in's echo of a parameter for 300 ms after the panel
  sends it, so knobs don't jump back while you drag.
- When the plug-in loads, the panel values (Live parameters) are pushed to it, so
  Live's automation and stored values win over the blob for panel parameters.
- Not yet: external sidechain into `vst3host~` inlets 3–4 (FG-Stress has a sidechain bus,
  but Sidechain Input should stay on Internal).
