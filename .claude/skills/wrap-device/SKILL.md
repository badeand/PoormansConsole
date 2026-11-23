---
name: wrap-device
description: Wrap a new device so PoormansConsole and its Mira remote show it, either a VST3 plug-in, given a Max for Live wrapper that hosts it in vst3host~, or a native Live device, added as a console profile. Use when the user wants a plug-in or device wrapped, supported, or added to the console.
---

A device is **wrapped** when PoormansConsole recognises it through a **profile** (`PoormansConsole/profiles/<id>.json`) and shows it as a column and on the Mira remote. There are two branches:

- **VST3 plug-in**: first build a **wrapper**, a Max for Live device that hosts the plug-in in `vst3host~` behind its own panel (`wrappers/SSL4KGE/` is the reference). Then write its profile.
- **Native Live device** (Compressor, Echo, …): write a native profile. No wrapper is needed.

Every built `.amxd`, the console and each wrapper, goes in `dist/PoormansConsole/`, the one folder the user adds to Live. Write it there with `m4l.write_amxd(m4l.dist_path(<name>), …)` (`shared/m4l.py`), never next to the sources.

`PoormansConsole/README.md` ("Adding a strip type", "Native Live devices", "Mira remote") is the source of truth for the profile format, caps, LEDs and remote limits. Read it before writing a profile.

## 1. Identify the device

If the user didn't name the device, ask which one. Work out the branch:

- VST3: find the bundle in `/Library/Audio/Plug-Ins/VST3/` or `~/Library/Audio/Plug-Ins/VST3/`. `vst3host~` hosts stereo audio effects (main in/out plus one sidechain bus). If the plug-in is mono-only or an instrument, tell the user before going further.
- Native: find the Live API `class_name`. It often differs from the name in Live's UI (Compressor is `Compressor2`, Utility is `StereoGain`). The README's native table lists the known ones.

When the user wants several plug-ins in one wrapper with a selector, find every bundle.

Done when you can name the branch and the exact bundle paths or `class_name`.

## 2. Build the wrapper (VST3 only)

Follow [VST3-WRAPPER.md](VST3-WRAPPER.md). Come back here when its build is clean.

## 3. Write the profile

Propose the console layout: sections, rows, labels, and caps that follow the device's own knob colours (`docs/knob-style-guide.md` has the palette, and the conventions for devices without their own colours, such as EQ bands). Get the user's OK before writing it. The console only has room for the controls a mix engineer reaches for. The rest stays on the device or in its editor.

The README covers the format. These constraints come up most often:

- **Mira remote budget.** Each row that has a knob takes one of 9 knob pairs. Every button in the profile goes into one row of 8. The console build fails if the profile has more.
- **ON button, every profile:** add `{"button": "Device On", "label": "ON", "led": "red"}`, usually in the first section. It counts towards the 8 remote buttons. `Device On` is Live's on/off switch, which every device has, so wrapper profiles may name it although it isn't in the wrapper's patcher. While it's off, the console dims the device's controls and ignores input to them, so profiles don't need an `enable` for it.
- **Wrapper profile:** `match` lists longnames that only this wrapper has, so the profile can't also match another wrapper. `source` points to the wrapper's generated `.maxpat` (`../wrappers/<Name>/patchers/<Name>.maxpat`). Use a `{"meter": "gr"}` row only if the wrapper sends GR (VST3-WRAPPER.md step 1).
- **Native profile:** use `"native": ["<class_name>"]`. Native profiles have no `meter` rows. Names are the ones the Live API reports, and the build can't check them, so step 6 confirms them.

## 4. Rebuild the console

```
python3 PoormansConsole/other/build_console.py
```

Done when it prints `profiles:` with the new id in the list. Each failure names the profile and the problem (missing parameter, hidden parameter, short names that aren't unique, too many controls for the remote). Fix the profile or the wrapper. The checks protect the Live API lookup at runtime, so keep them as they are.

## 5. Update the docs

- `PoormansConsole/README.md`: add a native device as a row in the "Native Live devices" table. For a wrapper, add it to "Requirements" next to `SSL4KGE.amxd` and to the rebuild commands.
- For a wrapper, write its own README (VST3-WRAPPER.md step 5).
- Device catalogue: run `python3 scripts/build_catalogue.py`. For a new profile it writes a starter `docs/devices/<profile id>/device.yaml` and stops. Fill in every `TODO` (the other devices' `device.yaml` files are examples), then run it again. Done when it prints the new device count and `docs/devices/<profile id>/` has `README.md` and `console.png` (and `live.png` for a wrapper). Look at the pictures: a wrapper's `live.png` should match its panel in Live.

## 6. Hand over the check in Live

Live and Mira run on the user's machine, so the user runs this check. Give them this checklist, trimmed to the branch:

- **Wrapper:** drag the `.amxd` from `dist/PoormansConsole/` onto an audio track. The status shows the plug-in's name. The panel's background matches the plug-in editor's background. A panel knob changes the plug-in (**EDIT** opens its editor). A change in the editor moves the panel knob. The GR meter moves when the plug-in compresses. After saving and reopening the Set, settings changed only in the editor are still there.
- **Console:** **OPEN CONSOLE** on the Master track shows a column with the right label. Its knobs move the device, and moving the device moves them. Double-clicking the device's title bar opens its editor (for a native device, it shows the device in Device View). Switching the device off (its title-bar switch in Live, or **ON** in the console) dims the column's controls, and they ignore the mouse and the remote until it's back on.
- **Max Console**, after a scan: no line saying that the device matched no profile, and no line listing missing parameter names. For a native device, ask the user to paste those lines. Fix the names in the profile, go back to step 4, and repeat until no names are missing.
- **Mira:** select the device in Live. The remote shows its knobs and buttons with their labels and colours.

The wrap is done when steps 4 and 5 are finished and the user reports that every item on the checklist passes. Commit only when the user asks.
