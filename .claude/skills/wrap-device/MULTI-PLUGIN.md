# A wrapper that switches between plug-ins

Read this when one wrapper hosts several plug-ins and a selector swaps between them (a product line in several finishes or models). `wrappers/FG116/` is the reference with a GR meter, and `wrappers/VTC/` is the reference without one. Start from the one that matches, in place of `SSL4KGE`, and follow [VST3-WRAPPER.md](VST3-WRAPPER.md) with the changes below.

## Check that one map fits every plug-in

The panel has one set of Live parameters, sent to whichever plug-in is loaded, so the plug-ins need identical parameter tables. `tools/build_dump.sh` dumps every plug-in, fails if a table differs from the first one, and writes the first one's dump to `other/<id>_params.json`. If the tables differ, tell the user before going further. A similarly named bundle with another table (Slate's plain `VM FG-116.vst3` next to Vintage and Modern) is a separate plug-in: leave it out and say so in the README.

Run `tools/grtest.sh` with `PLUGIN=` on every plug-in. Done when every table matches and you know GR and latency for each.

## The profile holds the variants

Write the profile before the wrapper, because the wrapper's build reads it. `variants` names the selector's longname and has one item per plug-in, in selector order, each with `label`, `colors` and `caps` (`PoormansConsole/README.md` documents the key). The labels become the selector's enum entries and the plug-in bundle names (`PLUGIN_PATH % label`), and the console checks that they match. The first item is the panel's saved look. Propose each plug-in's colours with the panel, sampled from a screenshot of each editor.

## What changes in the wrapper

- `s.host(None, ...)`: `vst3host~` starts empty. The map script loads the saved model on `init`, after Live has restored the parameters, so the saved state blob reaches the plug-in that wrote it.
- The selector is a `live.tab` Live parameter, so the console and Mira can switch models. Its varname is `Model`, and the map script reads it by that name.
- The build collects the **theme**: every box a switch recolours (background, sections, text and dim comments, dial caps and ticks, the GR meter's ink). It writes the theme and one `MODELS` entry per variant into the map script through `extra_js`.
- The map template switches models: it recolours at once, debounces the load (`SWITCH_MS`) so a knob dragged across a model doesn't load it, and pushes every panel value plus Bypass after `loaded`. A GR wrapper also forwards GR and drives the IN LED, as single-plug-in wrappers do.

## Check the switch

Live isn't available, so run the generated `code/<id>_map.js` in Node with Max stubbed (`outlet`, `Task`, `LiveAPI`, `patcher.getnamed`, `messnamed`). It is done when these pass: first load and a saved model each send exactly one `plug`, nothing goes to the plug-in before `loaded`, a burst of selector changes loads only the last model, every panel value and Bypass is pushed after each load, the theme is recoloured, and GR reaches `pmc_meter`. To check each look by eye, put that variant first in the profile, rebuild and run `scripts/build_catalogue.py`, then restore the profile and rebuild.

In the README and the Live checklist, add: switching plays the track dry for a moment, it closes an open editor, and only the panel's parameters and Bypass carry over.
