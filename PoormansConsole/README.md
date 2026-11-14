# PoormansConsole: one window for every channel strip

A Max for Live audio effect for the **Master track**. **OPEN CONSOLE** opens a floating
window with one column per channel strip device in the Live Set, in the style of a
console or SSL 360's plug-in mixer. Each column has the track name and colour, INPUT/MIC,
filters, the 4-band EQ, the compressor with its GR meter, and OUTPUT. The gate is left out.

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
- Click a **track header** to select that track in Live. **Double-click** the header to
  open the strip's SSL editor.
- The console rescans automatically when tracks or devices are added, removed or moved.
  **RESCAN** forces a rescan. Strips inside racks are found up to 4 levels deep, but a
  change inside a rack chain needs RESCAN.
- The window sizes itself to the strips each time **OPEN CONSOLE** is pressed, up to 1800 px wide. Scroll
  sideways if there are more strips than fit.

## Requirements
- Live 12 with Max for Live.
- Strips must be built with the PoormansConsole link (current `SSL4KGStrip.amxd`). Older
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
| row item | `{"knob": longname, "label", "cap"}` · `{"button": longname, "label", "off"?, "led"}` · `{"meter": "gr", "label"}` (full width). Up to 2 items per row |

Caps: red, green, blue, black, brown, grey, white, gate, orange. LEDs: red, green, amber, white.

To make a new device send meters, send `<its Live device id> <value>` to the global
`pmc_meter` receive. To let it open its editor, handle `editor <id>` from `[r pmc_cmd]`.
See `init`, `msg_float` and `editor` in `SSL4KGStrip/other/ssl_map_template.js`.

## Rebuilding
```
python3 SSL4KGStrip/other/build_device.py       # first, if the strip changed (profile source)
python3 PoormansConsole/other/build_console.py  # writes PoormansConsole.amxd, code/pmc_console.js, patchers/
```
Edit `other/pmc_console_template.js`, not `code/pmc_console.js`. The `.amxd` writer is
shared in `shared/m4l.py`.

## Notes
- Live API ids are only valid for the current session. The console never saves them and
  rescans on load. Each strip re-reads its own id every 2 s, so a strip that moves to
  another track keeps its meter working.
- Each strip sends GR only when it changes by 0.05 dB or more, plus once per second, so
  a console opened later still gets a value.
- Every step of a knob drag is a separate undo entry in Live.
- After every scan the Max Console lists the track count, the strip count, and each Max device that matched no profile, with the parameter names it was missing.
- Not yet: Live's own track fader/pan/mute/solo, banking, and a per-strip GR peak hold.
