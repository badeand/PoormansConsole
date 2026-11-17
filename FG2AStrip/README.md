# FG2AStrip: ClassicStrip panel for Slate Digital's VM FG-2A

A Max for Live audio effect that hosts the licensed **VM FG-2A** VST3 (Slate Digital's
LA-2A-style optical leveler) inside the `vst3host~` external, with a panel in the
ClassicStrip style: same knob painter and LED gain-reduction meter as `SSL4KGStrip`. The
**GR meter shows the gain reduction the plug-in itself reports** through the PreSonus
`IGainReductionInfo` extension.

```
plugin~ ─► vst3host~ ".../VM FG-2A.vst3" ─► plugout~ / live.meter~
              │ outlet 3: GR dB ──────────────► cs_grmeter.js (LED meter)
              │ outlet 4: param/loaded ──► fg2a_map.js ──► panel (set, no feedback)
panel ─► [prepend name] ─► fg2a_map.js ─► param <index> <0..1> ─► vst3host~
pattr (Blob) ⇄ vst3host~   full plug-in state saved in the Live Set
GR ─► fg2a_map.js ─► [send pmc_meter] "<device id> <dB>"   ◄─ [r pmc_cmd] "editor <id>"
```

The strip also appears in **PoormansConsole** (`../PoormansConsole`). The console finds
the strip through the Live API by its parameter names, so **don't rename parameter
longnames** without updating `../PoormansConsole/profiles/fg2a.json`. The console build
fails if they don't match.

## Requirements
- `vst3host~.mxo` in `~/Documents/Max 9/Packages/vst3host/externals`. Build it with
  `../vst3host~/build.sh`.
- VM FG-2A VST3 installed and licensed (iLok):
  `/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-2A.vst3`. The bundle sits in a vendor
  subfolder, so the strip passes `vst3host~` the full path.

## Install
Drag `FG2AStrip.amxd` from `dist/PoormansConsole/` onto an audio track. It is frozen with `cs_knob.js`, `cs_grmeter.js`
and `fg2a_map.js` embedded. The `.mxo` is **not** embedded, so it must be installed as
described above.

## Panel → VM FG-2A parameters
| Section | Control (longname) → parameter index |
|---|---|
| INPUT | IN dB (Input Gain, ±24 dB) → Main Input Gain 8 |
| LEVELER | PEAK RED (Peak Reduction, 0–110) → 1 · GAIN (Gain, 0–110) → 2 · HF (High Frequency Filter, 0–100 %) → 5 · MIX (Mix, 0–100 %) → 3 · COMP/LIMIT (Mode) → 4 · LINK (Stereo Link) → 6 |
| OUTPUT | OUT dB (Output Gain, ±24 dB) → Main Output Gain 9 · EDIT opens the FG-2A editor |

Settings that are not on the panel (Bypass, Sidechain Input, Sidechain Ext Input Gain) can
be set in the editor (**EDIT**). They are saved with the Live Set through the `pattr` blob.
Use Live's device on/off to switch the strip off. Changes made in the editor to panel
parameters move the panel knobs.

Every continuous FG-2A parameter is linear in the plug-in, so `fg2a_map.js` maps them with
straight lines taken from its display strings in `other/fg2a_params.json`. Mode and Stereo
Link are switches. The bottom LED of the GR meter (**IN**) is lit unless the plug-in is
bypassed in its editor.

## Rebuilding
```
tools/build_dump.sh            # only after an FG-2A update: re-dumps other/fg2a_params.json
python3 other/build_device.py  # writes ../dist/PoormansConsole/FG2AStrip.amxd, code/fg2a_map.js, patchers/*.maxpat
```
Edit `other/fg2a_map_template.js`, not `code/fg2a_map.js`. The build checks the parameter
indices against the dump's titles and fails if an update moved them. The generic strip
builder is `../shared/strip.py`, shared with `SSL4KGStrip` and `FGStressStrip`.
`code/cs_knob.js` and `code/cs_grmeter.js` are copies of `SSL4KGStrip`'s.

To test in standalone Max, open `patchers/FG2AStrip_test.maxpat` with `dist/PoormansConsole` in Max's search path. It hosts the device in
`amxd~`, because `plugin~`/`plugout~` are silent outside Live.

## Tools
- `tools/vst3dump.cpp` prints every parameter with its display string at 201 normalized
  values, as JSON.
- `tools/grtest.sh` builds and runs `tools/grtest.cpp`, an offline check that the plug-in
  reports GR through `IGainReductionInfo` when hosted like `vst3host~`, and its latency.
  It takes the settings as `<index>=<0..1>` arguments. Result for FG-2A: the interface is
  on the controller; with a −6 dBFS sine, Peak Reduction 99 and Mix 100 % it settles at
  about −37 dB over ~0.5 s (optical attack), then recovers slowly in the silence (−4 dB
  after 1 s). Latency is 0 samples.

## Notes
- FG-2A processed audio at once in the offline test: no licence wait was needed (the test
  still spins `CFRunLoop` first, as for the SSL).
- GR is negative dB, polled every 30 ms (`@grinterval`). The meter ignores the sign and
  shows 1–20 dB.
- `fg2a_map.js` ignores the plug-in's echo of a parameter for 300 ms after the panel sends
  it, so knobs don't jump back while you drag.
- When the plug-in loads, the panel values (Live parameters) are pushed to it, so Live's
  automation and stored values win over the blob for panel parameters.
- Not yet: external sidechain into `vst3host~` inlets 3–4 (FG-2A has a sidechain bus, but
  Sidechain Input should stay on Internal).
