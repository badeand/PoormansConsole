# SSL4KB: ClassicStrip panel for the real SSL 4K B

A Max for Live audio effect that hosts the licensed **SSL 4K B** VST3 inside the
`vst3host~` external, with a panel in the ClassicStrip style and the layout of `SSL4KGE`:
same knob painter and LED gain-reduction meter. The **GR meter shows the gain reduction the
plug-in itself reports** through the PreSonus `IGainReductionInfo` extension.

```
plugin~ ─► vst3host~ "SSL 4K B" ─► plugout~ / live.meter~
              │ outlet 3: GR dB ──────────────► cs_grmeter.js (LED meter)
              │ outlet 4: param/loaded ──► ssl4kb_map.js ──► panel (set, no feedback)
panel ─► [prepend name] ─► ssl4kb_map.js ─► param <index> <0..1> ─► vst3host~
pattr (Blob) ⇄ vst3host~   full plug-in state saved in the Live Set
GR ─► ssl4kb_map.js ─► [send pmc_meter] "<device id> <dB>"   ◄─ [r pmc_cmd] "editor <id>"
```

The strip also appears in **PoormansConsole** through `../../PoormansConsole/profiles/ssl4kb.json`,
which finds it by its parameter names. **Don't rename parameter longnames** without updating
the profile. The console build fails if they don't match. The profile tells this device from
`SSL4KGE` by `Comp Ratio Step`, a name only this wrapper has.

## Requirements
- To rebuild the device: `vst3host~.mxo`, built with `vst3host~/build.sh` at the repository
  root. The build embeds it from `max-sdk/externals/`.
- SSL 4K B VST3 installed and licensed (`/Library/Audio/Plug-Ins/VST3/SSL 4K B.vst3`).

## Install
Drag `SSL4KB.amxd` from `dist/PoormansConsole/` onto an audio track. It is frozen with
`cs_knob.js`, `cs_grmeter.js`, `ssl4kb_map.js` and `vst3host~.mxo` embedded.

## Panel → SSL 4K B parameters
| Section | Control → parameter index |
|---|---|
| INPUT | INPUT → Input Trim 2 (±20 dB) · MIC → Mic 4 (+20…+70 dB) · Ø → Polarity 5 · PRE → Pre IN 3 |
| FILTERS | HPF → 10 (fully left = out) · LPF → 11 (fully right, 22 kHz = out) · FLT IN → 44 |
| EQ | LF 17/16 · LMF 20/19/Q 21 · HMF 23/22/Q 24 · HF 26/25 (gains ±15 dB) · BELL 18, 27 · EQ IN 14 · DYN PRE → 29 |
| DYNAMICS | RATIO 30 (stepped: out, 2:1, 4:1, 10:1, ds) · THRESH 31 (+10 → −20 dB, 0.5 dB steps) · RELEASE 32 (stepped: ds, .2, .4, .8, 1.6 s, auto) · MIX 33 · RANGE 34 · THRESH 35 · RELEASE 36 (stepped: .1 to 1.6 s) · DYN IN 28 · AUTO make-up 47 · EXP 37 |
| OUTPUT | OUTPUT → Output Trim 7 · ANALOG → Analogue VCA 43 · EDIT opens the SSL editor |

The stepped controls are switches on the plug-in, so they are stepped dials here
(`plugin_enum`), labelled with the plug-in's own display strings. Their longnames end in
`Step` (`Comp Ratio Step`, `Comp Release Step`, `Gate Release Step`), because a 4K G ratio
or release is continuous.

Settings that are not on the panel (width, pan, fader, make-up offset, sidechain routing)
can be set in the SSL editor (**EDIT**). They are saved with the Live Set through the
`pattr` blob. The bottom LED of the GR meter shows DYN IN.

## Rebuilding
```
tools/build_dump.sh            # only after an SSL update: re-dumps other/ssl4kb_params.json
python3 other/build_device.py  # writes ../../dist/PoormansConsole/SSL4KB.amxd, code/ssl4kb_map.js, patchers/*.maxpat
```
Edit `other/ssl4kb_map_template.js`, not `code/ssl4kb_map.js`. The build stops if an SSL update
moves a parameter (the `P` table in `other/build_device.py`). `code/cs_knob.js` and
`code/cs_grmeter.js` are copies of `SSL4KGE`'s.

To test in standalone Max, open `patchers/SSL4KB_test.maxpat` with `dist/PoormansConsole` in
Max's search path. It hosts the device in `amxd~`, because `plugin~`/`plugout~` are silent
outside Live.

## Checks
- **Gain reduction:** `tools/grtest.sh` (threshold, ratio 10:1, DYN IN, mix 100 %) reports
  `IGainReductionInfo` on the controller, about −7.6 dB on a −6 dBFS sine, then the release
  recovers.
- **Latency:** 0 samples.

## Notes
- The SSL passes audio through unprocessed until its licence check completes on the main
  run loop, which Max and Live always have.
- `ssl4kb_map.js` ignores the plug-in's echo of a parameter for 300 ms after the panel sends
  it, and pushes every panel value when the plug-in loads, so Live's stored values win over
  the blob.
