// PoormansConsole – console window (jsui inside the device's floating [p PoormansConsole] window)
// GENERATED into code/pmc_console.js by other/build_console.py – edit other/pmc_console_template.js.
//
// Finds every channel strip device in the Live Set through the Live API, matching each
// Max for Live device against the PROFILES (profiles/*.json, by parameter names), and each
// native Live device by its class_name (profiles with "native"). Every
// profile parameter is observed ("value") and edited through its DeviceParameter, so the
// strip's own panel, automation and undo stay in sync. Meters arrive on the global receive
// "pmc_meter" as "<device id> <value>"; commands go out on "pmc_cmd".
//
// Every strip also shows its Live track's mixer: a stereo output meter under the header
// (Track output_meter_left/right) and a MIX section at the bottom with SOLO, MUTE and the
// track volume fader (Track solo/mute, mixer_device volume), with a send knob per return
// track (A, B, ...: mixer_device sends) and a horizontal pan slider (mixer_device panning)
// above them. Several strips on one track share that
// track's mixer.
//
// messages: init (from live.thisdevice) · scan · fit (size the open window to the strips)
//           list <device id> <dB> (meter, from [r pmc_meter])
//           remote <kind> <slot> <value> (from the Mira remote's controls, see "Mira remote")
// outlet 0: "set <status text>" for the device panel
//
// layout: one column per track; a track with several devices stacks them top to bottom in
//         processing order (chain order, racks depth-first) between its meter and MIX.
//         The return tracks and the master track always have a column (after the other
//         tracks, as in Live's mixer), even without a strip on them.
//         Live's group tracks: a bar in the group's colour with its name runs above the
//         headers of the group's columns (one row of bars per nesting level). While a group
//         is folded in Live, its tracks' columns are hidden, and the group track has a
//         column of its own (if any of its tracks has a strip) to show the folded group.
//         A row whose item names "show" (EQ Eight's band switches) is hidden while that
//         parameter is off, and its device block shrinks to fit.
//
// mouse: drag a knob or the fader up/down, the pan slider sideways (shift = fine)
//        when the window is too short for every device, the device blocks scroll between the
//        meters and MIX (which stay put): drag the scroll bar right of the columns, or use
//        the mouse wheel
//        double-click a knob, the pan slider or the fader = default
//        click a button = toggle
//        while a device is off (its "Device On"), its controls are dimmed and ignore the mouse
//        and the remote, except an ON button for "Device On" itself
//        click a track header = select the track
//        click a group bar = fold the group in Live, or unfold it (Live can't notify a fold,
//        so the console reads the groups' fold_state every 250 ms to follow folds made in Live)
//        click a device title bar = fold the device to its title bar, or unfold it (and select
//        the track); a double-click on it leaves the fold state as it was
//        click the wrench at the right of a device title bar (or double-click the track header,
//        on a one-device track) = open the plug-in editor (native Live devices: show the
//        device in Device View)

inlets = 1;
outlets = 1;
autowatch = 0;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var PROFILES = [{"id": "fg116", "label": "FG-116", "match": ["Model", "Sidechain HP"], "meter": "gr", "colors": {"bg": "#bdbbb8", "section": "#b1afac", "border": "#8b8986", "text": "#1c1c1d", "dim": "#3e3e40", "tick": "#1c1c1d"}, "variants": {"param": "Model", "items": [{"label": "Vintage", "colors": {"bg": "#bdbbb8", "section": "#b1afac", "border": "#8b8986", "text": "#1c1c1d", "dim": "#3e3e40", "tick": "#1c1c1d"}, "caps": {"Model": "white", "Input": "white", "Output": "white", "Ratio": "white", "Attack": "white", "Release": "white", "Mix": "white", "In Gain": "white", "Out Gain": "white"}}, {"label": "Modern", "colors": {"bg": "#3f74a0", "section": "#386993", "border": "#28557c", "text": "#f2f5f8", "dim": "#cfdce8", "tick": "#f2f5f8"}, "caps": {"Model": "black", "Input": "black", "Output": "black", "Ratio": "black", "Attack": "black", "Release": "black", "Mix": "black", "In Gain": "black", "Out Gain": "black"}}]}, "sections": [{"name": "INPUT", "rows": [[{"button": "Device On", "label": "ON", "led": "red"}], [{"knob": "Model", "label": "MODEL", "cap": "white"}, {"knob": "Input", "label": "INPUT", "cap": "white", "ring": "input", "needle": "threshold"}]]}, {"name": "COMP", "rows": [[{"knob": "Attack", "label": "ATTACK", "cap": "white", "needle": "attack"}, {"knob": "Release", "label": "RELEASE", "cap": "white", "needle": "release"}], [{"knob": "Ratio", "label": "RATIO", "cap": "white", "needle": "ratio"}, {"knob": "Mix", "label": "MIX", "cap": "white", "ring": "mix"}], [{"button": "Compression", "label": "COMP", "led": "amber"}, {"button": "Circuit", "label": "CIRC 2", "off": "CIRC 1", "led": "white"}], [{"button": "Sidechain HP", "label": "SC HP", "led": "amber"}], [{"meter": "gr", "label": "GR"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Output", "label": "OUTPUT", "cap": "white", "ring": "output"}], [{"knob": "In Gain", "label": "IN dB", "cap": "white", "ring": "input"}, {"knob": "Out Gain", "label": "OUT dB", "cap": "white", "ring": "output"}]]}], "exp": {"Input": 0.73, "Output": 0.73}, "remote": {"k": [["Model", "MODEL", "white", null, null], ["Input", "INPUT", "white", "input", "threshold"], ["Attack", "ATTACK", "white", null, "attack"], ["Release", "RELEASE", "white", null, "release"], ["Ratio", "RATIO", "white", null, "ratio"], ["Mix", "MIX", "white", "mix", null], ["Output", "OUTPUT", "white", "output", null], null, ["In Gain", "IN dB", "white", "input", null], ["Out Gain", "OUT dB", "white", "output", null], null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], ["Compression", "COMP", null, "amber"], ["Circuit", "CIRC 2", "CIRC 1", "white"], ["Sidechain HP", "SC HP", null, "amber"], null, null, null, null]}}, {"id": "fg2a", "label": "FG-2A", "match": ["Peak Red", "HF"], "meter": "gr", "colors": {"bg": "#c0c5c2", "section": "#b5bbb7", "border": "#8e9591", "text": "#1c1e1f", "dim": "#454a47", "tick": "#2b2d2e"}, "sections": [{"name": "INPUT", "rows": [[{"knob": "In Gain", "label": "IN dB", "cap": "grey", "ring": "input"}, {"button": "Device On", "label": "ON", "led": "red"}]]}, {"name": "LEVELER", "rows": [[{"knob": "Peak Red", "label": "PEAK RED", "cap": "black", "needle": "threshold"}, {"knob": "Gain", "label": "GAIN", "cap": "black", "ring": "output"}], [{"knob": "HF", "label": "HF", "cap": "grey"}, {"knob": "Mix", "label": "MIX", "cap": "grey", "ring": "mix"}], [{"button": "Mode", "label": "LIMIT", "led": "amber"}, {"button": "Stereo Link", "label": "LINK", "led": "amber"}], [{"meter": "gr", "label": "GR"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Out Gain", "label": "OUT dB", "cap": "grey", "ring": "output"}]]}], "exp": {}, "remote": {"k": [["In Gain", "IN dB", "grey", "input", null], null, ["Peak Red", "PEAK RED", "black", null, "threshold"], ["Gain", "GAIN", "black", "output", null], ["HF", "HF", "grey", null, null], ["Mix", "MIX", "grey", "mix", null], ["Out Gain", "OUT dB", "grey", "output", null], null, null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], ["Mode", "LIMIT", null, "amber"], ["Stereo Link", "LINK", null, "amber"], null, null, null, null, null]}}, {"id": "fg401", "label": "FG-401", "match": ["Transformer", "Circuit"], "meter": "gr", "colors": {"bg": "#d01e1e", "section": "#bc1a1a", "border": "#8e1212", "text": "#f6ead2", "dim": "#f2cbb6", "tick": "#f6ead2"}, "sections": [{"name": "INPUT", "rows": [[{"button": "Device On", "label": "ON", "led": "red"}], [{"knob": "Thresh", "label": "THRESH", "cap": "black", "needle": "threshold"}, {"knob": "In Gain", "label": "IN dB", "cap": "black", "ring": "input"}]]}, {"name": "COMP", "rows": [[{"knob": "Attack", "label": "ATTACK", "cap": "black", "needle": "attack"}, {"knob": "Release", "label": "RELEASE", "cap": "black", "needle": "release"}], [{"knob": "Ratio", "label": "RATIO", "cap": "black", "needle": "ratio"}, {"knob": "Mix", "label": "MIX", "cap": "black", "ring": "mix"}], [{"button": "Transformer", "label": "XFMR", "led": "amber"}, {"button": "Circuit", "label": "CIRC 2", "off": "CIRC 1", "led": "white"}], [{"meter": "gr", "label": "GR"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Makeup", "label": "MAKEUP", "cap": "black", "ring": "output"}, {"knob": "Out Gain", "label": "OUT dB", "cap": "black", "ring": "output"}]]}], "exp": {}, "remote": {"k": [["Thresh", "THRESH", "black", null, "threshold"], ["In Gain", "IN dB", "black", "input", null], ["Attack", "ATTACK", "black", null, "attack"], ["Release", "RELEASE", "black", null, "release"], ["Ratio", "RATIO", "black", null, "ratio"], ["Mix", "MIX", "black", "mix", null], ["Makeup", "MAKEUP", "black", "output", null], ["Out Gain", "OUT dB", "black", "output", null], null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], ["Transformer", "XFMR", null, "amber"], ["Circuit", "CIRC 2", "CIRC 1", "white"], null, null, null, null, null]}}, {"id": "fgdyn", "label": "FG-DYN", "match": ["Comp Knee", "Expander"], "meter": "gr", "colors": {"bg": "#262624", "section": "#2e2e2c", "border": "#55554f", "text": "#ecebe6", "dim": "#bdbcb6", "tick": "#dcdbd6"}, "sections": [{"name": "COMP", "rows": [[{"button": "Device On", "label": "ON", "led": "red"}], [{"knob": "C Thresh", "label": "THRESH", "cap": "white", "needle": "threshold"}, {"knob": "Ratio", "label": "RATIO", "cap": "white", "needle": "ratio"}], [{"knob": "C Rel", "label": "RELEASE", "cap": "white", "needle": "release"}, {"button": "Comp Linear Release", "label": "LIN", "led": "red"}], [{"button": "Comp Knee", "label": "HARD", "led": "red"}, {"button": "Comp Fast Attack", "label": "F.ATK", "led": "red"}], [{"meter": "gr", "label": "GR"}]]}, {"name": "GATE", "rows": [[{"knob": "G Thresh", "label": "THRESH", "cap": "green", "needle": "threshold"}, {"knob": "Range", "label": "RANGE", "cap": "green", "needle": "ratio"}], [{"knob": "G Rel", "label": "RELEASE", "cap": "green", "needle": "release"}, {"button": "Expander", "label": "EXP", "off": "GATE", "led": "red"}], [{"button": "Gate Fast Attack", "label": "F.ATK", "led": "red"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Mix", "label": "MIX", "cap": "brown", "ring": "mix"}, {"knob": "Out Gain", "label": "OUT", "cap": "brown", "ring": "output"}], [{"button": "Stereo Link", "label": "LINK", "led": "red"}]]}], "exp": {"Ratio": 4.0, "C Rel": 3.31, "G Thresh": 0.67, "G Rel": 3.31}, "remote": {"k": [["C Thresh", "THRESH", "white", null, "threshold"], ["Ratio", "RATIO", "white", null, "ratio"], ["C Rel", "RELEASE", "white", null, "release"], null, ["G Thresh", "THRESH", "green", null, "threshold"], ["Range", "RANGE", "green", null, "ratio"], ["G Rel", "RELEASE", "green", null, "release"], null, ["Mix", "MIX", "brown", "mix", null], ["Out Gain", "OUT", "brown", "output", null], null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], ["Comp Linear Release", "LIN", null, "red"], ["Comp Knee", "HARD", null, "red"], ["Comp Fast Attack", "F.ATK", null, "red"], ["Expander", "EXP", "GATE", "red"], ["Gate Fast Attack", "F.ATK", null, "red"], ["Stereo Link", "LINK", null, "red"], null]}}, {"id": "fgstress", "label": "FG-Stress", "match": ["Detector HP", "Detector Peak", "Audio HP", "Dist"], "meter": "gr", "sections": [{"name": "INPUT", "rows": [[{"button": "Device On", "label": "ON", "led": "red"}], [{"knob": "Input", "label": "INPUT", "cap": "black", "ring": "input", "needle": "threshold"}, {"knob": "In Gain", "label": "IN dB", "cap": "grey", "ring": "input"}]]}, {"name": "COMP", "rows": [[{"knob": "Attack", "label": "ATTACK", "cap": "black", "needle": "attack"}, {"knob": "Release", "label": "RELEASE", "cap": "black", "needle": "release"}], [{"knob": "Ratio", "label": "RATIO", "cap": "grey", "needle": "ratio"}, {"knob": "Mix", "label": "MIX", "cap": "grey", "ring": "mix"}], [{"button": "Detector HP", "label": "DET HP", "led": "green"}, {"button": "Detector Peak", "label": "PEAK", "led": "amber"}], [{"button": "Stereo Link", "label": "LINK", "led": "amber"}], [{"meter": "gr", "label": "GR"}]]}, {"name": "AUDIO", "rows": [[{"knob": "Dist", "label": "DIST", "cap": "grey"}, {"button": "Audio HP", "label": "AUDIO HP", "led": "green"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Output", "label": "OUTPUT", "cap": "black", "ring": "output"}, {"knob": "Out Gain", "label": "OUT dB", "cap": "grey", "ring": "output"}]]}], "exp": {}, "remote": {"k": [["Input", "INPUT", "black", "input", "threshold"], ["In Gain", "IN dB", "grey", "input", null], ["Attack", "ATTACK", "black", null, "attack"], ["Release", "RELEASE", "black", null, "release"], ["Ratio", "RATIO", "grey", null, "ratio"], ["Mix", "MIX", "grey", "mix", null], ["Dist", "DIST", "grey", null, null], null, ["Output", "OUTPUT", "black", "output", null], ["Out Gain", "OUT dB", "grey", "output", null], null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], ["Detector HP", "DET HP", null, "green"], ["Detector Peak", "PEAK", null, "amber"], ["Stereo Link", "LINK", null, "amber"], ["Audio HP", "AUDIO HP", null, "green"], null, null, null]}}, {"id": "live_channeleq", "label": "Channel EQ", "native": ["ChannelEq"], "sections": [{"name": "EQ", "enable": "Device On", "rows": [[{"knob": "High Gain", "label": "HIGH", "cap": "red"}], [{"knob": "Mid Gain", "label": "MID", "cap": "green"}, {"knob": "Mid Freq", "label": "Hz", "cap": "green"}], [{"knob": "Low Gain", "label": "LOW", "cap": "black"}], [{"button": "Device On", "label": "ON", "led": "green"}, {"button": "Highpass On", "label": "HPF", "led": "amber"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Gain", "label": "OUTPUT", "cap": "grey", "ring": "output"}]]}], "match": [], "exp": {}, "remote": {"k": [["High Gain", "HIGH", "red", null, null], null, ["Mid Gain", "MID", "green", null, null], ["Mid Freq", "Hz", "green", null, null], ["Low Gain", "LOW", "black", null, null], null, ["Gain", "OUTPUT", "grey", "output", null], null, null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "green"], ["Highpass On", "HPF", null, "amber"], null, null, null, null, null, null]}}, {"id": "live_compressor", "label": "Compressor", "native": ["Compressor2"], "sections": [{"name": "COMP", "enable": "Device On", "rows": [[{"knob": "Threshold", "label": "THRESH", "cap": "grey", "needle": "threshold"}, {"knob": "Ratio", "label": "RATIO", "cap": "grey", "needle": "ratio"}], [{"knob": "Attack", "label": "ATTACK", "cap": "grey", "needle": "attack"}, {"knob": "Release", "label": "RELEASE", "cap": "grey", "needle": "release"}], [{"knob": "Knee", "label": "KNEE", "cap": "grey", "needle": "ratio"}, {"knob": "Dry/Wet", "label": "MIX", "cap": "grey", "ring": "mix"}], [{"button": "Device On", "label": "ON", "led": "red"}, {"button": "Auto Release On/Off", "label": "AUTO", "led": "amber"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Output Gain", "label": "OUTPUT", "cap": "grey", "ring": "output"}, {"button": "Makeup", "label": "MAKEUP", "led": "green"}]]}], "match": [], "exp": {}, "remote": {"k": [["Threshold", "THRESH", "grey", null, "threshold"], ["Ratio", "RATIO", "grey", null, "ratio"], ["Attack", "ATTACK", "grey", null, "attack"], ["Release", "RELEASE", "grey", null, "release"], ["Knee", "KNEE", "grey", null, "ratio"], ["Dry/Wet", "MIX", "grey", "mix", null], ["Output Gain", "OUTPUT", "grey", "output", null], null, null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], ["Auto Release On/Off", "AUTO", null, "amber"], ["Makeup", "MAKEUP", null, "green"], null, null, null, null, null]}}, {"id": "live_delay", "label": "Delay", "native": ["Delay"], "sections": [{"name": "DELAY", "enable": "Device On", "rows": [[{"knob": "L 16th", "label": "TIME", "cap": "grey"}, {"knob": "Feedback", "label": "FDBK", "cap": "grey"}], [{"knob": "Dry/Wet", "label": "MIX", "cap": "grey", "ring": "mix"}], [{"button": "Device On", "label": "ON", "led": "red"}]]}], "match": [], "exp": {}, "remote": {"k": [["L 16th", "TIME", "grey", null, null], ["Feedback", "FDBK", "grey", null, null], ["Dry/Wet", "MIX", "grey", "mix", null], null, null, null, null, null, null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], null, null, null, null, null, null, null]}}, {"id": "live_echo", "label": "Echo", "native": ["Echo"], "sections": [{"name": "ECHO", "enable": "Device On", "rows": [[{"knob": "L 16th", "label": "TIME", "cap": "grey"}, {"knob": "Feedback", "label": "FDBK", "cap": "grey"}], [{"knob": "Reverb Level", "label": "REVERB", "cap": "grey"}, {"knob": "Dry Wet", "label": "MIX", "cap": "grey", "ring": "mix"}], [{"button": "Device On", "label": "ON", "led": "red"}]]}], "match": [], "exp": {}, "remote": {"k": [["L 16th", "TIME", "grey", null, null], ["Feedback", "FDBK", "grey", null, null], ["Reverb Level", "REVERB", "grey", null, null], ["Dry Wet", "MIX", "grey", "mix", null], null, null, null, null, null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], null, null, null, null, null, null, null]}}, {"id": "live_eq8", "label": "EQ Eight", "native": ["Eq8"], "sections": [{"name": "EQ", "enable": "Device On", "rows": [[{"knob": "8 Gain A", "label": "8", "cap": "red", "show": "8 Filter On A"}, {"knob": "8 Frequency A", "label": "Hz", "cap": "red"}], [{"knob": "7 Gain A", "label": "7", "cap": "orange", "show": "7 Filter On A"}, {"knob": "7 Frequency A", "label": "Hz", "cap": "orange"}], [{"knob": "6 Gain A", "label": "6", "cap": "green", "show": "6 Filter On A"}, {"knob": "6 Frequency A", "label": "Hz", "cap": "green"}], [{"knob": "5 Gain A", "label": "5", "cap": "lightblue", "show": "5 Filter On A"}, {"knob": "5 Frequency A", "label": "Hz", "cap": "lightblue"}], [{"knob": "4 Gain A", "label": "4", "cap": "blue", "show": "4 Filter On A"}, {"knob": "4 Frequency A", "label": "Hz", "cap": "blue"}], [{"knob": "3 Gain A", "label": "3", "cap": "grey", "show": "3 Filter On A"}, {"knob": "3 Frequency A", "label": "Hz", "cap": "grey"}], [{"knob": "2 Gain A", "label": "2", "cap": "brown", "show": "2 Filter On A"}, {"knob": "2 Frequency A", "label": "Hz", "cap": "brown"}], [{"knob": "1 Gain A", "label": "1", "cap": "black", "show": "1 Filter On A"}, {"knob": "1 Frequency A", "label": "Hz", "cap": "black"}], [{"button": "Device On", "label": "ON", "led": "green"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Output Gain", "label": "OUTPUT", "cap": "grey", "ring": "output"}, {"knob": "Scale", "label": "SCALE", "cap": "grey"}]]}], "match": [], "exp": {}, "remote": {"k": [["8 Gain A", "8", "red", null, null], ["8 Frequency A", "Hz", "red", null, null], ["7 Gain A", "7", "orange", null, null], ["7 Frequency A", "Hz", "orange", null, null], ["6 Gain A", "6", "green", null, null], ["6 Frequency A", "Hz", "green", null, null], ["5 Gain A", "5", "lightblue", null, null], ["5 Frequency A", "Hz", "lightblue", null, null], ["4 Gain A", "4", "blue", null, null], ["4 Frequency A", "Hz", "blue", null, null], ["3 Gain A", "3", "grey", null, null], ["3 Frequency A", "Hz", "grey", null, null], ["2 Gain A", "2", "brown", null, null], ["2 Frequency A", "Hz", "brown", null, null], ["1 Gain A", "1", "black", null, null], ["1 Frequency A", "Hz", "black", null, null], ["Output Gain", "OUTPUT", "grey", "output", null], ["Scale", "SCALE", "grey", null, null]], "b": [["Device On", "ON", null, "green"], null, null, null, null, null, null, null]}}, {"id": "live_glue", "label": "Glue Comp", "native": ["GlueCompressor"], "sections": [{"name": "COMP", "enable": "Device On", "rows": [[{"knob": "Threshold", "label": "THRESH", "cap": "grey", "needle": "threshold"}, {"knob": "Ratio", "label": "RATIO", "cap": "grey", "needle": "ratio"}], [{"knob": "Attack", "label": "ATTACK", "cap": "grey", "needle": "attack"}, {"knob": "Release", "label": "RELEASE", "cap": "grey", "needle": "release"}], [{"knob": "Range", "label": "RANGE", "cap": "grey", "needle": "ratio"}, {"knob": "Dry/Wet", "label": "MIX", "cap": "grey", "ring": "mix"}], [{"button": "Device On", "label": "ON", "led": "red"}, {"button": "Peak Clip In", "label": "CLIP", "led": "amber"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Makeup", "label": "MAKEUP", "cap": "grey", "ring": "output"}]]}], "match": [], "exp": {}, "remote": {"k": [["Threshold", "THRESH", "grey", null, "threshold"], ["Ratio", "RATIO", "grey", null, "ratio"], ["Attack", "ATTACK", "grey", null, "attack"], ["Release", "RELEASE", "grey", null, "release"], ["Range", "RANGE", "grey", null, "ratio"], ["Dry/Wet", "MIX", "grey", "mix", null], ["Makeup", "MAKEUP", "grey", "output", null], null, null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], ["Peak Clip In", "CLIP", null, "amber"], null, null, null, null, null, null]}}, {"id": "live_reverb", "label": "Reverb", "native": ["Reverb"], "sections": [{"name": "REVERB", "enable": "Device On", "rows": [[{"knob": "Room Size", "label": "SIZE", "cap": "grey"}, {"knob": "Decay Time", "label": "DECAY", "cap": "grey"}], [{"knob": "Dry/Wet", "label": "MIX", "cap": "grey", "ring": "mix"}, {"knob": "Stereo Image", "label": "WIDTH", "cap": "grey"}], [{"button": "Device On", "label": "ON", "led": "red"}, {"button": "Freeze On", "label": "FREEZE", "led": "amber"}]]}], "match": [], "exp": {}, "remote": {"k": [["Room Size", "SIZE", "grey", null, null], ["Decay Time", "DECAY", "grey", null, null], ["Dry/Wet", "MIX", "grey", "mix", null], ["Stereo Image", "WIDTH", "grey", null, null], null, null, null, null, null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], ["Freeze On", "FREEZE", null, "amber"], null, null, null, null, null, null]}}, {"id": "live_saturator", "label": "Saturator", "native": ["Saturator"], "sections": [{"name": "SATURATOR", "enable": "Device On", "rows": [[{"knob": "Drive", "label": "DRIVE", "cap": "orange"}, {"knob": "Type", "label": "TYPE", "cap": "grey"}], [{"knob": "Output", "label": "OUTPUT", "cap": "grey", "ring": "output"}, {"knob": "Dry/Wet", "label": "MIX", "cap": "grey", "ring": "mix"}], [{"button": "Device On", "label": "ON", "led": "amber"}]]}], "match": [], "exp": {}, "remote": {"k": [["Drive", "DRIVE", "orange", null, null], ["Type", "TYPE", "grey", null, null], ["Output", "OUTPUT", "grey", "output", null], ["Dry/Wet", "MIX", "grey", "mix", null], null, null, null, null, null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "amber"], null, null, null, null, null, null, null]}}, {"id": "live_utility", "label": "Utility", "native": ["StereoGain"], "sections": [{"name": "UTILITY", "enable": "Device On", "rows": [[{"knob": "Gain", "label": "GAIN", "cap": "grey"}, {"knob": "Stereo Width", "label": "WIDTH", "cap": "grey"}], [{"knob": "Balance", "label": "PAN", "cap": "grey"}], [{"button": "Device On", "label": "ON", "led": "green"}, {"button": "Mono", "label": "MONO", "led": "amber"}], [{"button": "Left Inv", "label": "Ø L", "led": "amber"}, {"button": "Right Inv", "label": "Ø R", "led": "amber"}]]}], "match": [], "exp": {}, "remote": {"k": [["Gain", "GAIN", "grey", null, null], ["Stereo Width", "WIDTH", "grey", null, null], ["Balance", "PAN", "grey", null, null], null, null, null, null, null, null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "green"], ["Mono", "MONO", null, "amber"], ["Left Inv", "Ø L", null, "amber"], ["Right Inv", "Ø R", null, "amber"], null, null, null, null]}}, {"id": "ssl4kb", "label": "SSL 4K B", "match": ["Ratio Step", "Input", "Mic"], "meter": "gr", "colors": {"bg": "#1b1c1f", "section": "#24262a", "border": "#3a3d42", "text": "#e8e6df", "dim": "#a9a8a2", "tick": "#e0e0db"}, "sections": [{"name": "INPUT", "rows": [[{"button": "Device On", "label": "ON", "led": "red"}, {"button": "Analogue VCA", "label": "ANALOG", "led": "red"}], [{"knob": "Input", "label": "INPUT", "cap": "grey", "ring": "input"}, {"knob": "Mic", "label": "MIC", "cap": "red", "ring": "input"}], [{"knob": "HPF", "label": "HPF", "cap": "grey"}, {"knob": "LPF", "label": "LPF", "cap": "grey"}], [{"button": "Polarity", "label": "Ø", "led": "amber"}, {"button": "Filters In", "label": "FLT IN", "led": "green"}]]}, {"name": "EQ", "enable": "EQ In", "rows": [[{"knob": "HF", "label": "HF", "cap": "navy"}, {"knob": "HF Hz", "label": "kHz", "cap": "grey"}], [{"knob": "HMF", "label": "HMF", "cap": "navy"}, {"knob": "HMF Hz", "label": "kHz", "cap": "grey"}], [{"knob": "LMF", "label": "LMF", "cap": "navy"}, {"knob": "LMF Hz", "label": "kHz", "cap": "grey"}], [{"knob": "LF", "label": "LF", "cap": "navy"}, {"knob": "LF Hz", "label": "Hz", "cap": "grey"}], [{"button": "EQ In", "label": "EQ IN", "led": "green"}]]}, {"name": "COMP", "enable": "Dynamics In", "rows": [[{"knob": "Ratio Step", "label": "RATIO", "cap": "grey", "needle": "ratio"}, {"knob": "C Thresh", "label": "THRESH", "cap": "grey", "needle": "threshold"}], [{"knob": "C Rel Step", "label": "RELEASE", "cap": "grey", "needle": "release"}, {"knob": "Mix", "label": "MIX", "cap": "grey", "ring": "mix"}], [{"button": "Dynamics In", "label": "DYN IN", "led": "red"}, {"button": "Auto Makeup", "label": "AUTO", "led": "amber"}], [{"meter": "gr", "label": "GR"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Output", "label": "OUTPUT", "cap": "grey", "ring": "output"}]]}], "exp": {"Mic": 0.74, "HPF": 1.56, "LPF": 3.34, "HF": 0.99, "HF Hz": 1.43, "HMF": 0.99, "HMF Hz": 1.57, "LMF": 0.99, "LMF Hz": 1.22, "LF": 0.99, "LF Hz": 1.34}, "remote": {"k": [["Input", "INPUT", "grey", "input", null], ["Mic", "MIC", "red", "input", null], ["HPF", "HPF", "grey", null, null], ["LPF", "LPF", "grey", null, null], ["HF", "HF", "navy", null, null], ["HF Hz", "kHz", "grey", null, null], ["HMF", "HMF", "navy", null, null], ["HMF Hz", "kHz", "grey", null, null], ["LMF", "LMF", "navy", null, null], ["LMF Hz", "kHz", "grey", null, null], ["LF", "LF", "navy", null, null], ["LF Hz", "Hz", "grey", null, null], ["Ratio Step", "RATIO", "grey", null, "ratio"], ["C Thresh", "THRESH", "grey", null, "threshold"], ["C Rel Step", "RELEASE", "grey", null, "release"], ["Mix", "MIX", "grey", "mix", null], ["Output", "OUTPUT", "grey", "output", null], null], "b": [["Device On", "ON", null, "red"], ["Analogue VCA", "ANALOG", null, "red"], ["Polarity", "Ø", null, "amber"], ["Filters In", "FLT IN", null, "green"], ["EQ In", "EQ IN", null, "green"], ["Dynamics In", "DYN IN", null, "red"], ["Auto Makeup", "AUTO", null, "amber"], null]}}, {"id": "ssl4kge", "label": "SSL 4K", "match": ["Input", "Mic", "C Thresh", "Dynamics In", "Analogue VCA", "EQ Type", "Model"], "meter": "gr", "colors": {"bg": "#575757", "section": "#626262", "border": "#7a7a7a", "text": "#f0eee8", "dim": "#d0cec8", "tick": "#e0e0db"}, "variants": {"param": "Model", "items": [{"label": "SSL 4K G", "colors": {"bg": "#575757", "section": "#626262", "border": "#7a7a7a", "text": "#f0eee8", "dim": "#d0cec8", "tick": "#e0e0db"}, "caps": {"LF": "black", "LF Hz": "black"}}, {"label": "SSL 4K E", "colors": {"bg": "#2b2e33", "section": "#353940", "border": "#4a4f57", "text": "#e8e6df", "dim": "#a9a8a2", "tick": "#e0e0db"}, "caps": {"LF": "brown", "LF Hz": "brown"}}]}, "sections": [{"name": "INPUT", "rows": [[{"button": "Device On", "label": "ON", "led": "red"}, {"button": "Analogue VCA", "label": "ANALOG", "led": "red"}], [{"knob": "Input", "label": "INPUT", "cap": "grey", "ring": "input"}, {"knob": "Mic", "label": "MIC", "cap": "orange", "ring": "input"}], [{"knob": "HPF", "label": "HPF", "cap": "white"}, {"knob": "LPF", "label": "LPF", "cap": "white"}], [{"button": "Polarity", "label": "Ø", "led": "amber"}, {"button": "Filters In", "label": "FLT IN", "led": "green"}]]}, {"name": "EQ", "enable": "EQ In", "rows": [[{"knob": "HF", "label": "HF", "cap": "red"}, {"knob": "HF Hz", "label": "kHz", "cap": "red"}], [{"knob": "HMF", "label": "HMF", "cap": "green"}, {"knob": "HMF Hz", "label": "kHz", "cap": "green"}], [{"knob": "LMF", "label": "LMF", "cap": "blue"}, {"knob": "LMF Hz", "label": "kHz", "cap": "blue"}], [{"knob": "LF", "label": "LF", "cap": "black"}, {"knob": "LF Hz", "label": "Hz", "cap": "black"}], [{"button": "EQ In", "label": "EQ IN", "led": "green"}, {"button": "EQ Type", "label": "G-TYPE", "off": "E-TYPE", "led": "white"}]]}, {"name": "COMP", "enable": "Dynamics In", "rows": [[{"knob": "Ratio", "label": "RATIO", "cap": "grey", "needle": "ratio"}, {"knob": "C Thresh", "label": "THRESH", "cap": "grey", "needle": "threshold"}], [{"knob": "C Rel", "label": "RELEASE", "cap": "grey", "needle": "release"}, {"knob": "Mix", "label": "MIX", "cap": "grey", "ring": "mix"}], [{"button": "Dynamics In", "label": "DYN IN", "led": "red"}, {"button": "Comp Fast", "label": "F.ATK", "led": "amber"}], [{"meter": "gr", "label": "GR"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Output", "label": "OUTPUT", "cap": "grey", "ring": "output"}, {"knob": "Model", "label": "MODEL", "cap": "grey"}]]}], "exp": {"HPF": 1.58, "LPF": 3.34, "HF Hz": 1.3, "HMF Hz": 1.56, "LMF Hz": 1.42, "LF Hz": 1.42, "Ratio": 2.82, "C Rel": 3.08}, "remote": {"k": [["Input", "INPUT", "grey", "input", null], ["Mic", "MIC", "orange", "input", null], ["HPF", "HPF", "white", null, null], ["LPF", "LPF", "white", null, null], ["HF", "HF", "red", null, null], ["HF Hz", "kHz", "red", null, null], ["HMF", "HMF", "green", null, null], ["HMF Hz", "kHz", "green", null, null], ["LMF", "LMF", "blue", null, null], ["LMF Hz", "kHz", "blue", null, null], ["LF", "LF", "black", null, null], ["LF Hz", "Hz", "black", null, null], ["Ratio", "RATIO", "grey", null, "ratio"], ["C Thresh", "THRESH", "grey", null, "threshold"], ["C Rel", "RELEASE", "grey", null, "release"], ["Mix", "MIX", "grey", "mix", null], ["Output", "OUTPUT", "grey", "output", null], ["Model", "MODEL", "grey", null, null]], "b": [["Device On", "ON", null, "red"], ["Analogue VCA", "ANALOG", null, "red"], ["Polarity", "Ø", null, "amber"], ["Filters In", "FLT IN", null, "green"], ["EQ In", "EQ IN", null, "green"], ["EQ Type", "G-TYPE", "E-TYPE", "white"], ["Dynamics In", "DYN IN", null, "red"], ["Comp Fast", "F.ATK", null, "amber"]]}}, {"id": "sslbc2", "label": "BUS COMP", "match": ["SC HPF", "Makeup"], "meter": "gr", "colors": {"bg": "#1a1a1a", "section": "#3f3d3d", "border": "#544f4e", "text": "#e8e6df", "dim": "#c4c2bd", "tick": "#d8d6d0"}, "sections": [{"name": "COMP", "rows": [[{"button": "Device On", "label": "ON", "led": "red"}], [{"knob": "Thresh", "label": "THRESH", "cap": "navy", "needle": "threshold"}, {"knob": "Makeup", "label": "MAKEUP", "cap": "navy", "ring": "output"}], [{"knob": "Attack", "label": "ATTACK", "cap": "navy", "needle": "attack"}, {"knob": "Release", "label": "RELEASE", "cap": "navy", "needle": "release"}], [{"knob": "Ratio", "label": "RATIO", "cap": "navy", "needle": "ratio"}, {"knob": "SC HPF", "label": "S/C HPF", "cap": "navy"}], [{"knob": "Mix", "label": "MIX", "cap": "navy", "ring": "mix"}], [{"meter": "gr", "label": "COMPRESSION", "style": "needle"}]]}], "exp": {"SC HPF": 0.99}, "remote": {"k": [["Thresh", "THRESH", "navy", null, "threshold"], ["Makeup", "MAKEUP", "navy", "output", null], ["Attack", "ATTACK", "navy", null, "attack"], ["Release", "RELEASE", "navy", null, "release"], ["Ratio", "RATIO", "navy", null, "ratio"], ["SC HPF", "S/C HPF", "navy", null, null], ["Mix", "MIX", "navy", "mix", null], null, null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], null, null, null, null, null, null, null]}}, {"id": "sslcs2", "label": "SSL CS 2", "match": ["Comp Peak", "G Hold"], "meter": "gr", "colors": {"bg": "#4f4e52", "section": "#5a595d", "border": "#737277", "text": "#f0eee8", "dim": "#d0cec8", "tick": "#e0e0db"}, "sections": [{"name": "INPUT", "rows": [[{"button": "Device On", "label": "ON", "led": "red"}], [{"knob": "Input", "label": "INPUT", "cap": "black", "ring": "input"}], [{"knob": "HPF", "label": "HPF", "cap": "white"}, {"knob": "LPF", "label": "LPF", "cap": "white"}], [{"button": "Polarity", "label": "Ø", "led": "amber"}, {"button": "Filters In", "label": "FLT IN", "led": "green"}]]}, {"name": "EQ", "enable": "EQ In", "rows": [[{"knob": "HF", "label": "HF", "cap": "red"}, {"knob": "HF Hz", "label": "kHz", "cap": "red"}], [{"knob": "HMF", "label": "HMF", "cap": "green"}, {"knob": "HMF Hz", "label": "kHz", "cap": "green"}], [{"knob": "LMF", "label": "LMF", "cap": "blue"}, {"knob": "LMF Hz", "label": "kHz", "cap": "blue"}], [{"knob": "LF", "label": "LF", "cap": "black"}, {"knob": "LF Hz", "label": "Hz", "cap": "black"}], [{"button": "EQ In", "label": "EQ IN", "led": "green"}, {"button": "EQ Type", "label": "E-TYPE", "off": "G-TYPE", "led": "white"}]]}, {"name": "COMP", "enable": "Dynamics In", "rows": [[{"knob": "Ratio", "label": "RATIO", "cap": "white", "needle": "ratio"}, {"knob": "C Thresh", "label": "THRESH", "cap": "white", "needle": "threshold"}], [{"knob": "C Rel", "label": "RELEASE", "cap": "white", "needle": "release"}, {"knob": "Mix", "label": "MIX", "cap": "white", "ring": "mix"}], [{"button": "Dynamics In", "label": "DYN IN", "led": "red"}, {"button": "Comp Fast", "label": "F.ATK", "led": "amber"}], [{"button": "Comp Peak", "label": "PEAK", "led": "amber"}], [{"meter": "gr", "label": "GR"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Output", "label": "OUTPUT", "cap": "black", "ring": "output"}]]}], "exp": {"HPF": 2.94, "LPF": 2.11, "HF Hz": 1.77, "HMF Hz": 1.79, "LMF Hz": 1.59, "LF Hz": 1.97, "Ratio": 3.45, "C Rel": 2.12}, "remote": {"k": [["Input", "INPUT", "black", "input", null], null, ["HPF", "HPF", "white", null, null], ["LPF", "LPF", "white", null, null], ["HF", "HF", "red", null, null], ["HF Hz", "kHz", "red", null, null], ["HMF", "HMF", "green", null, null], ["HMF Hz", "kHz", "green", null, null], ["LMF", "LMF", "blue", null, null], ["LMF Hz", "kHz", "blue", null, null], ["LF", "LF", "black", null, null], ["LF Hz", "Hz", "black", null, null], ["Ratio", "RATIO", "white", null, "ratio"], ["C Thresh", "THRESH", "white", null, "threshold"], ["C Rel", "RELEASE", "white", null, "release"], ["Mix", "MIX", "white", "mix", null], ["Output", "OUTPUT", "black", "output", null], null], "b": [["Device On", "ON", null, "red"], ["Polarity", "Ø", null, "amber"], ["Filters In", "FLT IN", null, "green"], ["EQ In", "EQ IN", null, "green"], ["EQ Type", "E-TYPE", "G-TYPE", "white"], ["Dynamics In", "DYN IN", null, "red"], ["Comp Fast", "F.ATK", null, "amber"], ["Comp Peak", "PEAK", null, "amber"]]}}, {"id": "vtc", "label": "Virtual Tube", "match": ["Model", "Saturation"], "colors": {"bg": "#152031", "section": "#1c2a40", "border": "#30425f", "text": "#f0e9d8", "dim": "#b9c0cc", "tick": "#f0e9d8"}, "variants": {"param": "Model", "items": [{"label": "New York", "colors": {"bg": "#152031", "section": "#1c2a40", "border": "#30425f", "text": "#f0e9d8", "dim": "#b9c0cc", "tick": "#f0e9d8"}, "caps": {"Model": "grey", "Saturation": "red", "HP Freq": "green", "Output": "blue", "Mix": "orange", "In Gain": "grey", "Out Gain": "grey"}}, {"label": "London", "colors": {"bg": "#b9b4a1", "section": "#aea996", "border": "#8f8a78", "text": "#1d1b16", "dim": "#3a372e", "tick": "#1d1b16"}, "caps": {"Model": "black", "Saturation": "black", "HP Freq": "black", "Output": "black", "Mix": "black", "In Gain": "black", "Out Gain": "black"}}, {"label": "Hollywood", "colors": {"bg": "#c5c2bc", "section": "#b9b6b0", "border": "#94918b", "text": "#1b1b1b", "dim": "#3a3a38", "tick": "#1b1b1b"}, "caps": {"Model": "black", "Saturation": "black", "HP Freq": "black", "Output": "black", "Mix": "black", "In Gain": "black", "Out Gain": "black"}}]}, "sections": [{"name": "TUBE", "rows": [[{"button": "Device On", "label": "ON", "led": "red"}], [{"knob": "Model", "label": "MODEL", "cap": "grey"}, {"knob": "Saturation", "label": "SAT", "cap": "red"}], [{"button": "Preamp Mode", "label": "PREAMP", "off": "CONSOLE", "led": "amber"}, {"button": "Push", "label": "PUSH", "off": "NORMAL", "led": "red"}]]}, {"name": "FILTER", "rows": [[{"knob": "HP Freq", "label": "HP FREQ", "cap": "green"}, {"knob": "Mix", "label": "MIX", "cap": "orange", "ring": "mix"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Output", "label": "OUTPUT", "cap": "blue", "ring": "output"}], [{"knob": "In Gain", "label": "IN dB", "cap": "grey", "ring": "input"}, {"knob": "Out Gain", "label": "OUT dB", "cap": "grey", "ring": "output"}]]}], "exp": {"HP Freq": 1.41}, "remote": {"k": [["Model", "MODEL", "grey", null, null], ["Saturation", "SAT", "red", null, null], ["HP Freq", "HP FREQ", "green", null, null], ["Mix", "MIX", "orange", "mix", null], ["Output", "OUTPUT", "blue", "output", null], null, ["In Gain", "IN dB", "grey", "input", null], ["Out Gain", "OUT dB", "grey", "output", null], null, null, null, null, null, null, null, null, null, null], "b": [["Device On", "ON", null, "red"], ["Preamp Mode", "PREAMP", "CONSOLE", "amber"], ["Push", "PUSH", "NORMAL", "red"], null, null, null, null, null]}}];
var R_HIDE_DX = 2000, R_SENDS = 12;

// ------------------------------------------------------------------ layout & palette
var STRIP_W = 84, COL_W = 42, PAD = 4, HEAD_H = 40, SEC_HEAD = 13;
var DEV_H = 15;                      // device title bar at the top of each device block
var FOLD_H = DEV_H + PAD;            // a folded device block: its title bar only
var DBL_MS = 400;                    // a second title click this soon is part of a double-click
var WRENCH_W = 18;                   // the edit button at the right end of a device title bar
var ROW_H = { knob: 46, button: 20, meter: 20, needle: 56 };
var KNOB_D = 28;
var MAX_WIN_W = 1800, MAX_WIN_H = 1200, MIN_W = 260, MIN_H = 160;
var GR_STEPS = [1, 2, 3, 4, 6, 8, 10, 14, 20];
var VU_H = 66;                       // track meter band under the header
var GRP_H = 14;                      // one row of group bars above the headers
var PAN_H = 28, PAN_W = 60;          // pan slider cell; the thumb travels PAN_W
var FADER_H = 120, FADER_PAD = 8;    // fader cell; the thumb travels FADER_H - 2 * FADER_PAD
var NEEDLE_MAX = 20, NEEDLE_LAG = 0.376;   // dB at full scale; share of the distance per 33 ms frame (70 ms lag)
// The frameless logo on a transparent background, poormansconsole-logo-bare.png (embedded by
// the build at 308 px wide, so it stays sharp scaled down), sits in the master column's MIX
// section, where the other columns have sends.
var logo = null;
try {
	logo = new Image("poormansconsole-logo-bare.png");
	if (!logo.size[0]) logo = null;
} catch (e) { logo = null; }
var PEAK_HOLD = 1500, PEAK_FALL = 0.012;   // ms held, then fall per 33 ms frame (meter units 0..1)

function hex(h, a) {
	return [parseInt(h.substr(1, 2), 16) / 255, parseInt(h.substr(3, 2), 16) / 255,
		parseInt(h.substr(5, 2), 16) / 255, a === undefined ? 1 : a];
}
var C = {
	bg: hex("#1e2023"), section: hex("#35393d"), border: hex("#4a4f55"),
	text: hex("#e8e6df"), dim: hex("#a9a8a2"), head: hex("#2b2e31"), headSel: hex("#474d55"),
	btnOff: hex("#1f2124"), btnBorder: hex("#5a5f66"), popup: hex("#111214", 0.92),
	well: hex("#0d0e0f"), slot: hex("#060607"), thumb: hex("#d9d7cf"),
	vuGreen: hex("#3ccf5f"), vuAmber: hex("#e8b51e"), vuRed: hex("#f0362c"),
	tick: hex("#e0e0db", 0.7)
};
var CAP = {
	red: hex("#c42a2a"), green: hex("#2e8a45"), blue: hex("#2c5fb0"), black: hex("#1d1d1f"),
	brown: hex("#6b4a32"), grey: hex("#9a9c9e"), white: hex("#e6e4dc"), gate: hex("#3f7d4f"),
	orange: hex("#c8762a"), navy: hex("#00558a"), lightblue: hex("#5fa8dc")
};
// docs/knob-style-guide.md: a ring round the cap marks an input, output or mix knob; on
// dynamics controls the needle's colour says what the knob does
var RING = { input: hex("#7f430e"), output: hex("#163870"), mix: hex("#185727") };
var RIM = [0.12, 0.12, 0.13, 1];
// Needles: [on a dark cap, on a light cap], so they always stand out from the cap
var NEEDLE = {
	threshold: [hex("#ff8a7a"), hex("#8a1408")], ratio: [hex("#7fd0ff"), hex("#0a4a75")],
	attack: [hex("#8ee05c"), hex("#1f5a0a")], release: [hex("#ffeb5a"), hex("#5a4a00")]
};
var NEEDLE_DEFAULT = [hex("#f7f7f2"), hex("#121214")];
function isLight(c) { return 0.3 * c[0] + 0.59 * c[1] + 0.11 * c[2] > 0.55; }
function needleColor(needle, cap) { return (NEEDLE[needle] || NEEDLE_DEFAULT)[isLight(cap) ? 1 : 0]; }
var LED = { red: hex("#e0362c"), green: hex("#35c25a"), amber: hex("#e8a81e"), white: hex("#f0eee6") };

// Every Live device, native or Max for Live, has this parameter (its on/off switch). It's
// observed for every profile, whether the profile shows it as a button or not.
var POWER = "Device On";

// Prepare each profile once: move its GR meter rows to the top of the device, and collect the
// parameter names it observes. A row whose item names "show" (EQ Eight's band switches) is
// hidden while that parameter is off, so such a profile's strips each get their own layout
// (see stripLayout); every other strip shares the profile's.
function prepareProfile(pr) {
	pr.names = {};
	pr.names[POWER] = 1;
	pr.showNames = null;
	var top = [], s, r, c;
	for (s = 0; s < pr.sections.length; s++) {
		var sec = pr.sections[s];
		if (sec.enable) pr.names[sec.enable] = 1;
		for (r = 0; r < sec.rows.length; r++) {
			for (c = 0; c < sec.rows[r].length; c++) {
				var it = sec.rows[r][c], n = it.knob || it.button;
				if (n) pr.names[n] = 1;
				if (it.show) {
					pr.names[it.show] = 1;
					(pr.showNames = pr.showNames || {})[it.show] = 1;
				}
			}
		}
	}
	// GR meter rows go to the top of the device, in a headerless panel under the title bar.
	// Each keeps its own section as cell.sec, so a section switch (SSL4KGE's DYN IN) still dims it.
	for (s = 0; s < pr.sections.length; s++) {
		var rows = pr.sections[s].rows;
		for (r = rows.length - 1; r >= 0; r--)
			if (rows[r][0].meter) top.unshift({ row: rows.splice(r, 1)[0], sec: pr.sections[s] });
	}
	pr.topRows = top;
	pr.lay = layoutOf(pr, null);
}

// The cell layout of a device block, relative to its top (a column stacks one block per device
// on the track, in processing order): {cells, top, secs (each section's y and h), height,
// needle}. shown(row) says whether a row is drawn; null = every row.
function layoutOf(pr, shown) {
	var lay = { cells: [], top: null, secs: [], height: 0, needle: null };
	var y = DEV_H + 2, s, r, top = pr.topRows;
	if (top.length) {
		lay.top = { y: y, h: 0 };
		y += 2;
		for (r = 0; r < top.length; r++) y = layoutRow(lay, top[r].row, top[r].sec, y);
		y += 3;
		lay.top.h = y - lay.top.y;
		y += PAD;
	}
	for (s = 0; s < pr.sections.length; s++) {
		var sec = pr.sections[s], sy = y;
		y += SEC_HEAD;
		for (r = 0; r < sec.rows.length; r++)
			if (!shown || shown(sec.rows[r])) y = layoutRow(lay, sec.rows[r], sec, y);
		y += 3;
		lay.secs.push({ y: sy, h: y - sy });
		y += PAD;
	}
	lay.height = y;
	return lay;
}

// one row of a section at y; returns the y below it
function layoutRow(lay, row, sec, y) {
	var h = 0, c, it, kind;
	for (c = 0; c < row.length; c++) {
		it = row[c];
		kind = it.knob ? "knob" : it.button ? "button" : "meter";
		h = Math.max(h, ROW_H[it.style == "needle" ? "needle" : kind]);
	}
	for (c = 0; c < row.length; c++) {
		it = row[c];
		kind = it.knob ? "knob" : it.button ? "button" : "meter";
		var span = kind == "meter";
		var cell = {
			kind: kind, param: it.knob || it.button || null, meter: it.meter || null,
			label: it.label || "", off: it.off || null, cap: it.cap || "grey", led: it.led || "red",
			ring: it.ring || null, needle: it.needle || null,
			style: it.style || null,
			x: span ? 0 : c * COL_W, y: y, w: span ? STRIP_W : COL_W, h: h, sec: sec
		};
		if (cell.style == "needle") lay.needle = cell;
		lay.cells.push(cell);
	}
	return y + h;
}
for (var _i = 0; _i < PROFILES.length; _i++) prepareProfile(PROFILES[_i]);

// a row is hidden while the "show" parameter of any of its items is off
function rowShown(st, row) {
	for (var c = 0; c < row.length; c++)
		if (row[c].show && !isOn(st, row[c].show)) return false;
	return true;
}

// the strip's layout for its rows shown now; st.layKey says which ones those are
function stripLayout(st) {
	var pr = st.prof;
	if (!pr.showNames) { st.layKey = ""; return pr.lay; }
	var key = "";
	for (var n in pr.showNames) key += isOn(st, n) ? "1" : "0";
	st.layKey = key;
	return layoutOf(pr, function (row) { return rowShown(st, row); });
}

// A device block's colours: the console palette, or the profile's own ("colors", hex), e.g.
// FG2A's light faceplate. bg = null: no block background (the column shows through).
function palette(cols) {
	cols = cols || {};
	function pick(k, dflt, a) { return cols[k] ? hex(cols[k], a) : dflt; }
	return {
		bg: pick("bg", null), section: pick("section", C.section), border: pick("border", C.border),
		text: pick("text", C.text), dim: pick("dim", C.dim), tick: pick("tick", C.tick, 0.7)
	};
}
var DEFAULT_PAL = palette(null);
var SEL_PAL = palette({ section: "#474d55" });   // the selected track's MIX section: C.headSel
for (_i = 0; _i < PROFILES.length; _i++) {
	PROFILES[_i].pal = palette(PROFILES[_i].colors);
	var _v = PROFILES[_i].variants;
	for (var _j = 0; _v && _j < _v.items.length; _j++) _v.items[_j].pal = palette(_v.items[_j].colors);
}

// A strip hosting several plug-ins ("variants"): the entry its selector parameter is on now,
// which gives the block its label, colours and knob caps. null for every other device.
function variantOf(st) {
	var v = st.prof.variants;
	if (!v) return null;
	var p = st.p[v.param], i = p ? Math.round(p.value) : 0;
	return v.items[Math.max(0, Math.min(v.items.length - 1, i))];
}
function capOf(variant, param, dflt) {
	return (variant && variant.caps[param]) || dflt;
}

// native Live devices: class_name -> profile
var NATIVE = {};
for (_i = 0; _i < PROFILES.length; _i++) {
	var _n = PROFILES[_i].native || [];
	for (var _k = 0; _k < _n.length; _k++) NATIVE[_n[_k]] = PROFILES[_i];
}

// MIX section: below the tallest column, so it lines up across every column. Its cells are
// relative to the section top: the send knobs, two to a row (one per return track, so the
// same in every column), then the pan slider, then SOLO and MUTE, then the fader.
//
// Scrolling: the group bars, headers and meters (above TOP_Y) stay at the top of the window
// and MIX at its bottom; when the window is shorter than the content, only the device blocks
// between them scroll (scrollY), with a scroll bar in a gutter right of the columns.
var GRP_Y = 0;                       // the group bars' rows above the headers (0: no groups)
var TOP_Y = HEAD_H + VU_H + PAD;     // first device block (below the group bars)
var devEnd = TOP_Y;                  // below the tallest column's device blocks (content y)
var mixY = TOP_Y, totalH = MIN_H;    // MIX section's top in the window; the unscrolled height
var viewH = 0;                       // the jsui's height (0: not sized yet)
var winH = 0;                        // the console window's height when last seen (0: unknown)
var scrollY = 0, scrollMax = 0;      // device area offset, and its largest value
var SCROLL_W = 10;                   // the scroll bar's gutter (only while the devices scroll)
var MIN_DEV_H = 3 * ROW_H.knob;      // the device area never shrinks below this to fit a window
var WHEEL_PX = 40;                   // pixels per mouse wheel step
var MIX_SEC = { name: "MIX", h: 0 };
var MIX_CELLS = [];
function mixLayout(nSends) {
	var y = SEC_HEAD, cells = [];
	for (var i = 0; i < nSends; i++) {
		cells.push({ kind: "send", idx: i, label: sendName(i), x: (i % 2) * COL_W,
			y: y + Math.floor(i / 2) * ROW_H.knob, w: COL_W, h: ROW_H.knob, sec: MIX_SEC });
	}
	y += Math.ceil(nSends / 2) * ROW_H.knob;
	cells.push({ kind: "pan", label: "PAN", x: 0, y: y, w: STRIP_W, h: PAN_H, sec: MIX_SEC });
	y += PAN_H;
	cells.push({ kind: "solo", label: "SOLO", led: "amber", x: 0, y: y, w: COL_W, h: 20, sec: MIX_SEC });
	cells.push({ kind: "mute", label: "MUTE", led: "red", x: COL_W, y: y, w: COL_W, h: 20, sec: MIX_SEC });
	cells.push({ kind: "fader", label: "", x: 0, y: y + 20, w: STRIP_W, h: FADER_H, sec: MIX_SEC });
	MIX_CELLS = cells;
	MIX_SEC.h = y + 20 + FADER_H + 16 + 3;
}
// a send's name, as Live letters its return tracks: A, B, ...
function sendName(i) { return String.fromCharCode(65 + i); }
mixLayout(0);

// ------------------------------------------------------------------ model
var strips = [];        // {track, dev, prof, p: {longname: param}, gr, col, y, h}
var cols = [];          // one per track: {track, strips (processing order), h}
var returns = [];       // the return tracks, in order (send i goes to returns[i])
var bars = [];          // group bars: {g (group track), level, c0, c1 (first, last column)}
var groups = [];        // every group track, for pollFolds()
var byDev = {};         // device id -> strip
var folded = {};        // device id -> 1 when folded to its title bar; kept across rescans
var lastTitle = null;   // last title-bar click {dev, edit, before (fold state), t}, for double-clicks
var observers = [];     // the observer pool entries in use since the last rescan
var selTrack = 0;
var scanned = 0, ready = 0;
var dirty = 1;
var drag = null;
// Mira remote: the strip it shows (st), its device id (kept across rescans), Live's appointed
// device (ap), and when each remote control was last moved (touch, by object name)
var rem = { st: null, dev: 0, ap: 0, touch: {}, txt: {}, frame: 0 };
var rObjs = {}, rLast = {};
// LiveAPI objects are never dropped. When the garbage collector finalises one, its destructor
// messages Live, and Live can answer by calling a LiveAPI callback in the middle of the GC,
// which crashes Live (issue #7). So cursors are cached by path and observers are pooled, and
// both are reused for the whole session.
//
// A LiveAPI object on `path` ("live_set ...", or "id <n>"). goto() does NOT accept ids, so
// every id gets its own object; if the constructor didn't take the id, set .id directly.
function lapi(cb, path) {
	var a = cb ? new LiveAPI(cb, path) : new LiveAPI(path);
	var m = /^id (\d+)$/.exec(path);
	if (m && Number(a.id) != Number(m[1])) {
		try { a.id = Number(m[1]); } catch (e) {}
	}
	return a;
}
var cursors = {};       // path -> LiveAPI without a callback, for get/set/call
function cursor(path) {
	var a = cursors[path];
	if (!a) a = cursors[path] = lapi(null, path);
	return a;
}
function strOf(v) {
	if (v && typeof v == "object" && v.length !== undefined) v = Array.prototype.join.call(v, " ");
	return String(v).replace(/^"|"$/g, "");
}
function sget(a, prop) { return strOf(a.get(prop)); }
function nget(a, prop) {
	var v = a.get(prop);
	if (v && typeof v == "object" && v.length !== undefined) v = v[0];
	return Number(v);
}
function ids(v) {
	var out = [];
	if (!v) return out;
	for (var i = 0; i + 1 < v.length; i++)
		if (v[i] == "id" && Number(v[i + 1]) > 0) out.push(Number(v[i + 1]));
	return out;
}

// observe `prop` on `path`. Observers come from a pool keyed by path and property: teardown()
// detaches them (fn = null, property ""), and the next scan takes them up again.
var obsPool = {};       // "path|prop" -> [{api, fn}]
function obs(path, prop, fn) {
	var key = path + "|" + prop, list = obsPool[key] || (obsPool[key] = []), e = null;
	for (var i = 0; i < list.length; i++) if (!list[i].fn) { e = list[i]; break; }
	if (!e) {
		e = { api: null, fn: null };
		e.api = lapi(function (args) {
			if (!e.fn || !args || args[0] != prop) return;
			e.fn(Array.prototype.slice.call(args, 1));
		}, path);
		list.push(e);
	}
	e.fn = fn;
	observers.push(e);
	e.api.property = prop;
	return e.api;
}

// structural change (tracks/devices added, removed, moved) -> debounced rescan
function watchStruct(path, prop) {
	var last = null;
	obs(path, prop, function (v) {
		var s = v.join(" ");
		if (last === null) { last = s; return; }
		if (s != last) { last = s; requestScan(); }
	});
}

function teardown() {
	for (var i = 0; i < observers.length; i++) {
		observers[i].fn = null;
		try { observers[i].api.property = ""; } catch (e) {}
	}
	observers = [];
	strips = [];
	cols = [];
	returns = [];
	bars = [];
	groups = [];
	byDev = {};
	drag = null;
	rem.st = null;
}

// ------------------------------------------------------------------ discovery
function matchProfile(names) {
	for (var i = 0; i < PROFILES.length; i++) {
		if (PROFILES[i].native) continue;
		var m = PROFILES[i].match, ok = true;
		for (var k = 0; k < m.length; k++) if (!names[m[k]]) { ok = false; break; }
		if (ok) return PROFILES[i];
	}
	return null;
}

var diag = [];          // Max devices that matched no profile (posted after each scan)
function missingNames(names) {
	var out = [];
	for (var i = 0; i < PROFILES.length; i++) {
		if (PROFILES[i].native) continue;
		var m = PROFILES[i].match, miss = [];
		for (var k = 0; k < m.length; k++) if (!names[m[k]]) miss.push(m[k]);
		out.push(PROFILES[i].id + ": " + miss.join(", "));
	}
	return out.join("; ");
}

function paramsByName(a) {
	var pids = ids(a.get("parameters")), byName = {}, list = [];
	for (var i = 0; i < pids.length; i++) {
		var n = sget(cursor("id " + pids[i]), "name");
		if (!byName[n]) byName[n] = pids[i];
		list.push(n);
	}
	return { byName: byName, list: list };
}

function scanDevice(did, track, found, depth) {
	var a = cursor("id " + did);
	var cls = sget(a, "class_name");
	var npr = NATIVE[cls];
	if (npr) {
		var np = paramsByName(a), miss = [];
		for (var nm in npr.names) if (!np.byName[nm]) miss.push(nm);
		// the profile names are written by hand: say which ones this Live version doesn't have
		if (miss.length)
			diag.push(track.name + " / " + cls + ": profile '" + npr.id + "' names not found: " +
				miss.join(", ") + " | device has: " + np.list.join(", "));
		found.push({ track: track, dev: did, prof: npr, pids: np.byName });
		return;
	}
	if (cls.indexOf("MxDevice") == 0) {
		var pp = paramsByName(a), pids = pp.list, byName = pp.byName, names = byName;
		var pr = matchProfile(names);
		if (pr) found.push({ track: track, dev: did, prof: pr, pids: byName });
		else {
			var dn = "?";
			try { dn = sget(cursor("id " + did), "name"); } catch (e) {}
			diag.push("not a strip: " + track.name + " / " + dn + " (" + pids.length +
			" params, missing: " + missingNames(names) + ")");
		}
		return;
	}
	if (depth < 4 && nget(a, "can_have_chains")) {
		var chains = ids(a.get("chains"));
		for (var c = 0; c < chains.length; c++) {
			var devs = ids(cursor("id " + chains[c]).get("devices"));
			for (var d = 0; d < devs.length; d++) scanDevice(devs[d], track, found, depth + 1);
		}
	}
}

function scan() {
	if (!ready) return;
	teardown();
	var found = [], tids = [], trs = [], byTrack = {};
	diag = [];
	try {
		var song = cursor("live_set");
		var master = ids(song.get("master_track")), rids = ids(song.get("return_tracks"));
		tids = ids(song.get("tracks")).concat(rids).concat(master);
		for (var t = 0; t < tids.length; t++) {
			var ta = cursor("id " + tids[t]);
			var track = {
				id: tids[t], name: sget(ta, "name"), color: nget(ta, "color"), watched: 0,
				master: tids[t] == master[0], ret: rids.indexOf(tids[t]) >= 0, api: null,
				mute: 0, solo: 0, viaSolo: 0, vol: null, pan: null, sends: [],
				meter: 0, mL: 0, mR: 0, pkL: 0, pkR: 0, tL: 0, tR: 0,
				group: null, isGroup: 0, fold: 0, hidden: 0, content: 0
			};
			trs.push(track);
			byTrack[track.id] = track;
			// a group track (is_foldable) and its fold state; the group a track is in
			// (group_track: tracks come after their group in Live's list, so it's known)
			try {
				if (!track.master && !track.ret) {
					track.isGroup = nget(ta, "is_foldable") ? 1 : 0;
					if (track.isGroup) track.fold = nget(ta, "fold_state") ? 1 : 0;
					var gt = ids(ta.get("group_track"));
					if (gt.length && byTrack[gt[0]]) track.group = byTrack[gt[0]];
				}
			} catch (e) { post("PoormansConsole: group of " + track.name + ": " + e + "\n"); }
			track.hidden = track.group ? (track.group.hidden || track.group.fold) : 0;
			if (track.ret) returns.push(track);
			var devs = ids(ta.get("devices"));
			for (var d = 0; d < devs.length; d++) {
				try { scanDevice(devs[d], track, found, 0); } catch (e) { post("PoormansConsole: device " + devs[d] + ": " + e + "\n"); }
			}
		}
	} catch (e) {
		post("PoormansConsole: scan failed: " + e + "\n");
	}

	// observers: structure, selection, track name/colour, every profile parameter
	watchStruct("live_set", "tracks");
	watchStruct("live_set", "return_tracks");
	for (t = 0; t < tids.length; t++) watchStruct("id " + tids[t], "devices");
	// a group's fold_state can't be observed ("property cannot be listened to"): pollFolds()
	// reads it instead
	for (t = 0; t < trs.length; t++) if (trs[t].isGroup) groups.push(trs[t]);
	obs("live_set view", "selected_track", function (v) {
		var s = ids(v);
		selTrack = s.length ? s[0] : 0;
		dirty = 1;
		remoteRetarget();
	});
	obs("live_set", "appointed_device", function (v) {
		var s = ids(v);
		rem.ap = s.length ? s[0] : 0;
		remoteRetarget();
	});

	for (var i = 0; i < found.length; i++) {
		var f = found[i];
		// a strip makes its track and every group around it worth a column
		for (var g = f.track; g && !g.content; g = g.group) g.content = 1;
		if (f.track.hidden) continue;      // in a folded group: no column, nothing to watch
		var st = { track: f.track, dev: f.dev, prof: f.prof, p: {}, gr: 0 };
		for (var name in f.prof.names) {
			if (f.pids[name]) st.p[name] = watchParam(f.pids[name], f.prof, name);
		}
		st.lay = stripLayout(st);
		strips.push(st);
		byDev[f.dev] = st;
	}

	// one column per track with a strip, and per return track and the master track even
	// without one (after the others, as in Live's mixer). `found` is in track order and each
	// track's devices in chain order (racks depth-first), so a column stacks its devices top
	// to bottom as they process.
	var onTrack = {};
	for (i = 0; i < strips.length; i++)
		(onTrack[strips[i].track.id] = onTrack[strips[i].track.id] || []).push(strips[i]);
	for (t = 0; t < trs.length; t++) {
		var tr = trs[t], ss = onTrack[tr.id] || [];
		if (tr.hidden) continue;
		if (!ss.length && !tr.ret && !tr.master && !(tr.isGroup && tr.fold && tr.content)) continue;
		watchTrack(tr);
		var col = { track: tr, strips: ss, h: TOP_Y, i: cols.length };
		for (var k = 0; k < ss.length; k++) ss[k].col = col.i;
		cols.push(col);
	}
	groupBars();
	mixLayout(returns.length);
	layout();
	remoteRetarget();

	scanned = 1;
	post("PoormansConsole: " + tids.length + " tracks, " + strips.length + " strips\n");
	for (i = 0; i < diag.length; i++) post("PoormansConsole: " + diag[i] + "\n");
	outlet(0, "set", strips.length + (strips.length == 1 ? " strip" : " strips"));
	fitBox();
	dirty = 1;
}

// the group bars: each column's groups, outermost first (a group track's own column is in
// its group too), one row per nesting level; neighbouring columns in the same group at a
// level share one bar
function groupBars() {
	var depth = 0, i, k, chains = [];
	for (i = 0; i < cols.length; i++) {
		var chain = [], tr = cols[i].track;
		for (var g = tr.isGroup ? tr : tr.group; g; g = g.group) chain.unshift(g);
		chains.push(chain);
		depth = Math.max(depth, chain.length);
	}
	for (k = 0; k < depth; k++) {
		var bar = null;
		for (i = 0; i < cols.length; i++) {
			var gk = chains[i][k] || null;
			if (bar && gk === bar.g && bar.c1 == i - 1) { bar.c1 = i; continue; }
			bar = gk ? { g: gk, level: k, c0: i, c1: i } : null;
			if (bar) bars.push(bar);
			if (gk && !gk.watched && !gk.barWatched) watchGroupName(gk);
		}
	}
	GRP_Y = depth * GRP_H;
	TOP_Y = GRP_Y + HEAD_H + VU_H + PAD;
}

// a group's name and colour for its bar, when it has no column of its own (watchTrack)
function watchGroupName(g) {
	g.barWatched = 1;
	obs("id " + g.id, "name", function (v) { g.name = strOf(v); dirty = 1; });
	obs("id " + g.id, "color", function (v) { g.color = Number(v[0]); dirty = 1; });
}

// fold or unfold a group track in Live, and show it at once
function toggleGroup(g) {
	var want = g.fold ? 0 : 1;
	try {
		var a = cursor("id " + g.id);
		a.set("fold_state", want);
		if (nget(a, "fold_state") != want) post("PoormansConsole: Live didn't " + (want ? "fold " : "unfold ") + g.name + "\n");
	} catch (e) { post("PoormansConsole: fold " + g.name + ": " + e + "\n"); }
	scanTask.cancel();
	scan();
}

// a group folded or unfolded in Live: Live can't notify us of fold_state, so it's read a few
// times a second, and a change rescans at once. Not through requestScan(): its 400 ms wait
// starts over on every call, and the next poll would come first and push it back for ever.
function pollFolds() {
	if (!scanned) return;
	for (var i = 0; i < groups.length; i++) {
		var g = groups[i], f;
		try { f = nget(cursor("id " + g.id), "fold_state") ? 1 : 0; } catch (e) { continue; }
		if (f != g.fold) { scanTask.cancel(); scan(); return; }
	}
}
var foldTask = new Task(function () { pollFolds(); }, this);
foldTask.interval = 250;
foldTask.repeat();

// stack each column's device blocks (a folded one is its title bar only) and put MIX below
// the tallest column (fitBox then fits it to the window)
function layout() {
	devEnd = TOP_Y;
	for (var i = 0; i < cols.length; i++) {
		var col = cols[i], y = TOP_Y;
		for (var s = 0; s < col.strips.length; s++) {
			var st = col.strips[s];
			st.y = y;
			st.h = folded[st.dev] ? FOLD_H : st.lay.height;
			y += st.h;
		}
		col.h = y;
		devEnd = Math.max(devEnd, y);
	}
	totalH = devEnd + MIX_SEC.h + PAD;
	placeMix();
}

// MIX right under the devices, or at the bottom of a shorter jsui, with the devices
// scrolling above it
function placeMix() {
	var bottom = viewH ? viewH - MIX_SEC.h - PAD : devEnd;
	mixY = Math.min(devEnd, Math.max(TOP_Y + MIN_DEV_H, bottom));
	scrollMax = devEnd - mixY;
	scrollTo(scrollY);
}

function scrollTo(y) {
	y = Math.max(0, Math.min(scrollMax, Math.round(y)));
	if (y != scrollY) { scrollY = y; dirty = 1; }
}

// the scroll bar: its trough beside the device area, and the thumb in it (null: no scrolling)
function scrollBar() {
	if (scrollMax <= 0) return null;
	var x = PAD + cols.length * STRIP_W + 2, y = TOP_Y, h = mixY - TOP_Y - 2;
	var th = Math.max(16, h * (mixY - TOP_Y) / (devEnd - TOP_Y));
	return { x: x, y: y, w: SCROLL_W - 4, h: h, ty: y + (h - th) * scrollY / scrollMax, th: th };
}

// a "show" parameter changed (an EQ Eight band switched on or off): lay out again every strip
// whose shown rows differ from its layout's
var relayout = 0;
function relayoutStrips() {
	relayout = 0;
	var changed = 0;
	for (var i = 0; i < strips.length; i++) {
		var st = strips[i], key = st.layKey;
		if (!st.prof.showNames) continue;
		var lay = stripLayout(st);
		if (st.layKey != key) { st.lay = lay; changed = 1; }
	}
	if (!changed) return;
	drag = null;
	layout();
	fitBox();
}

function setFold(dev, on) {
	if (on) folded[dev] = 1;
	else delete folded[dev];
	drag = null;
	layout();
	fitBox();
}

// a click on a device title bar folds or unfolds it, or on its wrench opens the device's editor;
// the second click of a double-click does neither
function titleClick(st, edit) {
	var now = Date.now();
	if (lastTitle && lastTitle.dev == st.dev && lastTitle.edit == edit && now - lastTitle.t < DBL_MS) return;
	lastTitle = { dev: st.dev, edit: edit, before: !!folded[st.dev], t: now };
	if (edit) openEditor(st);
	else setFold(st.dev, !folded[st.dev]);
}

// the plug-in's editor window; a native Live device has none, so show it in Device View
function openEditor(st) {
	if (st.prof.native) selectDevice(st.track.id, st.dev);
	else messnamed("pmc_cmd", "editor", st.dev);
}

function watchTrack(tr) {
	if (tr.watched) return;
	tr.watched = 1;
	var path = "id " + tr.id;
	obs(path, "name", function (v) { tr.name = strOf(v); dirty = 1; });
	obs(path, "color", function (v) { tr.color = Number(v[0]); dirty = 1; });
	tr.api = cursor(path);

	// mute/solo: the master track has neither
	if (!tr.master) {
		try {
			tr.mute = nget(tr.api, "mute");
			tr.solo = nget(tr.api, "solo");
			tr.viaSolo = nget(tr.api, "muted_via_solo");
			obs(path, "mute", function (v) { tr.mute = Number(v[0]); dirty = 1; });
			obs(path, "solo", function (v) { tr.solo = Number(v[0]); dirty = 1; });
			obs(path, "muted_via_solo", function (v) { tr.viaSolo = Number(v[0]); dirty = 1; });
		} catch (e) { post("PoormansConsole: mute/solo " + tr.name + ": " + e + "\n"); }
	}

	// output meter (0..1, Live's own meter scale); a MIDI track without an instrument has none
	try {
		if (nget(tr.api, "has_audio_output")) {
			tr.meter = 1;
			obs(path, "output_meter_left", function (v) { meterIn(tr, 0, Number(v[0])); });
			obs(path, "output_meter_right", function (v) { meterIn(tr, 1, Number(v[0])); });
		}
	} catch (e) {}

	// volume: the track's mixer_device volume DeviceParameter
	try {
		var md = ids(tr.api.get("mixer_device"));
		var vid = md.length ? ids(cursor("id " + md[0]).get("volume")) : [];
		if (vid.length) tr.vol = watchParam(vid[0], null, "Volume");
		// pan: the track's mixer_device panning DeviceParameter (the master has one too)
		var pid = md.length ? ids(cursor("id " + md[0]).get("panning")) : [];
		if (pid.length) tr.pan = watchParam(pid[0], null, "Pan");
		// sends: one per return track, in return order; the master track has none
		var sids = md.length && !tr.master ? ids(cursor("id " + md[0]).get("sends")) : [];
		for (var i = 0; i < sids.length; i++) tr.sends.push(watchParam(sids[i], null, "Send " + sendName(i)));
	} catch (e) { post("PoormansConsole: volume/pan/sends " + tr.name + ": " + e + "\n"); }
}

function meterIn(tr, ch, v) {
	if (isNaN(v)) return;
	var now = Date.now();
	if (ch == 0) {
		tr.mL = v;
		if (v >= tr.pkL) { tr.pkL = v; tr.tL = now; }
	} else {
		tr.mR = v;
		if (v >= tr.pkR) { tr.pkR = v; tr.tR = now; }
	}
	dirty = 1;
}

// peak hold: keep each peak PEAK_HOLD ms, then let it fall back to the level
// needle meters follow their GR through a one-pole lag, like a moving-coil meter
function needleTick() {
	for (var i = 0; i < strips.length; i++) {
		var st = strips[i], cell = st.lay.needle;
		if (!cell) continue;
		var to = active(st, cell) ? Math.min(st.gr, NEEDLE_MAX) : 0;
		var at = st.needle === undefined ? to : st.needle;
		var next = at + (to - at) * NEEDLE_LAG;
		if (Math.abs(to - next) < 0.01) next = to;
		if (next != st.needle) { st.needle = next; dirty = 1; }
	}
}

function meterTick() {
	var now = Date.now();
	for (var i = 0; i < cols.length; i++) {
		var tr = cols[i].track;
		if (!tr.meter) continue;
		if (tr.pkL > tr.mL && now - tr.tL > PEAK_HOLD) { tr.pkL = Math.max(tr.mL, tr.pkL - PEAK_FALL); dirty = 1; }
		if (tr.pkR > tr.mR && now - tr.tR > PEAK_HOLD) { tr.pkR = Math.max(tr.mR, tr.pkR - PEAK_FALL); dirty = 1; }
	}
}

function toggleTrack(tr, prop) { setTrack(tr, prop, tr[prop] ? 0 : 1); }
function setTrack(tr, prop, v) {
	if (tr.master || !tr.api) return;
	tr[prop] = v;
	try { tr.api.set(prop, v); } catch (e) { post("PoormansConsole: set " + prop + ": " + e + "\n"); }
	dirty = 1;
}

function watchParam(pid, pr, name) {
	var a = cursor("id " + pid);
	var p = {
		id: pid, name: name, min: nget(a, "min"), max: nget(a, "max"), quant: nget(a, "is_quantized"),
		exp: (pr && pr.exp && pr.exp[name]) || 1, value: nget(a, "value"), def: null, api: null,
		txt: null, txtOf: null
	};
	if (!p.quant) {
		try { p.def = nget(a, "default_value"); if (isNaN(p.def)) p.def = null; } catch (e) {}
	}
	// native devices have no exponent to read: a wide positive range (a frequency in Hz) gets a log taper
	p.log = !!(pr && pr.native && !p.quant && p.min > 0 && p.max / p.min >= 100);
	p.api = obs("id " + pid, "value", function (v) {
		if (drag && drag.p === p) return;           // our own echo while dragging
		p.value = Number(v[0]);
		if (pr && pr.showNames && pr.showNames[name]) relayout = 1;
		dirty = 1;
	});
	return p;
}

var scanTask = new Task(function () { scan(); }, this);
function requestScan() {
	scanTask.cancel();
	scanTask.schedule(400);
}

// ------------------------------------------------------------------ messages
function init() {
	ready = 1;
	rObjs = {};
	rLast = {};
	rShown = {};
	scan();
}

function list() {
	var a = arrayfromargs(arguments);
	var st = byDev[Number(a[0])];
	if (!st) return;
	st.gr = Math.abs(Number(a[1]));
	dirty = 1;
}

// the jsui's size: as wide as its columns (and the scroll bar, while the devices scroll), as
// tall as everything or as the window (winH), whichever is less, but never so short that the
// device area shrinks below MIN_DEV_H (the window scrolls the rest)
function contentSize() {
	if (!cols.length) { viewH = MIN_H; placeMix(); return [MIN_W, MIN_H]; }
	viewH = winH ? Math.max(Math.min(totalH, winH), TOP_Y + MIN_DEV_H + MIX_SEC.h + PAD) : totalH;
	placeMix();
	return [Math.max(MIN_W, cols.length * STRIP_W + 2 * PAD + (scrollMax > 0 ? SCROLL_W : 0)), viewH];
}

// the jsui box follows the strip count and the window's height; the window itself is only
// sized on "fit", which the OPEN button sends after opening it (a closed window has no valid
// window object)
function fitBox() {
	var s = contentSize();
	try { this.box.rect = [0, 0, s[0], s[1]]; } catch (e) {}
	try { this.box.setboxattr("presentation_rect", 0, 0, s[0], s[1]); } catch (e) {}
	dirty = 1;
	return s;
}

function fit() {
	winH = 0;                          // the unscrolled size first, to size the window to
	var s = fitBox();
	try {
		var w = this.patcher.wind;
		w.size = [Math.min(s[0], MAX_WIN_W), Math.min(s[1], MAX_WIN_H)];
		w.title = "Poormans Console";
		winH = w.size[1];
	} catch (e) {}
	fitBox();
}

// follow the window's height as it's resized by hand (Max tells a jsui nothing about its window)
function watchWindow() {
	var h = 0;
	try {
		var w = this.patcher.wind;
		if (w && w.visible) h = Number(w.size[1]) || 0;
	} catch (e) {}
	if (h && h != winH) { winH = h; fitBox(); }
}
var windowTask = new Task(function () { watchWindow(); }, this);
windowTask.interval = 200;
windowTask.repeat();

function anything() {}     // ignore pcontrol / unknown messages

var redrawTask = new Task(function () {
	meterTick();
	needleTick();
	if (relayout) relayoutStrips();
	if (dirty) { dirty = 0; mgraphics.redraw(); }
	remoteTick();
}, this);
redrawTask.interval = 33;
redrawTask.repeat();

function notifydeleted() {
	redrawTask.cancel();
	foldTask.cancel();
	scanTask.cancel();
	teardown();
}

// ------------------------------------------------------------------ parameters
function clamp(v) { return Math.max(0, Math.min(1, v)); }
function toPos(p, v) {
	if (p.log) return clamp(Math.log(Math.max(v, p.min) / p.min) / Math.log(p.max / p.min));
	var n = p.max != p.min ? clamp((v - p.min) / (p.max - p.min)) : 0;
	return p.exp != 1 ? Math.pow(n, 1 / p.exp) : n;
}
function fromPos(p, pos) {
	pos = clamp(pos);
	if (p.log) return p.min * Math.pow(p.max / p.min, pos);
	var v = p.min + (p.max - p.min) * (p.exp != 1 ? Math.pow(pos, p.exp) : pos);
	return p.quant ? Math.round(v) : v;
}
function setParam(p, v) {
	p.value = v;
	try { p.api.set("value", v); } catch (e) { post("PoormansConsole: set " + p.name + ": " + e + "\n"); }
	dirty = 1;
}
function valueText(p, v) {
	try {
		var s = strOf(p.api.call("str_for_value", v));
		if (s && s != "undefined") return s;
	} catch (e) {}
	return (Math.round(v * 10) / 10).toString();
}
function isOn(st, name) {
	var p = st.p[name];
	return !p || p.value >= 0.5;
}
// a cell takes input unless its device is off; the ON button itself always does
function active(st, cell) {
	return cell.param == POWER || isOn(st, POWER);
}

// ------------------------------------------------------------------ Mira remote
// A mira.frame in the device's [p PoormansRemote] subpatcher (varname "miraremote", opened
// with MIRA) holds a fixed bank of plain Max UI objects (Mira can't
// mirror this jsui): 18 dials in pairs, 8 toggles, a GR bar, the track's meter, volume
// fader, SOLO and MUTE, a row of R_SENDS send dials (the track's sends, A, B, ...), PREV/NEXT to step through the track's devices, and PREV TRK/NEXT TRK
// to step through the tracks with strips. They show the current strip: Live's appointed device (the one
// selected in Device View) when it's a strip, else the strip already shown when it's on the
// selected track, else the selected track's first strip, else the last one shown. The slot
// lists come from the build (profile.remote). Objects are addressed by varname and only get
// "set", so they never echo; their output comes back as "remote <kind> <slot> <value>",
// with dials and the fader on 0..1000.
var R_TOUCH_MS = 300;       // after a remote control moves, don't "set" it back for this long
var R_RES = 1000;

function remoteRetarget() {
	var st = byDev[rem.ap] || null;
	if (!st && selTrack) {
		var cur = byDev[rem.dev];
		if (cur && cur.track.id == selTrack) st = cur;
		else {
			for (var i = 0; i < cols.length; i++)
				if (cols[i].track.id == selTrack) { st = cols[i].strips[0]; break; }
		}
	}
	if (!st) st = byDev[rem.dev] || null;
	if (st !== rem.st) {
		rem.st = st;
		if (st) rem.dev = st.dev;
		rem.txt = {};
	}
}

function rObj(name) {
	if (!(name in rObjs)) {
		var o = null;
		try { o = this.patcher.parentpatcher.getnamed("miraremote").subpatcher().getnamed(name); } catch (e) {}
		rObjs[name] = o || null;
	}
	return rObjs[name];
}
// send a message to a remote object, only when it differs from the last one with the same
// selector ("set", "bgcolor", ...) sent to it
function rsend(name) {
	var a = Array.prototype.slice.call(arguments, 1), key = a.join(" "), slot = name + " " + a[0];
	if (rLast[slot] === key) return;
	var o = rObj(name);
	if (!o) return;
	rLast[slot] = key;
	try { o.message.apply(o, a); } catch (e) {}
}
function rtext(name, s) {
	if (s) rsend(name, "set", String(s));
	else rsend(name, "set");
}
// show or hide a remote object. The build places each one hidden, R_HIDE_DX to the right of
// its place (outside the mira.frame), so Mira never sees one that wasn't shown; showing moves
// it to its place, hiding moves it back out. The place comes from that offset, not from a
// cached rect, so it's right even when this script restarts with objects already moved.
var rShown = {};
function rshow(name, on) {
	on = !!on;
	if (rShown[name] === on) return;
	var o = rObj(name);
	if (!o) return;
	try {
		var r = Array.prototype.slice.call(o.rect);            // Maxobj.rect: left top right bottom
		// placed objects lie inside the 1024 px frame, hidden ones from R_HIDE_DX on
		var dx = (on ? 0 : R_HIDE_DX) - (r[0] >= R_HIDE_DX * 3 / 4 ? R_HIDE_DX : 0);
		if (dx) {
			r = [r[0] + dx, r[1], r[2] + dx, r[3]];
			o.rect = r;
			o.setboxattr("presentation_rect", r[0], r[1], r[2] - r[0], r[3] - r[1]);
		}
		o.hidden = on ? 0 : 1;
		rShown[name] = on;
	} catch (e) { post("PoormansConsole: remote " + name + ": " + e + "\n"); }
}
// knob and button colours as in the console: the cap colour as the dial's face, the needle
// dark on light caps and light on dark ones, and the ring as the dial's outline; the LED
// colour as the toggle's checked colour
function rcolor(name, attr, c) {
	rsend(name, attr, Math.round(c[0] * 1000) / 1000, Math.round(c[1] * 1000) / 1000,
		Math.round(c[2] * 1000) / 1000, 1);
}
var R_OUTLINE = hex("#5a5f66");      // the remote dials' outline without a ring
function rknobColor(i, cap, ring, needle) { rdialColor("mr_kd" + i, CAP[cap] || CAP.grey, ring, needle); }
function rdialColor(name, c, ring, needle) {
	rcolor(name, "bgcolor", c);
	rcolor(name, "needlecolor", needleColor(needle, c));
	rcolor(name, "outlinecolor", RING[ring] || R_OUTLINE);
}
function rtouched(name) { return Date.now() - (rem.touch[name] || 0) < R_TOUCH_MS; }
function rpos(name, p) {
	if (!rtouched(name)) rsend(name, "set", p ? Math.round(toPos(p, p.value) * R_RES) : 0);
}
// value text: str_for_value is a Live API call, so only when the value changed
function rvalue(name, p) {
	var v = p ? p.value : null;
	if (rem.txt[name] === v) return;
	rem.txt[name] = v;
	rtext(name, p ? valueText(p, v) : "");
}

function remoteTick() {
	if (!ready) return;
	var st = rem.st, i, s, p, pr = st ? st.prof.remote : null, vr = st ? variantOf(st) : null;
	if (!st) {
		rtext("mr_title", "Poormans Console");
		rtext("mr_dev", strips.length ? "select a track with a strip" : "no strips in this set");
	} else {
		var col = cols[st.col], n = col ? col.strips.length : 1, k = col ? col.strips.indexOf(st) : 0;
		rtext("mr_title", st.track.name);
		rtext("mr_dev", (vr ? vr.label : st.prof.label) + (n > 1 ? "  (" + (k + 1) + " of " + n + ")" : ""));
	}
	var nk = PROFILES[0].remote.k.length, nb = PROFILES[0].remote.b.length;
	for (i = 0; i < nk; i++) {
		s = pr ? pr.k[i] : null;
		p = s ? st.p[s[0]] : null;
		rshow("mr_kl" + i, p);
		rshow("mr_kd" + i, p);
		rshow("mr_kv" + i, p);
		if (p) rknobColor(i, capOf(vr, s[0], s[2]), s[3], s[4]);
		rtext("mr_kl" + i, s ? s[1] : "");
		rpos("mr_kd" + i, p);
		rvalue("mr_kv" + i, p);
	}
	for (i = 0; i < nb; i++) {
		s = pr ? pr.b[i] : null;
		p = s ? st.p[s[0]] : null;
		rshow("mr_bt" + i, p);
		rshow("mr_bl" + i, p);
		if (p) rcolor("mr_bt" + i, "checkedcolor", LED[s[3]] || LED.red);
		var on = !!(p && p.value >= 0.5);
		if (!rtouched("mr_bt" + i)) rsend("mr_bt" + i, "set", on ? 1 : 0);
		rtext("mr_bl" + i, !s ? "" : !on && s[2] ? s[2] : s[1]);
	}

	var tr = st ? st.track : null, hasGR = !!(st && st.prof.meter);
	rtext("mr_grl", hasGR ? "GR" : "");
	var mix = !!(tr && !tr.master);
	rshow("mr_solo", mix);
	rshow("mr_mute", mix);
	rtext("mr_solol", mix ? "SOLO" : "");
	rtext("mr_mutel", mix ? "MUTE" : "");
	if (!rtouched("mr_solo")) rsend("mr_solo", "set", mix && tr.solo ? 1 : 0);
	if (!rtouched("mr_mute")) rsend("mr_mute", "set", mix && tr.mute ? 1 : 0);
	var nb2 = remoteNeighbours(st);
	rshow("mr_prev", nb2.prev);
	rshow("mr_prevl", nb2.prev);
	rshow("mr_next", nb2.next);
	rshow("mr_nextl", nb2.next);
	rtext("mr_prevl", nb2.prev ? "PREV" : "");
	rtext("mr_nextl", nb2.next ? "NEXT" : "");
	var nt = remoteTracks(st);
	rshow("mr_tprev", nt.tprev);
	rshow("mr_tprevl", nt.tprev);
	rshow("mr_tnext", nt.tnext);
	rshow("mr_tnextl", nt.tnext);
	rtext("mr_tprevl", nt.tprev ? "PREV TRK" : "");
	rtext("mr_tnextl", nt.tnext ? "NEXT TRK" : "");
	rpos("mr_vol", tr ? tr.vol : null);
	rvalue("mr_volv", tr ? tr.vol : null);
	// sends: the track's, capped in each return track's colour (the master track has none)
	for (i = 0; i < R_SENDS; i++) {
		p = tr ? tr.sends[i] || null : null;
		rshow("mr_sl" + i, p);
		rshow("mr_sd" + i, p);
		rshow("mr_sv" + i, p);
		if (p) rdialColor("mr_sd" + i, returns[i] ? trackRGB(returns[i].color) : CAP.grey);
		rtext("mr_sl" + i, p ? sendName(i) : "");
		rpos("mr_sd" + i, p);
		rvalue("mr_sv" + i, p);
	}

	// meters at half the redraw rate (~15 fps): every value goes over the network to Mira
	if (rem.frame++ & 1) return;
	var gr = hasGR && isOn(st, POWER) ? st.gr : 0;
	rsend("mr_gr", "set", Math.round(Math.min(gr, 20) / 20 * R_RES));
	rtext("mr_grv", hasGR ? (gr >= 0.05 ? "-" : "") + gr.toFixed(1) + " dB" : "");
	rsend("mr_vu0", "set", tr && tr.meter ? Math.round(tr.mL * R_RES) : 0);
	rsend("mr_vu1", "set", tr && tr.meter ? Math.round(tr.mR * R_RES) : 0);
}

// the strips before and after `st` on its track (its column, in processing order)
function remoteNeighbours(st) {
	var col = st ? cols[st.col] : null, k = col ? col.strips.indexOf(st) : -1;
	if (k < 0) return { prev: null, next: null };
	return { prev: col.strips[k - 1] || null, next: col.strips[k + 1] || null };
}

// the columns (tracks with strips, in track order) before and after `st`'s
// (the master column can have none; the remote shows a strip, so it skips that)
function remoteTracks(st) {
	var k = st ? st.col : -1, prev = null, next = null, i;
	if (!(k >= 0 && k < cols.length)) return { tprev: null, tnext: null };
	for (i = k - 1; i >= 0 && !prev; i--) if (cols[i].strips.length) prev = cols[i];
	for (i = k + 1; i < cols.length && !next; i++) if (cols[i].strips.length) next = cols[i];
	return { tprev: prev, tnext: next };
}

// "remote <kind> <slot> <value>" from a remote control
function remote(kind, slot, v) {
	var st = rem.st, name, s, p;
	if (kind == "prev" || kind == "next") {
		// select the neighbour in Live, so the console, Device View and the remote agree;
		// the remote follows at once, and again through appointed_device
		var to = remoteNeighbours(st)[kind];
		if (!to) return;
		selectDevice(to.track.id, to.dev);
		rem.ap = to.dev;
		remoteRetarget();
		return;
	}
	if (kind == "tprev" || kind == "tnext") {
		// select the track in Live; the remote shows its first strip at once, then whatever
		// Live appoints on it (its selected device, when that's a strip)
		var col = remoteTracks(st)[kind];
		if (!col) return;
		selectTrack(col.track.id);
		selTrack = col.track.id;
		rem.ap = 0;
		dirty = 1;
		remoteRetarget();
		return;
	}
	v = Number(v);
	if (kind == "k") name = "mr_kd" + slot;
	else if (kind == "b") name = "mr_bt" + slot;
	else if (kind == "send") name = "mr_sd" + slot;
	else name = "mr_" + kind;
	rem.touch[name] = Date.now();
	delete rLast[name + " set"];        // re-sync it once the touch is over
	if (!st) return;
	if (kind == "solo" || kind == "mute") { setTrack(st.track, kind, v ? 1 : 0); return; }
	if (kind == "vol") p = st.track.vol;
	else if (kind == "send") p = st.track.sends[slot] || null;
	else {
		s = st.prof.remote[kind] ? st.prof.remote[kind][slot] : null;
		p = s ? st.p[s[0]] : null;
		// the device is off: ignore it; the control snaps back once the touch is over
		if (s && s[0] != POWER && !isOn(st, POWER)) return;
	}
	if (!p) return;
	if (kind == "b") { setParam(p, v ? p.max : p.min); return; }
	var nv = fromPos(p, v / R_RES);
	if (nv != p.value) setParam(p, nv);
}

// ------------------------------------------------------------------ drawing
function rgba(c, a) { mgraphics.set_source_rgba(c[0], c[1], c[2], a === undefined ? c[3] : a); }
function trackRGB(c) { return [((c >> 16) & 255) / 255, ((c >> 8) & 255) / 255, (c & 255) / 255, 1]; }

function textC(s, cx, y, size, col, bold) {
	mgraphics.select_font_face(bold === false ? "Arial" : "Arial Bold");
	mgraphics.set_font_size(size);
	var w = mgraphics.text_measure(s)[0];
	rgba(col);
	mgraphics.move_to(cx - w / 2, y);
	mgraphics.show_text(s);
}
function fitText(s, maxw, size) {
	mgraphics.select_font_face("Arial Bold");
	mgraphics.set_font_size(size);
	if (mgraphics.text_measure(s)[0] <= maxw) return s;
	while (s.length > 1 && mgraphics.text_measure(s + "..")[0] > maxw) s = s.substring(0, s.length - 1);
	return s + "..";
}

// Shadow on the lower right of the ring (light from the upper left, as for the cap's
// highlight): overlapping translucent arcs round 45 degrees, darkest in the middle and
// fading towards 7:30 and 1:30. No gradients, so it stays portable. Same as cs_knob.js.
function ringShade(cx, cy, rs, rc, alpha) {
	var deg = Math.PI / 180, spans = [90, 60, 30], k;
	mgraphics.set_line_width(rs - rc + 1);
	mgraphics.set_source_rgba(0, 0, 0, 0.14 * alpha);
	for (k = 0; k < spans.length; k++) {
		mgraphics.new_path();
		mgraphics.arc(cx, cy, (rs + rc) / 2 - 0.5, (45 - spans[k]) * deg, (45 + spans[k]) * deg);
		mgraphics.stroke();
	}
}

// ring, needle: names in RING and NEEDLE, or null for the dark rim and the plain needle
// (light on a dark cap, dark on a light one)
function drawKnob(cx, cy, d, n, cap, alpha, tick, ring, needle) {
	var R = d / 2, i, a, r0, deg = Math.PI / 180;
	tick = tick || C.tick;
	mgraphics.set_line_width(1);
	rgba(tick, tick[3] * alpha);
	for (i = 0; i <= 10; i++) {
		a = (135 + i * 27) * deg;
		r0 = (i == 0 || i == 5 || i == 10) ? R - 3.5 : R - 2;
		mgraphics.move_to(cx + Math.cos(a) * r0, cy + Math.sin(a) * r0);
		mgraphics.line_to(cx + Math.cos(a) * R, cy + Math.sin(a) * R);
		mgraphics.stroke();
	}
	var rs = R - 4;
	mgraphics.set_source_rgba(0, 0, 0, 0.45 * alpha);
	mgraphics.ellipse(cx - rs + 1, cy - rs + 1.5, rs * 2, rs * 2);
	mgraphics.fill();
	var rim = RING[ring] || RIM;
	mgraphics.set_source_rgba(rim[0], rim[1], rim[2], alpha);
	mgraphics.ellipse(cx - rs, cy - rs, rs * 2, rs * 2);
	mgraphics.fill();
	var rc = rs * 0.78;
	ringShade(cx, cy, rs, rc, alpha);
	mgraphics.set_source_rgba(cap[0], cap[1], cap[2], alpha);
	mgraphics.ellipse(cx - rc, cy - rc, rc * 2, rc * 2);
	mgraphics.fill();
	mgraphics.set_source_rgba(1, 1, 1, 0.16 * alpha);
	mgraphics.ellipse(cx - rc * 0.75, cy - rc * 0.85, rc * 1.1, rc * 0.9);
	mgraphics.fill();
	a = (135 + n * 270) * deg;
	mgraphics.set_line_width(Math.max(1.5, R * 0.12));
	var nc = needleColor(needle, cap);
	mgraphics.set_source_rgba(nc[0], nc[1], nc[2], alpha);
	mgraphics.move_to(cx + Math.cos(a) * rs * 0.15, cy + Math.sin(a) * rs * 0.15);
	mgraphics.line_to(cx + Math.cos(a) * (rs - 1), cy + Math.sin(a) * (rs - 1));
	mgraphics.stroke();
}

function drawButton(x, y, w, h, on, label, led, alpha) {
	var col = LED[led] || LED.red, a = alpha === undefined ? 1 : alpha;
	rgba(on ? col : C.btnOff, (on ? col : C.btnOff)[3] * a);
	mgraphics.rectangle_rounded(x, y, w, h, 3, 3);
	mgraphics.fill();
	rgba(C.btnBorder, C.btnBorder[3] * a);
	mgraphics.set_line_width(1);
	mgraphics.rectangle_rounded(x + 0.5, y + 0.5, w - 1, h - 1, 3, 3);
	mgraphics.stroke();
	textC(label, x + w / 2, y + h - 4, 7.5, on ? [0.07, 0.07, 0.07, a] : [C.dim[0], C.dim[1], C.dim[2], C.dim[3] * a]);
}

function drawMeter(x, y, w, gr, label, ink) {
	textC(label, x + 11, y + 10, 7.5, ink || C.text);
	var lx = x + 22, n = GR_STEPS.length, pitch = (w - 28) / n;
	for (var i = 0; i < n; i++) {
		var on = gr >= GR_STEPS[i] - 0.25, red = GR_STEPS[i] >= 10;
		var c = red ? [1.0, 0.18, 0.12] : [1.0, 0.78, 0.1];
		mgraphics.set_source_rgba(0.05, 0.05, 0.05, 1);
		mgraphics.rectangle(lx + i * pitch, y + 2, pitch - 1, 10);
		mgraphics.fill();
		var k = on ? 1 : 0.22;
		mgraphics.set_source_rgba(c[0] * k, c[1] * k, c[2] * k, 1);
		mgraphics.rectangle(lx + i * pitch + 1, y + 3, pitch - 3, 8);
		mgraphics.fill();
	}
}

// analog GR meter: a needle over a backlit 0-20 dB scale, 5 degrees per dB
function drawNeedle(x, y, w, h, gr, label) {
	var i, cx = x + w / 2, cy = y + h * 1.15, R = Math.min(h * 0.92, w * 0.5), bottom = y + h - 2;
	function rad(db) { return (-50 + db * 5) * Math.PI / 180; }
	mgraphics.set_source_rgba(0.043, 0.047, 0.059, 1);
	mgraphics.rectangle(x, y, w, h);
	mgraphics.fill();
	var BANDS = 10, bh = (h - 4) / BANDS;
	for (i = 0; i < BANDS; i++) {
		var t = i / (BANDS - 1);
		mgraphics.set_source_rgba(0.106 + 0.094 * t, 0.11 + 0.14 * t, 0.125 + 0.265 * t, 1);
		mgraphics.rectangle(x + 2, y + 2 + i * bh, w - 4, bh + 0.5);
		mgraphics.fill();
	}
	var ink = [0.95, 0.95, 0.97, 1];
	mgraphics.set_line_width(1);
	for (i = 0; i <= 5; i++) {
		var a = rad(i * 4), sn = Math.sin(a), cs = Math.cos(a);
		rgba(ink, 0.85);
		mgraphics.move_to(cx + (R - 5) * sn, cy - (R - 5) * cs);
		mgraphics.line_to(cx + R * sn, cy - R * cs);
		mgraphics.stroke();
		textC("" + i * 4, cx + (R + 5) * sn, cy - (R + 5) * cs + 2, 6, ink, false);
	}
	textC("dB", cx, y + h * 0.62, 7, ink);
	textC(label, cx, y + h * 0.77, 5.5, ink, false);
	var na = rad(Math.min(gr, NEEDLE_MAX)), r0 = (cy - bottom) / Math.cos(na);
	rgba(ink);
	mgraphics.set_line_width(1.2);
	mgraphics.move_to(cx + r0 * Math.sin(na), cy - r0 * Math.cos(na));
	mgraphics.line_to(cx + (R - 1) * Math.sin(na), cy - (R - 1) * Math.cos(na));
	mgraphics.stroke();
}

// vertical bar in Live's meter scale: green, amber from 0.8, red from 0.92 (the top)
function drawBar(x, y, w, h, v, pk) {
	rgba(C.slot);
	mgraphics.rectangle(x, y, w, h);
	mgraphics.fill();
	var zones = [[0, 0.8, C.vuGreen], [0.8, 0.92, C.vuAmber], [0.92, 1, C.vuRed]];
	v = clamp(v);
	for (var z = 0; z < zones.length; z++) {
		var a = zones[z][0], b = zones[z][1];
		// unlit zone
		rgba(zones[z][2], 0.13);
		mgraphics.rectangle(x + 1, y + h - b * h, w - 2, (b - a) * h);
		mgraphics.fill();
		if (v > a) {
			var top = Math.min(v, b);
			rgba(zones[z][2]);
			mgraphics.rectangle(x + 1, y + h - top * h, w - 2, (top - a) * h);
			mgraphics.fill();
		}
	}
	pk = clamp(pk);
	if (pk > 0.01) {
		rgba(pk >= 0.92 ? C.vuRed : pk >= 0.8 ? C.vuAmber : C.text);
		mgraphics.rectangle(x + 1, y + h - pk * h, w - 2, 1.5);
		mgraphics.fill();
	}
}

function drawVU(x0, tr) {
	var y = GRP_Y + HEAD_H, h = VU_H - 4, bw = 9, cx = x0 + STRIP_W / 2;
	rgba(C.well);
	mgraphics.rectangle_rounded(x0 + 2, y, STRIP_W - 4, h, 5, 5);
	mgraphics.fill();
	var by = y + 5, bh = h - 10;
	// zone marks either side
	mgraphics.set_line_width(1);
	var marks = [0.25, 0.5, 0.8, 0.92];
	for (var m = 0; m < marks.length; m++) {
		rgba(C.dim, 0.5);
		var my = Math.round(by + bh - marks[m] * bh) + 0.5;
		mgraphics.move_to(cx - bw - 7, my); mgraphics.line_to(cx - bw - 3, my);
		mgraphics.move_to(cx + bw + 3, my); mgraphics.line_to(cx + bw + 7, my);
		mgraphics.stroke();
	}
	if (!tr.meter) {
		textC("NO AUDIO", cx, by + bh / 2 + 3, 7, C.dim, false);
		return;
	}
	drawBar(cx - bw - 1, by, bw, bh, tr.mL, tr.pkL);
	drawBar(cx + 1, by, bw, bh, tr.mR, tr.pkR);
}

function drawFader(x0, oy, cell, p) {
	var cx = x0 + STRIP_W / 2, top = oy + cell.y + FADER_PAD, travel = cell.h - 2 * FADER_PAD;
	var alpha = p ? 1 : 0.3;
	// scale: ticks every 10 %, longer at 0 dB (the default)
	mgraphics.set_line_width(1);
	for (var t = 0; t <= 10; t++) {
		var ty = Math.round(top + travel - t / 10 * travel) + 0.5;
		rgba(C.dim, 0.45 * alpha);
		mgraphics.move_to(cx - 16, ty); mgraphics.line_to(cx - 10, ty);
		mgraphics.move_to(cx + 10, ty); mgraphics.line_to(cx + 16, ty);
		mgraphics.stroke();
	}
	if (p && p.def !== null) {
		var dy = Math.round(top + travel - toPos(p, p.def) * travel) + 0.5;
		rgba(C.text, 0.8);
		mgraphics.move_to(cx - 20, dy); mgraphics.line_to(cx - 10, dy);
		mgraphics.move_to(cx + 10, dy); mgraphics.line_to(cx + 20, dy);
		mgraphics.stroke();
		textC("0", cx - 26, dy + 3, 7, C.dim, false);
	}
	// slot
	rgba(C.slot, alpha);
	mgraphics.rectangle_rounded(cx - 2, top - 2, 4, travel + 4, 2, 2);
	mgraphics.fill();
	if (!p) return;
	// thumb
	var y = top + travel - toPos(p, p.value) * travel;
	mgraphics.set_source_rgba(0, 0, 0, 0.5);
	mgraphics.rectangle_rounded(cx - 13 + 1, y - 7 + 1.5, 26, 14, 3, 3);
	mgraphics.fill();
	rgba(C.thumb);
	mgraphics.rectangle_rounded(cx - 13, y - 7, 26, 14, 3, 3);
	mgraphics.fill();
	mgraphics.set_source_rgba(0.1, 0.1, 0.1, 1);
	mgraphics.rectangle(cx - 11, y - 0.75, 22, 1.5);
	mgraphics.fill();
	// value (str_for_value is a Live API call: only redo it when the value changed)
	if (p.txtOf !== p.value) { p.txt = valueText(p, p.value); p.txtOf = p.value; }
	textC(p.txt, cx, oy + cell.y + cell.h + 11, 8, C.text);
}

function drawSection(x0, y, h, name, pal) {
	pal = pal || DEFAULT_PAL;
	rgba(pal.section);
	mgraphics.rectangle_rounded(x0 + 2, y, STRIP_W - 4, h, 6, 6);
	mgraphics.fill();
	rgba(pal.border);
	mgraphics.set_line_width(1);
	mgraphics.rectangle_rounded(x0 + 2.5, y + 0.5, STRIP_W - 5, h - 1, 6, 6);
	mgraphics.stroke();
	textC(name, x0 + STRIP_W / 2, y + 10, 7.5, pal.text);
}

function drawMix(x0, tr) {
	// lighter grey on the selected track, as its header
	drawSection(x0, mixY, MIX_SEC.h, "", tr.id == selTrack ? SEL_PAL : DEFAULT_PAL);
	drawMixTitle(x0, tr);
	if (tr.master) drawMasterLogo(x0);
	for (var c = 0; c < MIX_CELLS.length; c++) {
		var cell = MIX_CELLS[c];
		if (cell.kind == "fader") { drawFader(x0, mixY, cell, tr.vol); continue; }
		if (cell.kind == "send") { drawSend(x0, cell, tr.sends[cell.idx]); continue; }
		if (cell.kind == "pan") { drawPan(x0, cell, tr.pan); continue; }
		if (tr.master) continue;       // the master track has no solo or mute: no buttons
		var bx = x0 + cell.x + 3, by = mixY + cell.y + 3, bw = cell.w - 6;
		drawButton(bx, by, bw, 14, tr[cell.kind], cell.label, cell.led);
		if (cell.kind == "mute" && tr.viaSolo && !tr.mute) {   // implicitly muted by another solo
			rgba(LED.red, 0.8);
			mgraphics.set_line_width(1.5);
			mgraphics.rectangle_rounded(bx + 1, by + 1, bw - 2, 12, 3, 3);
			mgraphics.stroke();
		}
	}
}

// the MIX section's title, as the column header shows the track: a strip in the track's
// colour along the section's top, and the track's name
function drawMixTitle(x0, tr) {
	var x = x0 + 3, w = STRIP_W - 6, y = mixY + 1;
	rgba(trackRGB(tr.color));
	mgraphics.rectangle_rounded(x, y, w, 3, 3, 3);
	mgraphics.fill();
	textC(fitText(tr.name, STRIP_W - 12, 7.5), x0 + STRIP_W / 2, mixY + 11, 7.5, C.text);
}

// the pan slider: a horizontal slot with a centre tick (the default) and a thumb, the
// value (Live's own text: C, 25L, 50R) under it
function drawPan(x0, cell, p) {
	var cx = x0 + cell.x + cell.w / 2, cy = mixY + cell.y + 9, left = cx - PAN_W / 2;
	var alpha = p ? 1 : 0.3;
	textC("L", left - 7, cy + 3, 7, C.dim, false);
	textC("R", left + PAN_W + 7, cy + 3, 7, C.dim, false);
	if (p && p.def !== null) {
		var dx = Math.round(left + toPos(p, p.def) * PAN_W) + 0.5;
		rgba(C.text, 0.8);
		mgraphics.set_line_width(1);
		mgraphics.move_to(dx, cy - 7); mgraphics.line_to(dx, cy - 4);
		mgraphics.move_to(dx, cy + 4); mgraphics.line_to(dx, cy + 7);
		mgraphics.stroke();
	}
	rgba(C.slot, alpha);
	mgraphics.rectangle_rounded(left - 2, cy - 2, PAN_W + 4, 4, 2, 2);
	mgraphics.fill();
	if (!p) return;
	var x = left + toPos(p, p.value) * PAN_W;
	mgraphics.set_source_rgba(0, 0, 0, 0.5);
	mgraphics.rectangle_rounded(x - 5 + 1, cy - 6 + 1.5, 10, 12, 3, 3);
	mgraphics.fill();
	rgba(C.thumb);
	mgraphics.rectangle_rounded(x - 5, cy - 6, 10, 12, 3, 3);
	mgraphics.fill();
	mgraphics.set_source_rgba(0.1, 0.1, 0.1, 1);
	mgraphics.rectangle(x - 0.75, cy - 4, 1.5, 8);
	mgraphics.fill();
	if (p.txtOf !== p.value) { p.txt = valueText(p, p.value); p.txtOf = p.value; }
	textC(p.txt, cx, mixY + cell.y + 25, 7, C.text, false);
}

// the logo in the master column, which has no sends: centred in the send rows, or, with no
// return tracks (no send rows), in the empty SOLO/MUTE row, both inside the column's width
function drawMasterLogo(x0) {
	if (!logo) return;
	var top = SEC_HEAD, bottom = SEC_HEAD;
	for (var c = 0; c < MIX_CELLS.length; c++) {
		var k = MIX_CELLS[c];
		if (k.kind == "send") bottom = Math.max(bottom, k.y + k.h);
	}
	if (bottom - top < 20) {
		for (c = 0; c < MIX_CELLS.length; c++)
			if (MIX_CELLS[c].kind == "solo") { top = MIX_CELLS[c].y; bottom = top + MIX_CELLS[c].h; }
	}
	var aspect = logo.size[0] / logo.size[1];
	var w = Math.min(STRIP_W - 8, (bottom - top - 2) * aspect), h = w / aspect;
	mgraphics.save();
	mgraphics.translate(x0 + (STRIP_W - w) / 2, mixY + top + (bottom - top - h) / 2);
	mgraphics.scale(w / logo.size[0], h / logo.size[1]);
	mgraphics.image_surface_draw(logo);
	mgraphics.restore();
}

// a send knob, capped in its return track's colour; none where the track has no such send
// (the master track)
function drawSend(x0, cell, p) {
	if (!p) return;
	var cx = x0 + cell.x + cell.w / 2, cy = mixY + cell.y, rt = returns[cell.idx];
	textC(cell.label, cx, cy + 9, 7, C.dim, false);
	drawKnob(cx, cy + 12 + KNOB_D / 2, KNOB_D, toPos(p, p.value), rt ? trackRGB(rt.color) : CAP.grey, 1);
}

// one column per track: header, track meter, the track's devices top to bottom in
// processing order, MIX
function drawColumn(i) {
	var col = cols[i], tr = col.track, x0 = PAD + i * STRIP_W, n = col.strips.length;

	// header: track colour, name
	rgba(tr.id == selTrack ? C.headSel : C.head);
	mgraphics.rectangle_rounded(x0 + 1, GRP_Y + 2, STRIP_W - 2, HEAD_H - 4, 5, 5);
	mgraphics.fill();
	rgba(trackRGB(tr.color));
	mgraphics.rectangle_rounded(x0 + 1, GRP_Y + 2, STRIP_W - 2, 6, 3, 3);
	mgraphics.fill();
	textC(fitText(tr.name, STRIP_W - 8, 9), x0 + STRIP_W / 2, GRP_Y + 25, 9, C.text);
	drawVU(x0, tr);
	drawMix(x0, tr);
}

// a column's device blocks, at their content y (paint shifts them by scrollY)
function drawDevices(i) {
	var col = cols[i], x0 = PAD + i * STRIP_W, n = col.strips.length;
	for (var s = 0; s < n; s++) drawStrip(col.strips[s], x0, n > 1 ? s + 1 : 0);
}

function drawScrollBar() {
	var b = scrollBar();
	if (!b) return;
	rgba(C.well);
	mgraphics.rectangle_rounded(b.x, b.y, b.w, b.h, 3, 3);
	mgraphics.fill();
	rgba(drag && drag.scroll ? C.thumb : C.btnBorder);
	mgraphics.rectangle_rounded(b.x + 1, b.ty + 1, b.w - 2, b.th - 2, 2, 2);
	mgraphics.fill();
}

// one device block at st.y; num = its position in the chain (0 = only device on the track)
function drawStrip(st, x0, num) {
	var pr = st.prof, lay = st.lay, oy = st.y, s, c, vr = variantOf(st), pal = (vr && vr.pal) || pr.pal || DEFAULT_PAL;
	var fold = !!folded[st.dev];

	// the device's own background behind its title bar and sections (unfolded only)
	if (pal.bg && !fold) {
		rgba(pal.bg);
		mgraphics.rectangle_rounded(x0 + 1, oy, STRIP_W - 2, lay.height - PAD + 2, 6, 6);
		mgraphics.fill();
	}

	// device title bar: fold triangle (like Live's), chain position, device type, edit wrench
	rgba(C.head);
	mgraphics.rectangle_rounded(x0 + 2, oy, STRIP_W - 4, DEV_H, 4, 4);
	mgraphics.fill();
	var tx = x0 + 9, ty = oy + DEV_H / 2;
	rgba(C.dim);
	if (fold) {            // pointing right: folded
		mgraphics.move_to(tx - 2, ty - 3.5); mgraphics.line_to(tx + 2.5, ty); mgraphics.line_to(tx - 2, ty + 3.5);
	} else {               // pointing down: unfolded
		mgraphics.move_to(tx - 3.5, ty - 2); mgraphics.line_to(tx + 3.5, ty - 2); mgraphics.line_to(tx, ty + 2.5);
	}
	mgraphics.close_path();
	mgraphics.fill();
	drawWrench(x0 + STRIP_W - 2 - WRENCH_W / 2, ty);
	var title = (num ? num + "  " : "") + (vr ? vr.label : pr.label);
	textC(fitText(title, STRIP_W - 18 - WRENCH_W, 8), x0 + STRIP_W / 2, oy + DEV_H - 4, 8, C.dim);
	if (fold) return;

	if (lay.top) drawSection(x0, oy + lay.top.y, lay.top.h, "", pal);
	for (s = 0; s < pr.sections.length; s++)
		drawSection(x0, oy + lay.secs[s].y, lay.secs[s].h, pr.sections[s].name, pal);

	for (c = 0; c < lay.cells.length; c++) {
		var cell = lay.cells[c], cx = x0 + cell.x + cell.w / 2, cy = oy + cell.y;
		var act = active(st, cell);
		var live = act && (!cell.sec.enable || isOn(st, cell.sec.enable));
		if (cell.kind == "meter") {
			if (cell.style == "needle")
				drawNeedle(x0 + cell.x + 4, cy + 2, cell.w - 8, cell.h - 4,
					live ? (st.needle === undefined ? st.gr : st.needle) : 0, cell.label);
			else
				drawMeter(x0 + cell.x + 2, cy + 3, cell.w - 4, live ? st.gr : 0, cell.label, pal.text);
			continue;
		}
		var p = st.p[cell.param];
		if (cell.kind == "knob") {
			textC(cell.label, cx, cy + 9, 7, live ? pal.dim : [pal.dim[0], pal.dim[1], pal.dim[2], 0.5], false);
			drawKnob(cx, cy + 12 + KNOB_D / 2, KNOB_D, p ? toPos(p, p.value) : 0,
				CAP[capOf(vr, cell.param, cell.cap)] || CAP.grey, p ? (live ? 1 : 0.45) : 0.2, pal.tick,
				cell.ring, cell.needle);
		} else {
			var on = p && p.value >= 0.5;
			drawButton(x0 + cell.x + 3, cy + 3, cell.w - 6, 14, on,
				(!on && cell.off) ? cell.off : cell.label, cell.led, act ? 1 : 0.45);
		}
	}
}

// a wrench centred on (x, y): a diagonal handle and an open-ended head, top right
function drawWrench(x, y) {
	rgba(C.dim);
	mgraphics.set_line_width(2);
	mgraphics.move_to(x - 4, y + 4);
	mgraphics.line_to(x + 1, y - 1);
	mgraphics.stroke();
	mgraphics.ellipse(x - 0.2, y - 5.8, 6, 6);
	mgraphics.fill();
	rgba(C.head);          // the jaw: cut the head open towards the top right
	mgraphics.ellipse(x + 2.2, y - 6.4, 3.2, 3.2);
	mgraphics.fill();
}

function drawPopup() {
	if (!drag || !drag.text) return;
	var x0 = PAD + drag.i * STRIP_W, cell = drag.cell;
	mgraphics.select_font_face("Arial Bold");
	mgraphics.set_font_size(9);
	var w = mgraphics.text_measure(drag.text)[0] + 10, h = 15;
	var cx = x0 + cell.x + cell.w / 2;
	var x = Math.max(1, Math.min(mgraphics.size[0] - w - 1, cx - w / 2)), y = drag.oy + cell.y - h + 2;
	rgba(C.popup);
	mgraphics.rectangle_rounded(x, y, w, h, 4, 4);
	mgraphics.fill();
	textC(drag.text, x + w / 2, y + 11, 9, C.text);
}

function paint() {
	var sz = mgraphics.size;
	rgba(C.bg);
	mgraphics.rectangle(0, 0, sz[0], sz[1]);
	mgraphics.fill();
	if (!cols.length) {
		textC(scanned ? "No channel strips found." : "Waiting for Live...", sz[0] / 2, sz[1] / 2 - 6, 11, C.text);
		if (scanned) textC("Add a supported device (SSL4KGE, Compressor, EQ Eight...) to a track.", sz[0] / 2, sz[1] / 2 + 10, 9, C.dim, false);
		return;
	}
	// the device blocks scroll; the headers and meters above them and MIX below cover the
	// blocks scrolled out of the device area
	mgraphics.save();
	mgraphics.translate(0, -scrollY);
	for (var i = 0; i < cols.length; i++) drawDevices(i);
	mgraphics.restore();
	rgba(C.bg);
	mgraphics.rectangle(0, 0, sz[0], TOP_Y);
	mgraphics.fill();
	mgraphics.rectangle(0, mixY, sz[0], sz[1] - mixY);
	mgraphics.fill();
	for (i = 0; i < cols.length; i++) drawColumn(i);
	for (i = 0; i < bars.length; i++) drawGroupBar(bars[i]);
	drawScrollBar();
	if (!strips.length) {      // only the master column: say how to get strips, beside it
		var hx = PAD + cols.length * STRIP_W, hw = sz[0] - hx;
		textC("No channel strips found.", hx + hw / 2, sz[1] / 2 - 6, 11, C.text);
		textC(fitText("Add SSL4KGE, Compressor, EQ Eight...", hw - 8, 9), hx + hw / 2, sz[1] / 2 + 10, 9, C.dim, false);
	}
	drawPopup();
}

// a group bar: the group's colour, a fold triangle (pointing right while folded) and its name
function drawGroupBar(b) {
	var x = PAD + b.c0 * STRIP_W + 1, w = (b.c1 - b.c0 + 1) * STRIP_W - 2, y = b.level * GRP_H + 1, h = GRP_H - 2;
	var c = trackRGB(b.g.color);
	rgba(c, 0.85);
	mgraphics.rectangle_rounded(x, y, w, h, 4, 4);
	mgraphics.fill();
	var ink = (c[0] * 0.3 + c[1] * 0.59 + c[2] * 0.11) > 0.55 ? [0.08, 0.08, 0.08, 1] : [0.95, 0.95, 0.95, 1];
	rgba(ink);
	var tx = x + 6, ty = y + h / 2;
	if (b.g.fold) {
		mgraphics.move_to(tx, ty - 3.5); mgraphics.line_to(tx + 6, ty); mgraphics.line_to(tx, ty + 3.5);
	} else {
		mgraphics.move_to(tx - 0.5, ty - 2.5); mgraphics.line_to(tx + 6.5, ty - 2.5); mgraphics.line_to(tx + 3, ty + 3);
	}
	mgraphics.close_path();
	mgraphics.fill();
	mgraphics.select_font_face("Arial Bold");
	mgraphics.set_font_size(8);
	mgraphics.move_to(tx + 11, ty + 3);
	mgraphics.show_text(fitText(b.g.name, w - 22, 8));
}

// ------------------------------------------------------------------ mouse
function hitCells(cells, st, tr, i, oy, lx, ly) {
	for (var c = 0; c < cells.length; c++) {
		var k = cells[c];
		if (lx >= k.x && lx < k.x + k.w && ly >= k.y && ly < k.y + k.h) return { st: st, tr: tr, i: i, cell: k, oy: oy };
	}
	return null;
}

// -> {bar} (a group bar), {st, tr, i (column), head: 1, dev: 1 (a device title bar), edit: 1 (its wrench)}
//    or {st, tr, i, cell, oy (cell y offset)}; st is undefined on the header and MIX of a
//    column without strips (the master track's)
function hit(x, y) {
	var i = Math.floor((x - PAD) / STRIP_W);
	if (i < 0 || i >= cols.length) return null;
	var col = cols[i], lx = x - PAD - i * STRIP_W;
	if (y < GRP_Y) {
		for (var b = 0; b < bars.length; b++)
			if (bars[b].level == Math.floor(y / GRP_H) && i >= bars[b].c0 && i <= bars[b].c1) return { bar: bars[b] };
		return null;
	}
	if (y < GRP_Y + HEAD_H) return { st: col.strips[0], tr: col.track, i: i, head: 1 };
	if (y >= mixY) return hitCells(MIX_CELLS, col.strips[0], col.track, i, mixY, lx, y - mixY);
	if (y < TOP_Y) return null;          // the meter band
	y += scrollY;                        // the device area scrolls
	for (var s = 0; s < col.strips.length; s++) {
		var st = col.strips[s];
		if (y < st.y || y >= st.y + st.h) continue;
		if (y < st.y + DEV_H) return { st: st, tr: col.track, i: i, head: 1, dev: 1, edit: lx >= STRIP_W - 2 - WRENCH_W ? 1 : 0 };
		if (folded[st.dev]) return null;
		return hitCells(st.lay.cells, st, col.track, i, st.y - scrollY, lx, y - st.y);
	}
	return null;
}

// a click on the scroll bar: drag the thumb, or (in the trough) jump it there first
function scrollClick(x, y) {
	var b = scrollBar();
	if (!b || x < b.x - 2 || x >= b.x + b.w + 2 || y < b.y || y >= b.y + b.h) return 0;
	if (y < b.ty || y >= b.ty + b.th) scrollTo((y - b.y - b.th / 2) / (b.h - b.th) * scrollMax);
	drag = { scroll: 1, y0: y, s0: scrollY, rate: scrollMax / Math.max(1, b.h - b.th) };
	dirty = 1;
	return 1;
}

// the mouse wheel (or trackpad) scrolls the device area
function onwheel(x, y, dx, dy) {
	if (scrollMax <= 0 || drag) return;
	scrollTo(scrollY - dy * WHEEL_PX);
}

// the track whose MIX section is under (x, y), or null
function mixTrack(x, y) {
	var i = Math.floor((x - PAD) / STRIP_W);
	return y >= mixY && i >= 0 && i < cols.length ? cols[i].track : null;
}

function onclick(x, y, but, cmd, shift, caps, opt, ctrl) {
	if (scrollClick(x, y)) return;
	// a click anywhere in a track's MIX section (a control or the space between) selects it
	var mt = mixTrack(x, y);
	if (mt) selectTrack(mt.id);
	var h = hit(x, y);
	if (!h) return;
	if (h.bar) { toggleGroup(h.bar.g); return; }
	if (h.head) {
		if (h.dev) titleClick(h.st, h.edit);
		selectTrack(h.tr.id);
		return;
	}
	var c = h.cell;
	if (c.kind == "meter") return;
	if (c.kind == "solo" || c.kind == "mute") { toggleTrack(h.tr, c.kind); return; }
	var p = mixParam(h.tr, c);
	if (p === undefined) {
		if (!active(h.st, c)) return;      // the device is off
		p = h.st.p[c.param];
	}
	if (!p) return;
	if (c.kind == "button") { setParam(p, p.value >= 0.5 ? p.min : p.max); return; }
	drag = {
		st: h.st, i: h.i, oy: h.oy, cell: c, p: p, y: y, pos: toPos(p, p.value), text: valueText(p, p.value),
		scale: c.kind == "fader" ? FADER_H - 2 * FADER_PAD : c.kind == "pan" ? PAN_W : 150,
		horiz: c.kind == "pan", x: x
	};
	dirty = 1;
}

function ondrag(x, y, but, cmd, shift) {
	if (!drag) return;
	if (!but) { drag = null; dirty = 1; return; }
	if (drag.scroll) { scrollTo(drag.s0 + (y - drag.y0) * drag.rate); return; }
	var d = drag.horiz ? x - drag.x : drag.y - y;   // the pan slider moves sideways
	drag.x = x;
	drag.y = y;
	drag.pos = clamp(drag.pos + d / (drag.scale * (shift ? 6 : 1)));
	var v = fromPos(drag.p, drag.pos);
	if (v != drag.p.value) {
		setParam(drag.p, v);
		drag.text = valueText(drag.p, v);
	}
}

function ondblclick(x, y) {
	var h = hit(x, y);
	if (!h || h.bar) return;
	if (h.head) {
		if (h.dev) {
			// a double-click on the title bar does nothing: undo the fold its first click did
			if (!h.edit && lastTitle && lastTitle.dev == h.st.dev && !lastTitle.edit)
				setFold(h.st.dev, lastTitle.before);
			return;
		}
		// the track header opens the device only when it's the track's only one
		if (cols[h.i].strips.length == 1) openEditor(h.st);
		return;
	}
	if (h.cell.kind != "knob" && h.cell.kind != "fader" && h.cell.kind != "send" && h.cell.kind != "pan") return;
	if (h.cell.kind == "knob" && !active(h.st, h.cell)) return;
	var p = mixParam(h.tr, h.cell);
	if (p === undefined) p = h.st.p[h.cell.param];
	drag = null;
	if (p && p.def !== null) setParam(p, p.def);
}

// the track parameter a MIX cell edits (null when the track has none, e.g. the master's
// sends); undefined for a device cell
function mixParam(tr, cell) {
	if (cell.kind == "fader") return tr.vol;
	if (cell.kind == "pan") return tr.pan;
	if (cell.kind == "send") return tr.sends[cell.idx] || null;
	return undefined;
}

function selectTrack(tid) {
	try {
		cursor("live_set view").set("selected_track", "id", tid);
	} catch (e) { post("PoormansConsole: select track: " + e + "\n"); }
}

function selectDevice(tid, did) {
	try {
		var v = cursor("live_set view");
		v.set("selected_track", "id", tid);
		v.call("select_device", "id", did);
		cursor("live_app view").call("show_view", "Detail/DeviceChain");
	} catch (e) { post("PoormansConsole: select device: " + e + "\n"); }
}
