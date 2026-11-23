# Building a VST3 wrapper

This file covers the VST3 branch of [`wrap-device`](SKILL.md). The new wrapper goes in `wrappers/<Name>/`. `wrappers/SSL4KGE/` is the first wrapper, and it's the reference for every piece below. Read its README before you start.

When one wrapper hosts several plug-ins behind a model selector, read [MULTI-PLUGIN.md](MULTI-PLUGIN.md) first: it names the reference wrappers and what changes in each step below.

## 0. Copy or extract

`wrappers/SSL4KGE/other/build_device.py` mixes code that works for any plug-in (taper extraction with `raw_table`, `simplify` and `fit_exponent`, the `ssl_dial`/`ssl_button` control factories, the PoormansConsole link, and `.amxd` writing) with the SSL panel layout. The console's build already uses `shared/m4l.py` to write its `.amxd`, but the SSL wrapper still has its own copy of that code.

Ask the user which route to take:

- **Extract first (recommended).** This is the second wrapper, so the generic parts can move into `shared/`, and both wrappers would build on them. The extraction is done when rebuilding `SSL4KGE` produces an identical `code/ssl_map.js` and `patchers/SSL4KGE.maxpat` (`git diff` is clean). The `.amxd` embeds timestamps, so it will differ.
- **Copy and adapt.** This is quicker, but it duplicates about 300 lines that will drift apart.

## 1. Check that the plug-in can be hosted

Run these checks before any panel work, because their results decide what the panel and the profile can contain.

- **Parameters.** `tools/build_dump.sh` builds `vst3dump` and dumps every parameter with its display string at 201 normalized values. It takes `PLUGIN=<bundle path>`, but the output path `other/ssl4kg_params.json` is hard-coded. Point the new wrapper's copy at `other/<id>_params.json`. This step is done when the JSON has every parameter and the numeric parameters have numeric display strings.
- **Gain reduction.** Adapt `tools/grtest.cpp` to the plug-in. Does it report GR through `IGainReductionInfo`, and on the controller or on the component? Also check the dump for read-only parameters, which some plug-ins use as GR meters. If the plug-in has no GR source, the wrapper has no GR meter and the profile has no `meter` row. Tell the user.
- **Licence gating.** Some plug-ins (the SSL is one) pass audio through unprocessed until their licence check runs on the main run loop. A command-line test host has to spin `CFRunLoop` first, as `grtest.cpp` does. Silent GR in a test isn't proof that GR isn't supported.
- **Latency.** `vst3host~` reports `latency <samples>`. Live doesn't compensate for latency inside a Max for Live device, so tell the user if the value isn't zero.

## 2. Choose the panel

From the dump, propose which parameters go on the panel, how they're laid out, and the longname of each one. Get the user's OK. Settings left off the panel stay reachable in the plug-in's editor and are saved through the `pattr` blob.

Longnames are the console's contract, so they have to be:
- automatable (not Stored Only or Hidden),
- unique in their short names too, because the Live API reports short names,
- final. Renaming a longname later breaks the profile.

A dial whose range runs high to low (min > max) can't be a `live.dial`. Make it an enum, as the SSL threshold is, with `enumStart`, `enumStep` and `enumMax` in its SPEC entry.

**Background colour.** The wrapper's background matches the plug-in editor's main background, so it reads as the same device. Find the hex value: when the bundle's `Contents/Resources/` holds the editor's background image, sample its dominant colour; many bundles keep their graphics in a packed resource file (Slate's do), and then you ask the user for a screenshot of the plug-in's editor and sample that. Propose the hex value with the panel layout. Choose the section fill, section border and text colours so they stay legible on it (`shared/strip.py`'s `SECTION`, `SECTION_BORDER`, `TEXT` and `TEXT_DIM` fit a dark grey background).

## 3. Create the wrapper

Start from `wrappers/SSL4KGE/`, with names changed to the new device's (`ssl` becomes `<id>`, `SSL4KGE` becomes `<Name>`).

Change these for the new plug-in:
- In `other/build_device.py`: `PLUGIN_NAME`, the params JSON, the panel code, the `sslhost` and `sslstate` varnames, the `pattr` longname `SSL State` (keep `parameter_invisible`), the patcher `description`, and the output file names.
- In `other/build_device.py`: the full-device `panel` colour, set to the plug-in's background from step 2 (define it in the wrapper's own build, in place of the shared `BG`), and the section and text colours chosen with it.
- In `other/<id>_map_template.js`: the `status("SSL 4K G")` text. The SPEC name `DynIn` drives the GR meter's bottom LED through outlet 1. Point it at the plug-in's matching switch, or drop it.

Keep these unchanged, because the console, the remote and saving in Live depend on them:
- the `vst3host~` wiring, and `pattr` bound as a Blob for the full plug-in state,
- the PoormansConsole link: `live.thisdevice` → `init`, `[r pmc_cmd]` → `editor`, and `msg_float` → `pmc_meter`,
- the 300 ms feedback guard, and `pushAll` on `loaded`, so Live's stored values win over the blob.

Copy `code/cs_knob.js`, `code/cs_grmeter.js`, `tools/` and `.gitignore`. Edit `other/<id>_map_template.js`. The build generates `code/<id>_map.js`.

## 4. Build

```
python3 wrappers/<Name>/other/build_device.py
```

The build is done when it writes `dist/PoormansConsole/<Name>.amxd` (`shared/strip.py` puts it there through `m4l.dist_path`; never write a device anywhere else), `code/<id>_map.js`, `patchers/<Name>.maxpat` and `patchers/<Name>_test.maxpat`, and every panel control has a SPEC entry (each `ssl_dial` or `ssl_button` call adds one).

## 5. README

Write `wrappers/<Name>/README.md` on the model of `wrappers/SSL4KGE/README.md`: the signal-flow sketch, requirements (plug-in licensed; `vst3host~.mxo` is embedded by `shared/strip.py`), a table of panel controls and the parameter index each one sets, how to rebuild, the result of the GR check, latency, and notes.

Then go back to step 3 of [`SKILL.md`](SKILL.md).
