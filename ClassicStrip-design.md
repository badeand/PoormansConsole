# ClassicStrip: G-series console channel strip for Max for Live

A Max for Live audio effect modelled on the layout and behaviour of an SSL 4000 G-style channel strip. Wherever the Ableton DSP (`abl.*`) package has a suitable block, the device uses it.

Source: `~/dev/ClassicStrip` (git).

## Requirements
- Live 12 Suite (or Standard with Max for Live). Runs on Live's built-in Max 9.1.5: it uses only `abl.device.utility~`, `abl.dsp.saturator~` and `abl.dsp.envfollower~`. `abl.device.stereocompressor~` needs Max 9.2, so it was dropped.

## Install
Drag `ClassicStrip.amxd` onto an audio track. The build script writes it **frozen**, with `code/cs_knob.js` and `code/cs_grmeter.js` embedded, so no search path or manual Freeze is needed.

## Signal flow
| Stage | Implementation |
|---|---|
| Input trim, Ø phase | `abl.device.utility~` (gain, invert_phase_l/r) |
| ANALOG / DRIVE colouration | `abl.dsp.saturator~` (Soft Sine curve, oversampled, DC block, auto gain trim). Wet mix = ANALOG × (0.3 + 0.7 × DRIVE/12 dB), clipped to 0–1: subtle 30 % at DRIVE 0, fully wet from DRIVE 12 dB |
| HPF 16–350 Hz, 18 dB/oct · LPF 3–22 kHz, 12 dB/oct | `gen~` (no ABL equivalent at these slopes) |
| 4-band EQ: LF/HF shelf or bell, LMF/HMF parametric, E/G type | `gen~` biquads (ABL only has the fixed 3-band `channeleq~`) |
| Compressor: ratio 1–40, threshold +10…−20, release 0.1–4 s, PEAK, F.ATK | `gen~` (`strip_dyn.genexpr`), modelled on the console's channel compressor. See "Compressor model" below |
| Gate / expander: range, threshold, release, hold, EXP, FAST | same `gen~`, keyed 96 samples ahead of the audio so it opens just before the hit |
| Level detector (gate) | `abl.dsp.envfollower~` on max(abs(L), abs(R)), plus an instant peak hold inside the `gen~` |
| Output | `abl.device.utility~`, then a `gen~` safety clip (`strip_safety.genexpr`): transparent below −1 dBFS, tanh knee into a 0 dBFS ceiling |

Default order: Filters → EQ → Dynamics. **DYN PRE** moves the EQ after the dynamics. This works with two EQ instances, of which only one is active at a time, so there is no feedback loop and no click.

## Compressor model (rewritten 2026-11-12)
The first version used instant peak sensing, a 96-sample lookahead and a 6 dB knee. It already had 6–17 dB of gain reduction in place when a drum hit arrived, so it behaved like a clean limiter and flattened transients. That is the opposite of the console sound. The current model follows the published behaviour of the 4000 E/G channel compressor:

- **Feed-forward, no lookahead.** The audio path is still delayed by 96 samples for the gate, but the compressor's gain signal is delayed by the same amount, so the compressor reacts exactly when the hit arrives.
- **Normal mode: true-RMS log detector** (one-pole mean-square, 22 ms) with a **10 dB over-easy knee**. Attack is program dependent because of the detector itself, as in dbx-style RMS detectors: small level changes take about 30 ms to register, 20–30 dB hits about 3–5 ms. SSL quotes "program dependent, 3–30 ms".
- **F.ATK:** detector shortened to 3 ms, giving 20 dB of reduction in about 3 ms (SSL: "3 ms for 20 dB gain reduction").
- **PEAK:** peak sensing plus hard knee, 1.3 ms attack time constant (0.2 ms with F.ATK). The 4K G plug-in has no PEAK switch. It is kept from the E-series panel.
- **Slew limit:** gain reduction never rises faster than 20 dB per 3 ms in any mode, which also keeps gain moves click-free.
- **Release:** logarithmic (RC) curve, quick at first and then tailing off. RELEASE is the time to about 95 % recovery.
- **Auto make-up:** computed from ratio and threshold so that −18 dBFS (panel 0) stays at unity on the gain curve. Up to 20 dB at threshold −20.

Measured in an offline simulation of the shipped genexpr (48 kHz):

| Test | Old model | New model |
|---|---|---|
| Gain reduction already applied when a drum hit arrives (thr −10, 4:1) | 5.9 dB | 0 dB |
| Attack peak minus body level of a synthetic drum hit (dry 15.8 dB), thr −10, 4:1, normal | 18.1 dB | 25.1 dB |
| Same, F.ATK | 14.2 dB | 23.2 dB |
| Time to 63 % of final GR, normal RMS: 3 dB step / 20 dB step / 30 dB hit from silence | 16 / 1.7 / 0.5 ms | 11 / 4.5 / 2.9 ms |
| Time to 90 % of 20 dB GR with F.ATK | pre-clamped by lookahead | 3.4 ms |

Consequence: with a low threshold the auto make-up plus the passing transient can push hits into the output safety clip. Pull OUTPUT down, or use F.ATK, if the clip is audible.

Constants to tune by ear, all in `other/strip_dyn.genexpr`: `t_rms` (0.022 / 0.003), `knee` (10), `t_att` (PEAK: 0.0013 / 0.0002), `gr_slew` (20 dB per 0.003 s), release divisor (`exp(-3 / …)`).

## Behaviour notes
- **Threshold scale:** 0 on the panel = −18 dBFS. This matches the usual console calibration, so +10 = −8 dBFS and −20 = −38 dBFS.
- **G-TYPE:** bell bandwidth narrows as gain goes up (proportional Q), and the shelves get the slight G-series dip/bump. **E-TYPE:** constant Q, with shelves that have no overshoot.
- **Latency:** the device reports 96 samples (`LOOKAHEAD` in `build_device.py` must match `LA` in `strip_dyn.genexpr`). Only the gate uses it as lookahead.
- The ratio knob tops out at 40:1 (limiting for practical purposes).
- The GR meter shows 1–20 dB of compressor reduction. The bottom green LED lights while the gate is open.
- **ANALOG** was originally 100 % wet even at DRIVE 0, which sounded too gritty/noisy. It now blends in at 30 % and only goes fully wet as DRIVE rises (tune the 0.3 / 12. constants in `build_device.py`).
- Not implemented yet: external sidechain, filters/EQ to sidechain, and the 4K G plug-in's compressor MIX control.

## Frozen .amxd format (as written by the build script)
- Header: `ampf` + LE u32 4 + `aaaa` (audio effect), `meta` + LE u32 4 + LE u32 7, `ptch` + LE u32 payload length.
- Payload: `mx@c` + BE u32 16 + BE u32 0 + BE u32 offset of `dlst`, then the files back to back (main patch JSON first, ending `\n\0`).
- `dlst` (BE size) holds one `dire` per file, made of chunks `type` (Max file type: `JSON`, `TEXT` for .js, `svg `), `fnam` (name, NUL-padded to 4 bytes), `sz32`, `of32` (offset from `mx@c`), `vers` 0, `flag` (0x11 for the main device, 0 otherwise) and `mdat` (Mac epoch seconds).
- The main JSON also gets a `project` block (`amxdtype` 1633771873 = 'aaaa') and a `dependency_cache` listing the embedded files.

## Alternative: wrapping the real SSL 4K G plug-in (investigated 2026-11-14)
Instead of custom DSP, a device can host the licensed SSL 4K G VST3 and put its own panel on top. Findings:

- **`vst~` works** in Max for Live (`param <index> <0..1>`), but has known weak spots: plug-in state isn't saved with the Live Set reliably, cross-platform loading, and some CPU bugs in newer Max versions.
- **Gain reduction is not a parameter.** The REAPER parameter dump of SSL 4K G 1.3.1 (VST3 SDK 3.7.12) shows 58 parameters (0–57) and no meter or read-only parameter. `vst~` therefore cannot read GR.
- **GR is exposed only through the PreSonus `IGainReductionInfo` VST3 extension.** The binary contains `Presonus::IGainReductionInfo` and `Ssl::PresonusExtensionHandler` (plus `IContextInfoProvider` 2/3 for DAW fader/sends to SSL 360). REAPER reads it via `TrackFX_GetNamedConfigParm(..., "GainReduction_dB")`, which returned e.g. −0.897 dB. Live and `vst~` don't support this interface.
- The SSL 360 link protocol is proprietary and undocumented, so it was rejected as a GR source.
- Fallbacks if no custom external: a hidden second instance with **Dynamics In (38) = 0** and GR ≈ level(reference) − level(main), or estimating GR from threshold/ratio.
- **Chosen route: a custom `vst3host~` Max external** (C++, VST3 SDK hosting + max-sdk, macOS). It processes audio, sets parameters, opens the SSL editor, saves state via `getvalueof`/`setvalueof` (pattr Blob in Live), and polls `IGainReductionInfo` to a GR outlet in dB. Source delivered 2026-11-14 as `vst3host.zip`. It was not compiled yet when written.

### SSL 4K G 1.3.1 parameter indices (normalized 0–1)
0 Bypass · 1 External S/C · 2 Filters to Input · 3 Filters to S/C · 4 EQ to S/C · 5 Dynamics Pre-EQ · 6 Input Trim · 7 Impedance In · 8 Impedance · 9 Pre · 10 Mic · 11 Polarity · 12 Fader Level · 13 Analogue VCA · 14 Output Trim · 15 Width · 16 Width Mode · 17 Width Frequency · 18 Pan · 19 Filters In · 20 High Pass Filter · 21 Low Pass Filter · 22 EQ In · 23 EQ Colour · 24 LF Frequency · 25 LF Gain · 26 LF Type · 27 LMF div3 · 28 LMF Frequency · 29 LMF Gain · 30 LMF Q · 31 HMF x3 · 32 HMF Frequency · 33 HMF Gain · 34 HMF Q · 35 HF Frequency · 36 HF Gain · 37 HF Type · 38 Dynamics In · 39 Compressor Ratio · 40 Compressor Threshold · 41 Compressor Release · 42 Compressor Mix · 43 Compressor Fast Attack · 44 Compressor Auto Make-up · 45 Compressor Auto Make-up Offset · 46 Gate Range · 47 Gate Threshold · 48 Gate Release · 49 Gate Fast Attack · 50 Gate Expander · 51 S/C Listen · 52 GroupSense · 53 Lock Routing · 54 Lock Filters · 55 Lock EQ · 56 Lock Compressor · 57 Lock Gate

## Lessons learned
- Live 12 bundles Max 9.1.5, and `abl.device.stereocompressor~` first appears in 9.2. Check `/Applications/Ableton Live 12 Suite.app/Contents/App-Resources/Max` before using a new `abl.*` object.
- Live's Max doesn't use Max's File Preferences search path, so external .js files must be embedded (frozen).
- `plugin~`/`plugout~` are silent in standalone Max. Test with `patchers/ClassicStrip_test.maxpat`, which hosts the device in `amxd~`.
- A jspainter file must not call `mgraphics.init()`.
- Banging a `live.text` toggles it, so only bang `live.dial`s at load.
- Lookahead and instant peak sensing remove the attack transient, which removes the console character. Fix clicks by limiting the gain slew rate, not by reacting before the hit.
- The compressor can't be auditioned from here. Check changes by simulating the genexpr offline (attack/release times, static curve, drum-hit punch) and then by ear in Live.
- Plug-in GR meters in DAWs come from host extensions (PreSonus `IGainReductionInfo`, read-only VST3 parameters, AAX GR params), not from the audio. Check which one a plug-in implements before planning a wrapper.

## Rebuilding
`python3 other/build_device.py` regenerates the frozen `ClassicStrip.amxd`, `patchers/ClassicStrip.maxpat` and `patchers/ClassicStrip_test.maxpat` from `other/strip_eq.genexpr`, `other/strip_dyn.genexpr`, `other/strip_safety.genexpr` and `code/*.js`. `strip_gate.genexpr` is no longer used. Edit the layout and parameter ranges in the script.
