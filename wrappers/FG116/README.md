# FG116: one panel for Slate Digital's FG-116 Blue Series

A Max for Live audio effect that hosts **VM FG-116 Vintage** or **VM FG-116 Modern**, Slate
Digital's FET compressors, inside the `vst3host~` external. The **FET Model** selector swaps
the hosted plug-in. The two have identical parameters, so the panel's settings carry over, and
the panel and its PoormansConsole column change to the selected model's colours and knob caps:
silver with white caps for Vintage, blue with black caps for Modern. The **GR meter shows the
gain reduction the plug-in itself reports** through the PreSonus `IGainReductionInfo`
extension.

```
plugin~ ─► vst3host~ (starts empty) ─► plugout~ / live.meter~
              │ outlet 3: GR dB ──────────────► cs_grmeter.js (LED meter)
              │ outlet 4: param/loaded ──► fg116_map.js ──► panel (set, no feedback)
panel ─► [prepend name] ─► fg116_map.js ─► plug <path> / param <index> <0..1> ─► vst3host~
pattr (Blob) ⇄ vst3host~   full plug-in state saved in the Live Set
GR ─► fg116_map.js ─► [send pmc_meter] "<device id> <dB>"   ◄─ [r pmc_cmd] "editor <id>"
```

**Don't rename parameter longnames** without updating
`../../PoormansConsole/profiles/fg116.json`. The console build fails if they don't match. The
profile's `variants` hold each model's name, colours and caps. This wrapper's build reads them
too, so the panel and the console always agree.

## Requirements
- To rebuild the device: `vst3host~.mxo`, built with `vst3host~/build.sh` at the repository
  root. The build embeds it from `max-sdk/externals/`.
- VM FG-116 Vintage and VM FG-116 Modern VST3s installed and licensed (iLok), in
  `/Library/Audio/Plug-Ins/VST3/Slate Digital/`. The older single `VM FG-116.vst3` in the
  same folder has different parameters (Noise Reduction, no Circuit or sidechain HP) and isn't
  used.

## Install
Drag `FG116.amxd` from `dist/PoormansConsole/` onto an audio track. It is frozen with
`cs_knob.js`, `cs_grmeter.js` and `fg116_map.js` embedded. `vst3host~.mxo` is
embedded too, so it needn't be installed.

## Panel → plug-in parameters
| Control (longname) | Range | Parameter index |
|---|---|---|
| model tabs (FET Model) | Vintage, Modern | selects the plug-in |
| INPUT (Input) | −60–0 dB | 1 |
| OUTPUT (Output) | −60–0 dB | 2 |
| RATIO (Ratio) | 4:1, 8:1, 12:1, 20:1 | 3 |
| ATTACK (Attack) | 1–7 | 4 |
| RELEASE (Release) | 1–7 | 5 |
| MIX (Mix) | 0–100 % | 9 |
| COMP (Compression) | switch (the editor's attack OFF) | 6 |
| CIRC 1/2 (Circuit) | switch | 7 |
| SC HP (Sidechain HP) | switch | 8 |
| IN dB (Input Gain) | ±24 dB | 11, Main Input Gain |
| OUT dB (Output Gain) | ±24 dB | 12, Main Output Gain |

Settings that are not on the panel (Bypass, Sidechain Input, Sidechain Ext Input Gain) can be
set in the editor (**EDIT**). They are saved with the Live Set through the `pattr` blob, and
the map script carries Bypass to the next model. Use Live's device on/off to switch the
wrapper off. The bottom LED of the GR meter (**IN**) is lit unless the plug-in is bypassed in
its editor.

## Switching models
- The colours change at once, the GR meter's numbers included. The plug-in loads 150 ms after
  the selector stops moving, so a console knob dragged across a model doesn't load it.
- `vst3host~` bypasses audio while it loads, so the track plays dry for a moment.
- Loading closes an open plug-in editor. Press **EDIT** again.
- The twelve panel parameters and Bypass carry over. Sidechain Input, Sidechain Ext Input
  Gain and any other state the outgoing plug-in keeps are not transferred, because each
  plug-in's state blob belongs to that plug-in.

## Loading a Live Set
`vst3host~` starts empty. `live.thisdevice` fires after Live restores the parameters, so the
saved model is the first plug-in loaded, and the saved blob reaches the plug-in that wrote
it. The panel's values are then pushed, so Live's stored values win over the blob.

## Checks
- **Gain reduction:** both expose `IGainReductionInfo` on the controller. In
  `tools/grtest.sh` (Input 0 dB, ratio 20:1, −6 dBFS sine) Vintage settles at about −29 dB
  and Modern at about −18 dB, then both recover in the silence.
- **Latency:** 0 samples for both.

## Rebuilding
```
tools/build_dump.sh            # only after a plug-in update: re-dumps other/fg116_params.json
                               # and fails if the two plug-ins' parameters differ
python3 other/build_device.py  # writes ../../dist/PoormansConsole/FG116.amxd, code/fg116_map.js, patchers/*.maxpat
python3 ../../PoormansConsole/other/build_console.py
```
Edit `other/fg116_map_template.js`, not `code/fg116_map.js`. The build checks the parameter
indices against the dump's titles and fails if an update moved them. `code/cs_knob.js` and
`code/cs_grmeter.js` are copies of `SSL4KGE`'s.

To test in standalone Max, open `patchers/FG116_test.maxpat` with `dist/PoormansConsole` in
Max's search path. It hosts the device in `amxd~`, because `plugin~`/`plugout~` are silent
outside Live.
