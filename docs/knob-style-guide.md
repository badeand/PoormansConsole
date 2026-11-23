# Knob and button colours

This guide covers how to pick the cap colour of a knob and the LED colour of a button. It applies both to a wrapper's panel (`wrappers/*/other/build_device.py`) and to a device's column in PoormansConsole (`PoormansConsole/profiles/*.json`). The console, its Mira remote and the wrapper panels all draw from the same named palette, so a cap name means the same colour everywhere.

The profile format (`"cap"`, `"led"`, `"caps"` in `variants`) is documented in [PoormansConsole/README.md](../PoormansConsole/README.md).

## The rules, in order

1. **Follow the device.** If the hardware or the plug-in's editor colours its knobs, use the nearest cap from the palette. A wrapper's panel and its console column use the same caps.
2. **If the device has no colours of its own**, as with Live's native devices, use the conventions below.
3. **If no convention fits, use `grey`.**

Keep a device to a few caps. Colour marks what a knob belongs to (a band, a section), not what it does, and it only helps when the groups stand out.

## Palette

### Knob caps

| Cap | Hex | Needle on the remote | Used for |
|---|---|---|---|
| `red` | `#c42a2a` | light | EQ high band (HF) |
| `orange` | `#c8762a` | light | Drive, saturation, mic/preamp gain. EQ Eight band 7 |
| `green` | `#2e8a45` | light | EQ high-mid band (HMF). Expander/gate on a device without a `gate` colour |
| `lightblue` | `#5fa8dc` | dark | EQ Eight band 5 (console and remote only, see below) |
| `blue` | `#2c5fb0` | light | EQ low-mid band (LMF) |
| `navy` | `#00558a` | light | Plug-ins with navy knobs (SSLBC2) |
| `gate` | `#3f7d4f` | light | Gate/expander section (SSL4KG) |
| `brown` | `#6b4a32` | light | Mix/output section on a device that colours it brown (FGDyn). EQ Eight band 2 |
| `black` | `#1d1d1f` | light | EQ low band (LF). Plug-ins with black knobs |
| `grey` | `#9a9c9e` | dark | Default: level, dynamics, time, mix, output |
| `white` | `#e6e4dc` | dark | Filters (HPF/LPF). Plug-ins with white or cream knobs |

On the Mira remote, a knob's needle is drawn dark on light caps (luminance above 0.55) and light on the others.

### Button LEDs

| LED | Hex | Used for |
|---|---|---|
| `red` | `#e0362c` | Device power (`ON`), and switches the device itself lights red |
| `green` | `#35c25a` | A section's in/bypass switch (`EQ IN`, `FLT IN`), and power on Live's EQs and Utility |
| `amber` | `#e8a81e` | Mode and option switches: `AUTO`, `LINK`, `F.ATK`, `Ø`, `MONO`, `FREEZE` |
| `white` | `#f0eee6` | Switches that choose an alternate circuit or type: `G-TYPE`, `CIRC 2` |

## EQ bands

Colour a band's knobs by where the band sits in the spectrum, highest band first. A band's gain, frequency and Q all share its cap, so the band reads as one group.

| Bands | High → low |
|---|---|
| 1 (a single tone knob) | `grey` |
| 2 | `red`, `black` |
| 3 | `red`, `green`, `black` (Channel EQ) |
| 4 | `red`, `green`, `blue`, `black` (SSL4KG: HF, HMF, LMF, LF) |
| 8 | `red`, `orange`, `green`, `lightblue`, `blue`, `grey`, `brown`, `black` (EQ Eight, band 8 down to band 1) |

For 5–7 bands, keep `red` at the top and `black` at the bottom, and fill the middle in the EQ Eight order (`orange`, `green`, `lightblue`, `blue`, `grey`, `brown`), dropping colours from the end.

Filters are not bands: high-pass and low-pass knobs are `white`. A plug-in that colours its own filter knob (VTC's `HP FREQ` is `green`) keeps that colour, per rule 1.

## Other sections

| Section | Cap |
|---|---|
| Input gain, mic/preamp gain | `orange` for gain that adds colour or drive (SSL4KG `MIC`), otherwise `grey`. Always with an orange ring (see below) |
| Drive, saturation | `orange` (Saturator `DRIVE`) |
| Compressor (threshold, ratio, attack, release, makeup) | `grey` |
| Gate or expander | `gate` where it sits next to a compressor, `green` if the device's own panel uses green (FGDyn) |
| Mix, output, width, pan | `grey`. Mix and output also get a ring (see below) |
| Mode selectors (`TYPE`, `MODEL`) | `grey`, or the device's own colour |
| Send knobs (console mixer) | Not set by hand: each send is capped in its return track's colour |

## Ring colours on input, output and mix knobs

A knob that sets the level going in, the level coming out, or the dry/wet balance gets a coloured outer ring round the edge of its cap. The ring is separate from the cap: the cap keeps its usual colour, and the ring marks the knob's role. This shows the signal path across a device at a glance: in, then the processing, then out and mix.

| Ring | Hex | Controls |
|---|---|---|
| Orange | `#e07b22` | Input level: `INPUT`, `IN`, `IN dB`, input trim, mic/preamp gain |
| Blue | `#2c6cd0` | Output level: `OUTPUT`, `OUT`, `OUT dB`, makeup gain |
| Green | `#2fa84c` | Dry/wet: `MIX` |

Every other knob keeps the default dark rim. Some examples:

| Knob | Cap | Ring |
|---|---|---|
| `INPUT` (light panel) | `white` | orange |
| `INPUT` (dark panel) | `grey` | orange |
| `IN dB` | `white` | orange |
| `OUTPUT`, `OUT dB` | `white` | blue |
| `MIX` | `grey` | green |
| `MIX` on a device with blue caps | `blue` | green |

An input knob that drives a fixed-threshold compressor (FG116 `INPUT`, FGStress `INPUT`) gets both the orange ring and the red needle from the next section.

The builders don't draw rings yet: the console's `drawKnob` and `cs_knob.js` draw a fixed dark rim. The ring colour has to be added there, and to the Mira remote's dials where they support it, and profiles need a way to set it, before devices follow this section.

## Needle colours on compressors and gates

On a compressor or gate, the needle (the indicator line on the knob) shows what a control does, whatever its cap. This lets you find threshold, ratio, attack and release at a glance on any dynamics device, even one where every knob has the same cap.

| Needle | Hex | Controls |
|---|---|---|
| Red | `#e8402c` | How much compression or gating: threshold, gate threshold, peak reduction (FG2A `PEAK RED`), and an input knob that drives a fixed-threshold compressor (FG116 `INPUT`, FGStress `INPUT`) |
| Light blue | `#6cc4f0` | How strong the effect is: ratio, range, knee |
| Green | `#7cc84a` | How fast it starts: attack |
| Yellow | `#f0e040` | How it lets go: release, hold |

Every other knob, including makeup, mix, output and sidechain filters, keeps the default needle: light on dark caps, and dark on light caps on the remote. Use these colours only on dynamics controls, so a red needle always means threshold.

For example, a dynamics section with grey caps:

| Knob | Cap | Needle |
|---|---|---|
| `THRESH` | `grey` | red |
| `RATIO` | `grey` | light blue |
| `ATTACK` | `grey` | green |
| `RELEASE` | `grey` | yellow |

The builders don't draw these colours yet: the console and the Mira remote use a fixed needle colour, and each wrapper panel uses one needle colour for every knob. The needle colours have to be added to `shared/strip.py` (the dial's `needlecolor`) and to the console's `drawKnob` and `rdialColor` in `pmc_console_template.js`, and profiles need a way to set them, before devices follow this section.

## Devices with one knob colour

Many plug-ins use one knob colour throughout: FG401 (black), SSLBC2 (navy), FG116 (white for Vintage, black for Modern). Use that cap for every knob, including the console's `IN dB`/`OUT dB` readouts. Don't introduce band or section colours that the device doesn't have.

When a strip hosts several plug-ins (`variants`), give each variant the caps of its own editor in its `caps` map. VTC's New York, for example, is coloured by section, while London and Hollywood are all `black`.

## Adding a colour

Add a new cap only when no existing one is close to the device's own. A cap name is defined in three places, and they must stay in step:

- `shared/strip.py` (`CAP`), for the wrapper panels
- `PoormansConsole/other/pmc_console_template.js` (`CAP`), for the console and the Mira remote
- `PoormansConsole/other/build_console.py` (`CAPS`), which rejects unknown cap names in profiles

`lightblue` is currently defined only in the console and its check, because no wrapper panel uses it yet. Add it to `shared/strip.py` before using it on a panel.

Add the colour to the palette table above, then rebuild the strips and the console.
