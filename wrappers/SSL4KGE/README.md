# SSL4KGE: ClassicStrip panel for the real SSL 4K G and SSL 4K E

A Max for Live audio effect that hosts the licensed **SSL 4K G** or **SSL 4K E** VST3 inside
the `vst3host~` external, with a panel in the ClassicStrip style: same layout, knob painter
and LED gain-reduction meter. The **SSL Model** selector (below the status, and a MODEL knob
on the console and Mira) swaps the plug-in behind the panel. The **GR meter shows the gain reduction the plug-in itself
reports** through the PreSonus `IGainReductionInfo` extension. This is the same value
REAPER shows, and it covers compressor and gate together.

```
plugin~ ─► vst3host~ (4K G or 4K E) ─► plugout~ / live.meter~
              │ outlet 3: GR dB ──────────────► cs_grmeter.js (LED meter)
              │ outlet 4: param/loaded ──► ssl_map.js ──► panel (set, no feedback)
panel ─► [prepend name] ─► ssl_map.js ─► plug <path> / param <index> <0..1> ─► vst3host~
pattr (Blob) ⇄ vst3host~   full plug-in state saved in the Live Set
GR ─► ssl_map.js ─► [send pmc_meter] "<device id> <dB>"   ◄─ [r pmc_cmd] "editor <id>"
```

The strip also appears in **PoormansConsole** (`../PoormansConsole`), the console window
for the Master track. The console finds the strip through the Live API by its parameter
names, so **don't rename parameter longnames** without updating
`../PoormansConsole/profiles/ssl4kge.json`. The console build fails if they don't match.

## Requirements
- To rebuild the device: `vst3host~.mxo`, built with `vst3host~/build.sh` at the repository
  root. The build embeds it from `max-sdk/externals/`.
- SSL 4K G and SSL 4K E VST3s installed and licensed (`/Library/Audio/Plug-Ins/VST3/SSL 4K G.vst3`,
  `SSL 4K E.vst3`). Only the selected one has to be present.

## Install
Drag `SSL4KGE.amxd` from `dist/PoormansConsole/` onto an audio track. It is frozen with `cs_knob.js`,
`cs_grmeter.js` and `ssl_map.js` embedded. `vst3host~.mxo` is
embedded too, so it needn't be installed.

## Panel → SSL 4K G parameters
The indices are the 4K G's. The 4K E has the same controls in another order; the build matches
them by title (`other/ssl4ke_params.json`) and the map script sends each to the loaded model's index.

| Section | Control → parameter index |
|---|---|
| INPUT | INPUT → Input Trim 6 · MIC → Mic 10 · Ø → Polarity 11 · PRE → Pre 9 |
| FILTERS | HPF → 20 (fully left = OUT) · LPF → 21 (fully right, 22 kHz = OUT) · FLT IN → 19 |
| EQ | LF 25/24 · LMF 29/28/Q 30 · HMF 33/32/Q 34 · HF 36/35 · BELL 26, 37 · EQ IN 22 · E/G-TYPE → EQ Colour 23 (Black = G) · DYN PRE → 5 |
| DYNAMICS | RATIO 39 (40 = ∞) · THRESH 40 (+10 → −20 dB, 0.5 dB steps) · RELEASE 41 · MIX 42 · RANGE 46 · THRESH 47 · RELEASE 48 · DYN IN 38 · F.ATK 43 · AUTO make-up 44 · EXP 50 · gate F.ATK 49 |
| OUTPUT | OUTPUT → Output Trim 14 · ANALOG → Analogue VCA 13 · EDIT opens the SSL editor |

Settings that are not on the panel (Mic impedance, width, pan, fader, LMF ÷3, HMF ×3,
make-up offset, sidechain routing) can be set in the SSL editor (**EDIT**). They are saved
with the Live Set through the `pattr` blob. Changes made in the editor to panel
parameters move the panel knobs.

The dials use real units (dB, Hz, s, :1). `ssl_map.js` converts them with the loaded plug-in's
own tapers: piecewise-linear breakpoints extracted from its display strings into
`other/ssl4kg_params.json` and `other/ssl4ke_params.json`. Each `live.dial` exponent is fitted so that the Live knob
travel roughly follows the SSL knob. The bottom LED of the GR meter shows DYN IN.

## Two models in one panel
The 4K G and 4K E don't share one parameter table, so each SPEC entry in `ssl_map.js` carries,
per model, that plug-in's index and (where it differs) its taper. The panel is in 4K G units:

| | 4K G | 4K E |
|---|---|---|
| EQ gains (LF, LMF, HMF, HF) | ±18, ±22, ±22, ±20 dB | ±15 dB: the dials still go to the G's ends, and the 4K E stops at ±15 |
| E/G-TYPE (EQ Colour) | Pink (E) / Black (G) | off: the 4K E's EQ Colour has three settings (Brown, Black, Orange). Set it in the editor |
| Everything else | same ranges and tapers | |

The model's faceplate follows the selector: 4K G mid grey with a black LF, 4K E dark blue-grey
with a brown LF. The palettes are the console profile's `variants`.

### Switching models
- The colours change at once. The plug-in loads 150 ms after the selector stops moving, so a
  console knob dragged across a model doesn't load it.
- `vst3host~` bypasses audio while it loads, so the track plays dry for a moment.
- Loading closes an open plug-in editor. Press **EDIT** again.
- The panel's parameters and Bypass carry over. Settings only in the editor (width, pan,
  fader, 4K E's EQ Colour, …) don't, because each plug-in's state blob belongs to that plug-in.

### Loading a Live Set
`vst3host~` starts empty. `live.thisdevice` fires after Live restores the parameters, so the
saved model is the first plug-in loaded, and the saved blob reaches the plug-in that wrote
it. The panel's values are then pushed, so Live's stored values win over the blob. Sets
saved before the selector existed open on the 4K G.

## Rebuilding
```
tools/build_dump.sh            # only after an SSL update: re-dumps other/ssl4kg_params.json and ssl4ke_params.json
python3 other/build_device.py  # writes ../../dist/PoormansConsole/SSL4KGE.amxd, code/ssl_map.js, patchers/*.maxpat
```
Edit `other/ssl_map_template.js`, not `code/ssl_map.js`. The generic strip builder
(tapers, control factories, host wiring, `.amxd` writing) is `../../shared/strip.py`, shared
with `SSL4KB`, `SSLCS2`, `FGStress`, `FG2A`, `FG401`, `VTC`, `FG116`, `SSLBC2` and `FGDyn`. `code/cs_knob.js` and
`code/cs_grmeter.js` come from `~/dev/ClassicStrip/code`. The meter only gained a
`label` message.

To test in standalone Max, open `patchers/SSL4KGE_test.maxpat` with `dist/PoormansConsole` in Max's search path. It hosts the device
in `amxd~`, because `plugin~`/`plugout~` are silent outside Live.

## Tools
- `tools/vst3dump.cpp` prints every parameter with its display string at 201 normalized
  values, as JSON.
- `tools/grtest.cpp` is an offline check that the plug-in reports GR through
  `IGainReductionInfo` when hosted like `vst3host~`. Result for 4K G: the interface is on
  the controller, a −6 dBFS sine at a high ratio gives −20 dB, then the release recovers.
  Its compressor indices are the 4K G's; the 4K E was checked with `../FG116/tools/grtest.sh`
  (`PLUGIN=".../SSL 4K E.vst3" ../FG116/tools/grtest.sh 36=0.79 35=0.8 33=1 38=1`): GR
  reaches about −17 dB and recovers, latency 0.

## Notes
- The SSL 4K G and 4K E pass audio through unprocessed until its licence check completes. That
  check runs on the main run loop, which Max and Live always have. A bare command-line
  host has to spin `CFRunLoop` first (see `grtest.cpp`).
- GR is negative dB, polled every 30 ms (`@grinterval`). The meter ignores the sign and
  shows 1–20 dB.
- `ssl_map.js` ignores the plug-in's echo of a parameter for 300 ms after the panel
  sends it, so knobs don't jump back while you drag.
- When the plug-in loads, the panel values (Live parameters) are pushed to it, so
  Live's automation and stored values win over the blob for panel parameters.
- Not yet: external sidechain into `vst3host~` inlets 3–4, and reporting plug-in
  latency to Live (both report 0). SSL 4K B and SSL Native Channel Strip 2 (issue #47) have
  other ranges, stepped controls and missing parameters, so they aren't models here.
