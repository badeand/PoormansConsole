# FGDyn: ClassicStrip panel for Slate Digital's VM FG-Dynamics

A Max for Live audio effect that hosts the licensed **VM FG-Dynamics** VST3 (Slate Digital's
4K-style channel compressor and gate/expander) inside the `vst3host~` external. Its panel is
in the ClassicStrip style, with the same knob painter and LED gain-reduction meter as
`SSL4KGE`, on the plug-in's near-black faceplate colour. The **GR meter shows the gain
reduction the plug-in itself reports** through the PreSonus `IGainReductionInfo` extension.

```
plugin~ ─► vst3host~ ".../VM FG-Dynamics.vst3" ─► plugout~ / live.meter~
              │ outlet 3: GR dB ──────────────► cs_grmeter.js (LED meter)
              │ outlet 4: param/loaded ──► fgdyn_map.js ──► panel (set, no feedback)
panel ─► [prepend name] ─► fgdyn_map.js ─► param <index> <0..1> ─► vst3host~
pattr (Blob) ⇄ vst3host~   full plug-in state saved in the Live Set
GR ─► fgdyn_map.js ─► [send pmc_meter] "<device id> <dB>"   ◄─ [r pmc_cmd] "editor <id>"
```

The strip also appears in **PoormansConsole** (`../PoormansConsole`). The console finds
the strip through the Live API by its parameter names, so **don't rename parameter
longnames** without updating `../PoormansConsole/profiles/fgdyn.json`. The console build
fails if they don't match. The profile matches on `Comp Knee` and `Expander`, which no
other strip has (`SSL4KGE` shares several `Comp …`/`Gate …` names, but not these). The
profile also holds the strip's colours (`colors`).

## Requirements
- To rebuild the device: `vst3host~.mxo`, built with `vst3host~/build.sh` at the repository
  root. The build embeds it from `max-sdk/externals/`.
- VM FG-Dynamics VST3 installed and licensed (iLok):
  `/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-Dynamics.vst3`. The bundle sits in a
  vendor subfolder, so the strip passes `vst3host~` the full path.

## Install
Drag `FGDyn.amxd` from `dist/PoormansConsole/` onto an audio track. It is frozen with
`cs_knob.js`, `cs_grmeter.js` and `fgdyn_map.js` embedded. `vst3host~.mxo` is
embedded too, so it needn't be installed.

## Panel → VM FG-Dynamics parameters
| Section | Control (longname) → parameter index |
|---|---|
| COMP | THRESH (Comp Threshold, +4 to −26 dB in 0.5 dB steps) → 3 · RATIO (Comp Ratio, 1:1 to ∞, shown as 100:1) → 2 · RELEASE (Comp Release, 0.1–4 s) → 6 · HARD (Comp Knee) → 1 · LIN (Comp Linear Release) → 4 · F.ATK (Comp Fast Attack) → 5 |
| GATE | THRESH (Gate Threshold, −30 to +10 dB) → 8 · RANGE (Gate Range, 0–40 dB) → 7 · RELEASE (Gate Release, 0.1–4 s) → 11 · GATE/EXP (Expander) → 9 · F.ATK (Gate Fast Attack) → 10 |
| OUTPUT | MIX (Mix, 0–100 %) → 12 · OUT (Output Gain, ±24 dB) → 14 · LINK (Stereo Link) → 13 · EDIT opens the FG-Dynamics editor |

Settings that are not on the panel (Bypass, Sidechain Input, Main Input Gain, Main Output
Gain, Sidechain Ext Input Gain) can be set in the editor (**EDIT**). They are saved with the
Live Set through the `pattr` blob. Use Live's device on/off to switch the strip off. Changes
made in the editor to panel parameters move the panel knobs.

`fgdyn_map.js` maps each continuous parameter with a piecewise-linear taper taken from its
display strings in `other/fgdyn_params.json`. Comp Threshold runs from +4 dB (left) to
−26 dB (right) as on the plug-in. A `live.dial` can't have min > max, so it is an enum of
61 steps of 0.5 dB, and the map script converts index ↔ dB (as `SSL4KGE` does). The
switches are on/off. The bottom LED of the GR meter (**IN**) is lit unless the plug-in is
bypassed in its editor.

## Rebuilding
```
tools/build_dump.sh            # only after an FG-Dynamics update: re-dumps other/fgdyn_params.json
python3 other/build_device.py  # writes ../../dist/PoormansConsole/FGDyn.amxd, code/fgdyn_map.js, patchers/*.maxpat
```
Edit `other/fgdyn_map_template.js`, not `code/fgdyn_map.js`. The build checks the
parameter indices against the dump's titles and fails if an update moved them. The generic
strip builder is `../../shared/strip.py`. `code/cs_knob.js` and `code/cs_grmeter.js` are
copies of `SSL4KGE`'s.

To test in standalone Max, open `patchers/FGDyn_test.maxpat` with `dist/PoormansConsole`
in Max's search path. It hosts the device in `amxd~`, because `plugin~`/`plugout~` are
silent outside Live.

## Tools
- `tools/vst3dump.cpp` prints every parameter with its display string at 201 normalized
  values, as JSON.
- `tools/grtest.sh` builds and runs `tools/grtest.cpp`, an offline check that the plug-in
  reports GR through `IGainReductionInfo` when hosted like `vst3host~`, and its latency.
  It takes the settings as `<index>=<0..1>` arguments (default: Comp Threshold −26 dB,
  Comp Ratio about 7:1, Mix 100 %). Result for FG-Dynamics: the interface is on the
  controller; with a −6 dBFS sine GR settles at about −19 dB within ~0.3 s, then recovers
  in the silence (about −1.5 dB after 1 s). Latency is 0 samples.

## Notes
- FG-Dynamics processed audio at once in the offline test: no licence wait was needed (the
  test still spins `CFRunLoop` first, as for the SSL).
- The GR meter shows the plug-in's reported gain reduction, which includes the gate's
  attenuation as well as the compressor's. With the compressor at 1:1 and the gate at +10 dB
  threshold and 40 dB range, `grtest` shows 0 dB while the sine plays and about −16 dB
  0.2 s into the silence, as the gate closes.
- GR is negative dB, polled every 30 ms (`@grinterval`). The meter ignores the sign and
  shows 1–20 dB.
- `fgdyn_map.js` ignores the plug-in's echo of a parameter for 300 ms after the panel sends
  it, so knobs don't jump back while you drag.
- When the plug-in loads, the panel values (Live parameters) are pushed to it, so Live's
  automation and stored values win over the blob for panel parameters.
- The panel's background is `#262624`, the mean colour of the editor's dotted background
  tile (issue #16). Slate packs the editor graphics in the bundle's resource file.
- Not yet: external sidechain into `vst3host~` inlets 3–4 (FG-Dynamics has a sidechain bus,
  but Sidechain Input should stay on Internal).
