# VTC: one panel for Slate Digital's Virtual Tube Collection

A Max for Live audio effect that hosts **VM New York**, **VM London** or **VM Hollywood**
inside the `vst3host~` external. The **Tube Model** selector swaps the hosted plug-in. The
three have identical parameters, so the panel's settings carry over, and the panel and its
PoormansConsole column change to the selected model's colours and knob caps.

```
plugin~ ─► vst3host~ (starts empty) ─► plugout~ / live.meter~
              │ outlet 4: param/loaded ──► vtc_map.js ──► panel (set, no feedback)
panel ─► [prepend name] ─► vtc_map.js ─► plug <path> / param <index> <0..1> ─► vst3host~
pattr (Blob) ⇄ vst3host~   full plug-in state saved in the Live Set
[r pmc_cmd] "editor <id>" ─► vtc_map.js ─► open
```

**Don't rename parameter longnames** without updating
`../../PoormansConsole/profiles/vtc.json`. The console build fails if they don't match. The
profile's `variants` hold each model's name, colours and caps. This strip's build reads them
too, so the panel and the console always agree.

## Requirements
- To rebuild the device: `vst3host~.mxo`, built with `vst3host~/build.sh` at the repository
  root. The build embeds it from `max-sdk/externals/`.
- VM New York, VM London and VM Hollywood VST3s installed and licensed (iLok), in
  `/Library/Audio/Plug-Ins/VST3/Slate Digital/`.

## Install
Drag `VTC.amxd` from `dist/PoormansConsole/` onto an audio track. It is frozen with its
scripts embedded. `vst3host~.mxo` is
embedded too, so it needn't be installed.

## Panel → plug-in parameters
| Control (longname) | Range | Parameter index |
|---|---|---|
| model tabs (Tube Model) | New York, London, Hollywood | selects the plug-in |
| SATURATION (Saturation) | 1–10 | 3 |
| HP FREQ (HP Freq) | 10–250 Hz (the editor marks the bottom of the range Off) | 4 |
| OUTPUT (Output) | ±10 dB | 5 |
| MIX (Mix) | 0–100 % | 6 |
| IN dB (Input Gain) | ±24 dB | 7, Main Input Gain |
| OUT dB (Output Gain) | ±24 dB | 8, Main Output Gain |
| CONSOLE/PREAMP (Preamp Mode) | switch | 1, Mode |
| NORMAL/PUSH (Push) | switch | 2, Color |

Bypass (index 0) isn't on the panel. It can be set in the editor (**EDIT**), and the map
script carries it to the next model. Use Live's device on/off to switch the strip off.

## Switching models
- The colours change at once. The plug-in loads 150 ms after the selector stops moving, so a
  console knob dragged across a model doesn't load it.
- `vst3host~` bypasses audio while it loads, so the track plays dry for a moment.
- Loading closes an open plug-in editor. Press **EDIT** again.
- All nine parameters carry over. Any other state the outgoing plug-in keeps is not
  transferred, because each plug-in's state blob belongs to that plug-in.

## Loading a Live Set
`vst3host~` starts empty. `live.thisdevice` fires after Live restores the parameters, so the
saved model is the first plug-in loaded, and the saved blob reaches the plug-in that wrote
it. The panel's values are then pushed, so Live's stored values win over the blob.

## Checks
- **Gain reduction:** all three expose `IGainReductionInfo` on the controller, but it read
  0.00 dB in `tools/grtest.sh` at full Saturation with Push on, so the strip has no GR meter
  and the profile has no `meter` row.
- **Latency:** 0 samples for all three.

## Rebuilding
```
tools/build_dump.sh            # only after a plug-in update: re-dumps other/vtc_params.json
                               # and fails if the three plug-ins' parameters differ
python3 other/build_device.py  # writes ../../dist/PoormansConsole/VTC.amxd, code/vtc_map.js, patchers/*.maxpat
python3 ../../PoormansConsole/other/build_console.py
```
Edit `other/vtc_map_template.js`, not `code/vtc_map.js`.
