# SSLCS2: ClassicStrip panel for the real SSL Native Channel Strip 2

A Max for Live audio effect that hosts the licensed **SSL Native Channel Strip 2** VST3
inside the `vst3host~` external, with a panel in the ClassicStrip style and the layout of
`SSL4KGE`: same knob painter and LED gain-reduction meter. The **GR meter shows the gain
reduction the plug-in itself reports** through the PreSonus `IGainReductionInfo` extension.

```
plugin~ ─► vst3host~ "SSL Native Channel Strip 2" ─► plugout~ / live.meter~
              │ outlet 3: GR dB ──────────────► cs_grmeter.js (LED meter)
              │ outlet 4: param/loaded ──► sslcs2_map.js ──► panel (set, no feedback)
panel ─► [prepend name] ─► sslcs2_map.js ─► param <index> <0..1> ─► vst3host~
pattr (Blob) ⇄ vst3host~   full plug-in state saved in the Live Set
GR ─► sslcs2_map.js ─► [send pmc_meter] "<device id> <dB>"   ◄─ [r pmc_cmd] "editor <id>"
```

The strip also appears in **PoormansConsole** through `../../PoormansConsole/profiles/sslcs2.json`,
which finds it by its parameter names (`Comp Peak` and `Gate Hold`, which only this wrapper
has). **Don't rename parameter longnames** without updating the profile. The console build
fails if they don't match.

## Requirements
- To rebuild the device: `vst3host~.mxo`, built with `vst3host~/build.sh` at the repository
  root. The build embeds it from `max-sdk/externals/`.
- SSL Native Channel Strip 2 VST3 installed and licensed
  (`/Library/Audio/Plug-Ins/VST3/SSL Native Channel Strip 2.vst3`).

## Install
Drag `SSLCS2.amxd` from `dist/PoormansConsole/` onto an audio track. It is frozen with
`cs_knob.js`, `cs_grmeter.js`, `sslcs2_map.js` and `vst3host~.mxo` embedded.

## Panel → Channel Strip 2 parameters
| Section | Control → parameter index |
|---|---|
| INPUT | INPUT → Input Trim 2 (±20 dB) · Ø → Polarity 3 (no mic preamp on this plug-in) |
| FILTERS | HPF → 5 (fully left = OUT, up to 500 Hz) · LPF → 4 (fully right, 22 kHz = OUT) · FLT IN → 46 |
| EQ | LF 10/9 (±16.5 dB, 40–600 Hz) · LMF 12/11/Q 13 · HMF 15/14/Q 16 · HF 19/18 (±20 dB) · BELL 8, 17 · EQ IN 6 · G/E-TYPE → EQ Type 7 (on = E) · DYN PRE → 34 |
| DYNAMICS | RATIO 23 (1:1 to ∞, shown as 100:1) · THRESH 24 (−20 to +10 dB) · RELEASE 25 · MIX 26 · F.ATK 22 · PEAK 21 · AUTO make-up 49 · DYN IN 20 · gate RANGE 31 · THRESH 30 · RELEASE 32 · HOLD 29 · EXP 27 · gate F.ATK → Gate Attack 28 |
| OUTPUT | OUTPUT → Output Trim 39 · EDIT opens the SSL editor |

Settings that are not on the panel (width, pan, fader, make-up offset, sidechain routing)
can be set in the SSL editor (**EDIT**). They are saved with the Live Set through the
`pattr` blob. The bottom LED of the GR meter shows DYN IN.

Unlike the 4K strips, the plug-in's LPF is OUT at the **top** of its parameter range
(normalized 1), so its SPEC entry carries `outNorm: 1`, which `sslcs2_map.js` reads. The
compressor threshold rises from −20 to +10 dB, so it is a plain dial (the 4K strips' runs
the other way and is an enum).

## Rebuilding
```
tools/build_dump.sh            # only after an SSL update: re-dumps other/sslcs2_params.json
python3 other/build_device.py  # writes ../../dist/PoormansConsole/SSLCS2.amxd, code/sslcs2_map.js, patchers/*.maxpat
```
Edit `other/sslcs2_map_template.js`, not `code/sslcs2_map.js`. The build stops if an SSL update
moves a parameter (the `P` table in `other/build_device.py`). `code/cs_knob.js` and
`code/cs_grmeter.js` are copies of `SSL4KGE`'s.

To test in standalone Max, open `patchers/SSLCS2_test.maxpat` with `dist/PoormansConsole` in
Max's search path. It hosts the device in `amxd~`, because `plugin~`/`plugout~` are silent
outside Live.

## Checks
- **Gain reduction:** `tools/grtest.sh` (low threshold, high ratio, DYN IN, mix 100 %)
  reports `IGainReductionInfo` on the controller, −20 dB on a −6 dBFS sine, then the release
  recovers.
- **Latency:** 0 samples.

## Notes
- The SSL passes audio through unprocessed until its licence check completes on the main
  run loop, which Max and Live always have.
- `sslcs2_map.js` ignores the plug-in's echo of a parameter for 300 ms after the panel sends
  it, and pushes every panel value when the plug-in loads, so Live's stored values win over
  the blob.
