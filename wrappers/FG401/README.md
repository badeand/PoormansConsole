# FG401: ClassicStrip panel for Slate Digital's VM FG-401

A Max for Live audio effect that hosts the licensed **VM FG-401** VST3 (Slate Digital's
VCA compressor) inside the `vst3host~` external. Its panel is in the ClassicStrip style,
with the same knob painter and LED gain-reduction meter as `SSL4KGE`, on the plug-in's red
faceplate colour. The **GR meter shows the gain reduction the plug-in itself reports**
through the PreSonus `IGainReductionInfo` extension.

```
plugin~ ─► vst3host~ ".../VM FG-401.vst3" ─► plugout~ / live.meter~
              │ outlet 3: GR dB ──────────────► cs_grmeter.js (LED meter)
              │ outlet 4: param/loaded ──► fg401_map.js ──► panel (set, no feedback)
panel ─► [prepend name] ─► fg401_map.js ─► param <index> <0..1> ─► vst3host~
pattr (Blob) ⇄ vst3host~   full plug-in state saved in the Live Set
GR ─► fg401_map.js ─► [send pmc_meter] "<device id> <dB>"   ◄─ [r pmc_cmd] "editor <id>"
```

The strip also appears in **PoormansConsole** (`../PoormansConsole`). The console finds
the strip through the Live API by its parameter names, so **don't rename parameter
longnames** without updating `../PoormansConsole/profiles/fg401.json`. The console build
fails if they don't match. The profile also holds the strip's colours (`colors`), so the
console draws its block in the same red.

## Requirements
- To rebuild the device: `vst3host~.mxo`, built with `vst3host~/build.sh` at the repository
  root. The build embeds it from `max-sdk/externals/`.
- VM FG-401 VST3 installed and licensed (iLok):
  `/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-401.vst3`. The bundle sits in a vendor
  subfolder, so the strip passes `vst3host~` the full path.

## Install
Drag `FG401.amxd` from `dist/PoormansConsole/` onto an audio track. It is frozen with
`cs_knob.js`, `cs_grmeter.js` and `fg401_map.js` embedded. `vst3host~.mxo` is
embedded too, so it needn't be installed.

## Panel → VM FG-401 parameters
| Section | Control (longname) → parameter index |
|---|---|
| INPUT | THRESH (Threshold, −60–0 dB) → 1 · IN dB (Input Gain, ±24 dB) → Main Input Gain 10 |
| COMPRESSOR | ATTACK (Attack, steps 1–6) → 3 · RELEASE (Release, steps 1–6) → 4 · RATIO (Ratio, 1:1–10:1 in 11 steps) → 2 · MIX (Mix, 0–100 %) → 6 · XFMR (Transformer) → 7 · CIRC 1/2 (Circuit) → 8 |
| OUTPUT | MAKEUP (Make-Up Gain, ±24 dB) → 5 · OUT dB (Output Gain, ±24 dB) → Main Output Gain 11 · EDIT opens the FG-401 editor |

Settings that are not on the panel (Bypass, Sidechain Input, Sidechain Ext Input Gain) can
be set in the editor (**EDIT**). They are saved with the Live Set through the `pattr` blob.
Use Live's device on/off to switch the strip off. Changes made in the editor to panel
parameters move the panel knobs.

Every continuous FG-401 parameter is linear in the plug-in, so `fg401_map.js` maps them
with straight lines taken from its display strings in `other/fg401_params.json`. Ratio,
Attack and Release are list parameters (stepped dials; the editor marks attack and release
FAST to SLOW, 1 to 6 here). Transformer and Circuit are switches. The bottom LED of the GR
meter (**IN**) is lit unless the plug-in is bypassed in its editor.

## Rebuilding
```
tools/build_dump.sh            # only after an FG-401 update: re-dumps other/fg401_params.json
python3 other/build_device.py  # writes ../../dist/PoormansConsole/FG401.amxd, code/fg401_map.js, patchers/*.maxpat
```
Edit `other/fg401_map_template.js`, not `code/fg401_map.js`. The build checks the
parameter indices against the dump's titles and fails if an update moved them. The generic
strip builder is `../../shared/strip.py`, shared with `SSL4KGE`, `FGStress` and `FG2A`.
`code/cs_knob.js` and `code/cs_grmeter.js` are copies of `SSL4KGE`'s.

To test in standalone Max, open `patchers/FG401_test.maxpat` with `dist/PoormansConsole`
in Max's search path. It hosts the device in `amxd~`, because `plugin~`/`plugout~` are
silent outside Live.

## Tools
- `tools/vst3dump.cpp` prints every parameter with its display string at 201 normalized
  values, as JSON.
- `tools/grtest.sh` builds and runs `tools/grtest.cpp`, an offline check that the plug-in
  reports GR through `IGainReductionInfo` when hosted like `vst3host~`, and its latency.
  It takes the settings as `<index>=<0..1>` arguments (default: Threshold −36 dB, Mix
  100 %). Result for FG-401: the interface is on the controller; with a −6 dBFS sine it
  settles at about −15 dB within ~0.3 s, then recovers in the silence (−1 dB after 1 s).
  Latency is 0 samples.

## Notes
- FG-401 processed audio at once in the offline test: no licence wait was needed (the test
  still spins `CFRunLoop` first, as for the SSL).
- GR is negative dB, polled every 30 ms (`@grinterval`). The meter ignores the sign and
  shows 1–20 dB.
- `fg401_map.js` ignores the plug-in's echo of a parameter for 300 ms after the panel sends
  it, so knobs don't jump back while you drag.
- When the plug-in loads, the panel values (Live parameters) are pushed to it, so Live's
  automation and stored values win over the blob for panel parameters.
- The panel's background is the editor's faceplate red (`#d01e1e`, sampled from a
  screenshot, because Slate packs the editor graphics in `VM FG-401.rsrc`).
- Not yet: external sidechain into `vst3host~` inlets 3–4 (FG-401 has a sidechain bus, but
  Sidechain Input should stay on Internal).
