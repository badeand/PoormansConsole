# PoormansConsole: one window for every channel strip

A Max for Live audio effect for the **Master track**. **OPEN CONSOLE** opens a floating
window with one column per track that has a supported device, in the style of a
console or SSL 360's plug-in mixer. A track with several devices shows them stacked top to
bottom in processing order (device chain order; devices inside racks depth-first). Each column has the track name and colour, the track's
output meter, INPUT/MIC, filters, the 4-band EQ, the compressor with its GR meter, OUTPUT,
and a MIX section with Live's own SOLO, MUTE and track volume fader. The gate is left out.

For how to install and use the console, the Mira remote and the wrappers, see the
[user manual](../docs/manual/README.md).

```
PoormansConsole.amxd (Master)
 ├─ live.thisdevice → init ─┐
 ├─ OPEN → fit + pcontrol ──┼─► [p PoormansConsole] window
 │                          │     └─ jsui pmc_console.js
 │                          │          Live API: find strips, observe + set their parameters
 │   [r pmc_meter] ─────────┘          ◄─ "<device id> <dB>" from every strip
 └─ status ("3 strips")                ─► messnamed pmc_cmd "editor <device id>"
```

The console changes nothing in the audio path. Every knob edits the strip's own Live
parameter (DeviceParameter `value`), so the strip panel, automation and undo stay in sync.
Changes made elsewhere (on the strip, by automation, or in the SSL editor) move the
console knobs.

## Use
- Drag a knob up or down. Hold **shift** for fine control. Double-click a knob to reset it
  to its default.
- Click a button to toggle it. The EQ and COMP sections dim when EQ IN or DYN IN is off.
- The meter under the header is Live's output meter for the track (`output_meter_left/right`,
  in Live's own 0..1 meter scale: amber from 0.8, red from 0.92), with a 1.5 s peak hold.
  MIDI tracks without an instrument show NO AUDIO.
- MIX controls the Live track, not the strip: **SOLO** and **MUTE** toggle the track's solo
  and mute (a red outline on MUTE means the track is muted by another track's solo), and the
  fader is the track volume (drag, shift = fine, double-click = 0 dB). Soloing from the
  console is additive, like Live's Cmd/Ctrl-click. The Master track has no SOLO/MUTE.
  A track with several devices has one column, with one meter and one MIX section.
- Click a **track header** or a device's title bar to select that track in Live.
  **Double-click** a device's title bar to open its editor (or, on a track with only one
  device, the track header).
- Click a device's **title bar** to fold it to just its title bar (the triangle points
  right), and click it again to unfold it, like collapsing a device in Live. The MIX row
  moves up or down to sit below the tallest column. Folds are kept through rescans but
  not when the Live Set is reloaded. A double-click opens the editor and leaves the fold
  as it was.
- Live's **group tracks**: a bar in the group's colour with its name runs above the
  headers of the group's columns, one row of bars per nesting level. Click a bar to fold
  the group in Live (`fold_state`), or to unfold it. While a group is folded, its tracks'
  columns are hidden and the group track has a column of its own, if any of its tracks has
  a strip. Otherwise a group track has a column only when it has a strip itself.
- The console rescans automatically when tracks or devices are added, removed or moved.
  **RESCAN** forces a rescan. Strips inside racks are found up to 4 levels deep, but a
  change inside a rack chain needs RESCAN.
- The window sizes itself to the columns each time **OPEN CONSOLE** is pressed, up to
  1800 x 1200 px. Scroll if there are more columns, or taller stacks, than fit.

## Mira remote
The device has a `mira.frame` (tab **Poormans Console**) in its own window, which **MIRA**
opens, so the [Mira](https://cycling74.com/products/mira) iPad app shows a remote for the
**current strip**: the device selected in Live (the appointed
device) when it's a supported strip; otherwise the strip already shown, if it's on the
selected track; otherwise the selected track's first strip. When the selected track has no
strips, the remote keeps the last one.

- The header shows the track name and the device (`(2 of 3)` on a track with several).
- Up to 9 knob pairs, laid out like the console's two-wide rows (read top to bottom, then
  left to right), with each knob's label and value. Each console row with knobs takes one
  pair. Up to 8 buttons in a row below them (a button with an `off` label shows it when off).
  Knobs have the console's cap colours (as the dial's face, with a dark needle on light
  caps), rings (as the dial's outline) and needle colours, and buttons light in their LED
  colour.
  A lone knob leaves the pair's right slot empty.
- Knobs and buttons with no parameter for the current device (an empty slot, or a profile
  name the device doesn't have) are hidden and moved out of the frame, so Mira drops them.
  They're built that way (hidden, outside the frame) and only move in when shown, so Mira
  never shows a stray control while the device loads or for a slot no profile uses.
- MIX column: GR bar (strips that send GR), the track's output meter, the volume fader,
  SOLO and MUTE (not on the Master track).
- **PREV** and **NEXT** (bottom right) step to the previous or next device on the same track,
  in processing order, by selecting it in Live (Device View follows). Each shows only when
  there's a device in its direction, so neither shows on a track with one device.
- **PREV TRK** and **NEXT TRK** (top right) step to the previous or next track that has a
  strip (the console's columns, in track order), by selecting it in Live. The remote shows
  the device Live selects on that track when it's a strip, else the track's first strip.
  Each shows only when there's such a track in its direction.
- Everything edits the same Live parameters as the console, so the console, the device and
  the remote stay in sync. Knob tapers match the console.
- The remote is plain Max UI objects in the `[p PoormansRemote]` subpatcher (Mira can't
  mirror the console's jsui). Placed outside the device's visible width in Live, Mira showed
  the tab but no objects. It has no `panel` objects: Mira draws panels on top of
  everything else in the frame and hides the controls. The build fails if a
  profile has more knob rows or buttons than the remote has slots.

## Requirements
- Live 12 with Max for Live.
- Every built device, this one and the strips, is written to `dist/PoormansConsole/` at the
  repo root. Add that folder to Live's browser (**Places → Add Folder…**).
- Strips must be built with the PoormansConsole link (current `SSL4KGE.amxd`,
  `SSL4KB.amxd`, `SSLCS2.amxd`, `FGStress.amxd`, `FG2A.amxd`, `FG401.amxd`, `VTC.amxd`, `FG116.amxd`, `SSLBC2.amxd` or `FGDyn.amxd`). Older
  strip builds still appear and can be edited from the console, but they don't send GR
  and can't open their editor from it.
- This device only works inside Live. The Live API isn't available in standalone Max.

## Adding a strip type
Every device type is a profile in `profiles/*.json`:

| Key | Meaning |
|---|---|
| `id`, `label` | Internal name, and the device name shown in the header |
| `match` | Parameter **longnames** that must **all** exist on a Max for Live device for it to be shown with this profile. Only automatable parameters count: the Live API doesn't list 'Stored Only' or 'Hidden' ones, and the build rejects them |
| `source` | That device's generated `.maxpat`. The build reads the knob exponents from it and fails if a parameter used in the profile doesn't exist |
| `sections[]` | `name`, optional `enable` (a parameter that dims the section's knobs when off), `rows[]` |
| names | Profiles use longnames. The Live API reports a parameter's **short name**, so the build translates the names and requires the device's short names to be unique |
| `Device On` | Live's on/off switch, which every device has. The console observes it for every profile: while it's off, the device's controls are dimmed and ignore the mouse and the Mira remote. Show it as `{"button": "Device On", "label": "ON", "led": "red"}`. Strip profiles may name it although it isn't in the strip's patcher |
| `variants` | For a strip that hosts several plug-ins: `{"param": <enum longname>, "items": [{"label", "colors", "caps": {longname: cap}}, ...]}`, one item per enum entry, in order. The block's title, colours and knob caps, and the remote's, follow the parameter. `param` must be a control in the profile |
| row item | `{"knob": longname, "label", "cap", "ring"?, "needle"?}` · `{"button": longname, "label", "off"?, "led"}` · `{"meter": "gr", "label"}` (full width). Up to 2 items per row |
| `ring`, `needle` | Optional on a knob item. `ring`: `input`, `output` or `mix`, a coloured ring round the cap. `needle`: `threshold`, `ratio`, `attack` or `release`, the needle's colour on a dynamics control. A wrapper's panel reads them from its profile (`profile_roles` in `shared/strip.py`), so both mark the same knobs |
| `show` | Optional on a knob or button item: a parameter that hides the item's whole row while it's off, and the device block shrinks to fit (EQ Eight's band switches). The Mira remote keeps the row |

Caps: red, green, blue, black, brown, grey, white, gate, orange, navy, lightblue. LEDs: red, green, amber, white. Which cap and LED to give a control: [docs/knob-style-guide.md](../docs/knob-style-guide.md).

To make a new device send meters, send `<its Live device id> <value>` to the global
`pmc_meter` receive. To let it open its editor, handle `editor <id>` from `[r pmc_cmd]`.
See `init`, `msg_float` and `editor` in `wrappers/SSL4KGE/other/ssl_map_template.js`.

## Native Live devices
Live's own devices get a column too, each with the track's meter and MIX section:

| Profile | Device (`class_name`) | Shows |
|---|---|---|
| `live_compressor` | Compressor (`Compressor2`) | threshold, ratio, attack, release, knee, mix, auto release, output, makeup |
| `live_glue` | Glue Compressor (`GlueCompressor`) | threshold, ratio, attack, release, range, mix, soft clip, makeup |
| `live_channeleq` | Channel EQ (`ChannelEq`) | high, mid gain and frequency, low, HPF, output |
| `live_eq8` | EQ Eight (`Eq8`) | gain and frequency of the bands switched on (A curve), output, scale |
| `live_utility` | Utility (`StereoGain`) | gain, width, balance, mono, L/R phase |
| `live_delay` | Delay (`Delay`) | left delay time (synced, 16ths), feedback, mix, on |
| `live_echo` | Echo (`Echo`) | left delay time (synced, 16ths), feedback, reverb, mix, on |
| `live_saturator` | Saturator (`Saturator`) | drive, type, output, mix, on |
| `live_reverb` | Reverb (`Reverb`) | predelay, size, decay, mix, width, freeze |

A native profile has `"native": ["<class_name>", ...]` in place of `match` and `source`, and
uses the parameter names the Live API reports. The build can't check those names, so after
each scan the Max Console lists any profile name a device doesn't have, along with all the
names it does have. A missing parameter shows as a dimmed control. Like every profile, a native one has an ON
button for `Device On`, and the device's controls dim when it's off. Native devices have no
GR meter, and the build rejects `meter` rows in native profiles. Knobs on a positive
range of 100:1 or more, such as a frequency in Hz, use a log taper. Double-click a
native device's title bar to select it and show it in Device View.

## Rebuilding
```
python3 wrappers/SSL4KGE/other/build_device.py       # first, if a strip changed (profile source)
python3 wrappers/SSL4KB/other/build_device.py
python3 wrappers/SSLCS2/other/build_device.py
python3 wrappers/FGStress/other/build_device.py
python3 wrappers/FG2A/other/build_device.py
python3 wrappers/FG401/other/build_device.py
python3 wrappers/VTC/other/build_device.py
python3 wrappers/FG116/other/build_device.py
python3 wrappers/SSLBC2/other/build_device.py
python3 wrappers/FGDyn/other/build_device.py
python3 PoormansConsole/other/build_console.py  # writes dist/PoormansConsole/PoormansConsole.amxd, code/pmc_console.js, patchers/
```
Edit `other/pmc_console_template.js`, not `code/pmc_console.js`. The `.amxd` writer is
shared in `shared/m4l.py`, and the VST3 strips' builder in `shared/strip.py`.

The device catalogue, [`docs/devices/`](../docs/devices/README.md), has a page for every
profile, with pictures of the device and its console column rendered from these sources.
Rebuild it after the console with `python3 scripts/build_catalogue.py` (needs `node` and
`rsvg-convert`). Each device's metadata is `docs/devices/<profile id>/device.yaml`.
The [user manual](../docs/manual/README.md) is written by hand; rebuild its pictures with
`python3 scripts/build_manual.py`. After either, `python3 scripts/build_pdf.py` collects
the README, the manual and the catalogue into `dist/PoormansConsole-UserDocumentation.pdf`
(needs `pandoc` and Google Chrome or Chromium).

## Notes
- Live API ids are only valid for the current session. The console never saves them and
  rescans on load. Each strip re-reads its own id every 2 s, so a strip that moves to
  another track keeps its meter working.
- Each strip sends GR only when it changes by 0.05 dB or more, plus once per second, so
  a console opened later still gets a value.
- Every step of a knob drag is a separate undo entry in Live.
- After every scan the Max Console lists the track count, the strip count, and each Max device that matched no profile, with the parameter names it was missing.
- The window redraws at up to 30 fps while any track meter moves.
- Not yet: Live's track pan, banking, and a per-strip GR peak hold.
