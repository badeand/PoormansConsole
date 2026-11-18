# SSLBC2: panel for SSL Native Bus Compressor 2

A Max for Live audio effect that hosts the licensed **SSL Native Bus Compressor 2** VST3
inside the `vst3host~` external, on a panel in the colours of the plug-in's editor. Its
**analog needle meter shows the gain reduction the plug-in itself reports** through the
PreSonus `IGainReductionInfo` extension.

```
plugin~ ─► vst3host~ "SSL Native Bus Compressor 2" ─► plugout~ / live.meter~
              │ outlet 3: GR dB ──────────────► cs_needlemeter.js (needle meter)
              │ outlet 4: param/loaded ──► sslbc2_map.js ──► panel (set, no feedback)
panel ─► [prepend name] ─► sslbc2_map.js ─► param <index> <0..1> ─► vst3host~
pattr (Blob) ⇄ vst3host~   full plug-in state saved in the Live Set
GR ─► sslbc2_map.js ─► [send pmc_meter] "<device id> <dB>"   ◄─ [r pmc_cmd] "editor <id>"
```

The strip also appears in **PoormansConsole** (`../../PoormansConsole`). The console finds
the strip through the Live API by its parameter names, so **don't rename parameter
longnames** without updating `../../PoormansConsole/profiles/sslbc2.json`. The console build
fails if they don't match. The profile also holds the strip's colours (`colors`).

## Requirements
- `vst3host~.mxo` in `~/Documents/Max 9/Packages/vst3host/externals`. Build it with
  `../../vst3host~/build.sh`.
- SSL Native Bus Compressor 2 VST3 installed and licensed:
  `/Library/Audio/Plug-Ins/VST3/SSL Native Bus Compressor 2.vst3`.

## Install
Drag `SSLBC2.amxd` from `dist/PoormansConsole/` onto an audio track. It is frozen with
`cs_knob.js`, `cs_needlemeter.js` and `sslbc2_map.js` embedded. The `.mxo` is **not**
embedded, so it must be installed as described above.

## Panel → plug-in parameters
| Control (longname) | Range | Parameter index |
|---|---|---|
| THRESHOLD (Threshold) | −20 to +20 dB | 2 |
| MAKEUP (Makeup) | −5 to +15 dB | 3 |
| ATTACK (Attack) | 0.1, 0.3, 1, 3, 10, 20, 30 ms | 4 |
| RELEASE (Release) | 0.1, 0.3, 0.4, 0.6, 0.8, 1.2 s, AUTO | 5 |
| RATIO (Ratio) | 1.5:1, 2:1, 3:1, 4:1, 10:1, 20:1, X | 6 |
| S/C HPF (Bus SC HPF) | off at the lowest position, then 20.8 to 185 Hz | 7 |
| MIX (Mix) | 0 to 100 % | 8 |
| IN (Bus Comp In) | on = Comp Bypass off | 10, inverted |

**EDIT** opens the plug-in's editor. External S/C, Oversampling and Mix Lock are set there,
and are saved with the Live Set through the `pattr` blob. Changes made in the editor to
panel parameters move the panel controls.

## Rebuilding
```
tools/build_dump.sh            # only after a plug-in update: re-dumps other/sslbc2_params.json
python3 other/build_device.py  # writes ../../dist/PoormansConsole/SSLBC2.amxd, code/sslbc2_map.js, patchers/*.maxpat
```
Edit `other/sslbc2_map_template.js`, not `code/sslbc2_map.js`. The build checks the
parameter indices against the dump's titles and fails if an update moved them. The generic
strip builder is `../../shared/strip.py`. `code/cs_knob.js` is a copy of `SSL4KG`'s.
`code/cs_needlemeter.js` is this strip's own meter.

To test in standalone Max, open `patchers/SSLBC2_test.maxpat` with `dist/PoormansConsole`
in Max's search path. It hosts the device in `amxd~`, because `plugin~`/`plugout~` are
silent outside Live.

## GR and latency
`tools/grtest.sh` builds and runs an offline check of the plug-in hosted like `vst3host~`.
`IGainReductionInfo` is on the controller. With Threshold at −20 dB, Ratio 4:1, the
fastest Attack and Release and a −6 dBFS sine, GR settles at −20 dB within about 0.3 s and
recovers in the silence. With the compressor bypassed it stays near 0 dB.

Latency is 0 samples with Oversampling off, 35 samples at 2x and 41 at 4x. Live doesn't
compensate for latency inside a Max for Live device, so Oversampling isn't on the panel.
Turning it on in the editor puts this track that many samples behind the others.

## Notes
- The needle covers 0 to 20 dB at 5 degrees per dB, as in the editor, and follows GR with a
  70 ms lag. Its backlight dims while IN is off.
- GR is negative dB, polled every 30 ms (`@grinterval`). The meter ignores the sign.
- `sslbc2_map.js` ignores the plug-in's echo of a parameter for 300 ms after the panel sends
  it, so knobs don't jump back while you drag.
- When the plug-in loads, the panel values (Live parameters) are pushed to it, so Live's
  automation and stored values win over the blob for panel parameters.
- Colours were sampled from a screenshot of the editor: background `#1a1a1a`, faceplate
  `#3f3d3d`, knob caps `#00558a`.
- Not yet: external sidechain into `vst3host~` inlets 3–4. Leave External S/C off.
