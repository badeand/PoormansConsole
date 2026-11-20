// FG116 – maps the panel's live.* controls to the FG-116 Blue Series (via vst3host~) and
// swaps the hosted plug-in, VM FG-116 Vintage or Modern, when the FET Model selector changes.
// GENERATED into code/fg116_map.js by other/build_device.py – edit other/fg116_map_template.js.
//
// inlet 0 : "<varname> <value>" from a panel control (physical units, enum index or 0/1)
// inlet 1 : info outlet of vst3host~ (param / loaded / gr_supported / latency ...)
// inlet 2 : gain reduction in dB from vst3host~ (forwarded to PoormansConsole)
// inlet 3 : "init" from live.thisdevice, "editor <device id>" from [r pmc_cmd]
// outlet 0: "plug <path>" / "param <index> <0..1>" / "open" to vst3host~
// outlet 1: IN state (0/1, the plug-in's Bypass inverted) for the GR meter's bottom LED
//
// The two plug-ins have identical parameters. On a switch the panel's values, which are Live
// parameters, are sent to the new plug-in, and so is Bypass, which only the editor can change.
//
// vst3host~ starts empty. "init" arrives once Live has restored the parameters, so the saved
// model is the first one loaded and the saved state blob goes to the plug-in that wrote it.
//
// PoormansConsole link: GR goes to the global receive "pmc_meter" as "<device id> <dB>".
//
// SPEC entries: a continuous parameter has a piecewise-linear taper ("table": [normalized,
// physical] breakpoints from the plug-in's own display strings, tools/vst3dump); a list
// parameter has "steps" (enum index i <-> normalized i/steps); a switch has neither.

inlets = 4;
outlets = 2;
autowatch = 0;

var SPEC = [{"name":"Input","index":1,"table":[[0.0,-60.0],[0.25,-36.0],[1.0,0.0]]},{"name":"Output","index":2,"table":[[0.0,-60.0],[0.25,-36.0],[1.0,0.0]]},{"name":"Ratio","index":3,"steps":3},{"name":"Attack","index":4,"table":[[0.0,1.0],[1.0,7.0]]},{"name":"Release","index":5,"table":[[0.0,1.0],[1.0,7.0]]},{"name":"Mix","index":9,"table":[[0.0,0.0],[1.0,100.0]]},{"name":"Comp","index":6},{"name":"Circuit","index":7},{"name":"SCHP","index":8},{"name":"InGain","index":11,"table":[[0.0,-24.0],[1.0,24.0]]},{"name":"OutGain","index":12,"table":[[0.0,-24.0],[1.0,24.0]]}];
var MODELS = [{"label":"Vintage","path":"/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-116 Vintage.vst3","bg":[0.7411764705882353,0.7333333333333333,0.7215686274509804,1.0],"section":[0.6941176470588235,0.6862745098039216,0.6745098039215687,1.0],"border":[0.5450980392156862,0.5372549019607843,0.5254901960784314,1.0],"text":[0.10980392156862745,0.10980392156862745,0.11372549019607843,1.0],"dim":[0.24313725490196078,0.24313725490196078,0.25098039215686274,1.0],"tick":[0.10980392156862745,0.10980392156862745,0.11372549019607843,0.85],"caps":{"Input":[0.9019607843137255,0.8941176470588236,0.8627450980392157,1.0],"Output":[0.9019607843137255,0.8941176470588236,0.8627450980392157,1.0],"Ratio":[0.9019607843137255,0.8941176470588236,0.8627450980392157,1.0],"Attack":[0.9019607843137255,0.8941176470588236,0.8627450980392157,1.0],"Release":[0.9019607843137255,0.8941176470588236,0.8627450980392157,1.0],"Mix":[0.9019607843137255,0.8941176470588236,0.8627450980392157,1.0],"InGain":[0.9019607843137255,0.8941176470588236,0.8627450980392157,1.0],"OutGain":[0.9019607843137255,0.8941176470588236,0.8627450980392157,1.0]}},{"label":"Modern","path":"/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-116 Modern.vst3","bg":[0.24705882352941178,0.4549019607843137,0.6274509803921569,1.0],"section":[0.2196078431372549,0.4117647058823529,0.5764705882352941,1.0],"border":[0.1568627450980392,0.3333333333333333,0.48627450980392156,1.0],"text":[0.9490196078431372,0.9607843137254902,0.9725490196078431,1.0],"dim":[0.8117647058823529,0.8627450980392157,0.9098039215686274,1.0],"tick":[0.9490196078431372,0.9607843137254902,0.9725490196078431,0.85],"caps":{"Input":[0.11372549019607843,0.11372549019607843,0.12156862745098039,1.0],"Output":[0.11372549019607843,0.11372549019607843,0.12156862745098039,1.0],"Ratio":[0.11372549019607843,0.11372549019607843,0.12156862745098039,1.0],"Attack":[0.11372549019607843,0.11372549019607843,0.12156862745098039,1.0],"Release":[0.11372549019607843,0.11372549019607843,0.12156862745098039,1.0],"Mix":[0.11372549019607843,0.11372549019607843,0.12156862745098039,1.0],"InGain":[0.11372549019607843,0.11372549019607843,0.12156862745098039,1.0],"OutGain":[0.11372549019607843,0.11372549019607843,0.12156862745098039,1.0]}}];
var THEME = {"bg":"fg116Bg","sections":["fg116Section0","fg116Section1","fg116Section2"],"text":["fg116Text0","fg116Text1","fg116Text2","status","fg116Text4","fg116Text5","fg116Text6"],"dim":["fg116Text7","fg116Text8","fg116Text9","fg116Text10","fg116Text11","fg116Text12"],"dials":["Attack","InGain","Input","Mix","OutGain","Output","Ratio","Release"],"meter":"grmeter"};

var BYPASS = 0;        // plug-in index of Bypass (not on the panel; drives the IN LED)
var GUARD_MS = 300;    // ignore the plug-in's echo of what we just sent
var SWITCH_MS = 150;   // a knob dragged across models only loads the one it stops on

var P = this.patcher;
var byIndex = {};      // plug-in index -> spec
var byName = {};       // varname -> spec
var lastSent = {};     // plug-in index -> time we last sent it (feedback guard)
var bypass = null;     // last known Bypass value (0..1), carried across a switch
var loaded = 0;        // a plug-in is loaded and takes parameters
var started = 0;       // "init" has arrived
var wanted = 0;        // model the selector is on
var current = -1;      // model last sent to vst3host~

(function () {
	for (var i = 0; i < SPEC.length; i++) {
		byIndex[SPEC[i].index] = SPEC[i];
		byName[SPEC[i].name] = SPEC[i];
	}
})();

function now() { return new Date().getTime(); }

// --- tables ------------------------------------------------------------
function physToNorm(s, p) {
	if (s.steps) return Math.max(0, Math.min(s.steps, Math.round(p))) / s.steps;
	var t = s.table;
	if (!t) return p ? 1 : 0;                       // switch
	var inc = t[t.length - 1][1] > t[0][1];
	var lo = inc ? t[0][1] : t[t.length - 1][1];
	var hi = inc ? t[t.length - 1][1] : t[0][1];
	if (p <= lo) return inc ? t[0][0] : t[t.length - 1][0];
	if (p >= hi) return inc ? t[t.length - 1][0] : t[0][0];
	for (var i = 0; i < t.length - 1; i++) {
		var a = t[i][1], b = t[i + 1][1];
		if ((p - a) * (p - b) <= 0 && a != b)
			return t[i][0] + (t[i + 1][0] - t[i][0]) * (p - a) / (b - a);
	}
	return t[0][0];
}

function normToPhys(s, n) {
	if (s.steps) return Math.round(n * s.steps);
	var t = s.table;
	if (!t) return n >= 0.5 ? 1 : 0;
	if (n <= t[0][0]) return t[0][1];
	if (n >= t[t.length - 1][0]) return t[t.length - 1][1];
	for (var i = 0; i < t.length - 1; i++)
		if (n >= t[i][0] && n <= t[i + 1][0])
			return t[i][1] + (t[i + 1][1] - t[i][1]) * (n - t[i][0]) / (t[i + 1][0] - t[i][0]);
	return t[0][1];
}

// --- sending -----------------------------------------------------------
function send(s, panelValue) {
	var n = Math.max(0, Math.min(1, physToNorm(s, panelValue)));
	lastSent[s.index] = now();
	if (loaded) outlet(0, "param", s.index, n);
}

function panelValue(name) {
	var o = P.getnamed(name);
	if (!o) return null;
	var v = o.getvalueof();
	if (v === undefined || v === null) return null;
	return Number(v.length !== undefined ? v[0] : v);
}

function pushAll() {
	for (var i = 0; i < SPEC.length; i++) {
		var v = panelValue(SPEC[i].name);
		if (v !== null) send(SPEC[i], v);
	}
	if (bypass !== null) outlet(0, "param", BYPASS, bypass);
}

// --- receiving ---------------------------------------------------------
function fromPlugin(index, norm) {
	if (index == BYPASS) {
		bypass = norm;
		outlet(1, norm >= 0.5 ? 0 : 1);
		return;
	}
	if (!loaded) return;                            // mid-load: Live's stored values win
	var s = byIndex[index];
	if (!s) return;
	if (lastSent[index] && now() - lastSent[index] < GUARD_MS) return;   // our own echo
	var o = P.getnamed(s.name);
	if (o) o.message("set", normToPhys(s, norm));
}

function status(txt) {
	var o = P.getnamed("status");
	if (o) o.message("set", txt);
}

// --- model switching ---------------------------------------------------
function color(name, attr, c) {
	var o = P.getnamed(name);
	if (o) o.message(attr, c[0], c[1], c[2], c[3]);
}

function applyTheme(m) {
	var i, o;
	color(THEME.bg, "bgcolor", m.bg);
	for (i = 0; i < THEME.sections.length; i++) {
		color(THEME.sections[i], "bgcolor", m.section);
		color(THEME.sections[i], "bordercolor", m.border);
	}
	for (i = 0; i < THEME.text.length; i++) color(THEME.text[i], "textcolor", m.text);
	for (i = 0; i < THEME.dim.length; i++) color(THEME.dim[i], "textcolor", m.dim);
	for (i = 0; i < THEME.dials.length; i++) {
		color(THEME.dials[i], "activedialcolor", m.caps[THEME.dials[i]]);
		color(THEME.dials[i], "tricolor", m.tick);
	}
	o = P.getnamed(THEME.meter);                    // GR meter numbers and captions
	if (o) o.message("ink", m.text[0], m.text[1], m.text[2]);
}

function loadWanted() {
	if (wanted == current) return;
	current = wanted;
	loaded = 0;
	status("loading FG-116 " + MODELS[current].label);
	outlet(0, "plug", MODELS[current].path);
}

var switchTask = new Task(loadWanted, this);

function selectModel(v) {
	var m = Math.max(0, Math.min(MODELS.length - 1, Math.round(v)));
	if (m != wanted) {
		wanted = m;
		applyTheme(MODELS[m]);
	}
	if (!started) return;
	switchTask.cancel();
	switchTask.schedule(SWITCH_MS);
}

function anything() {
	var a = arrayfromargs(arguments);
	if (inlet == 0) {
		if (messagename == "Model") {
			if (a.length) selectModel(Number(a[0]));
			return;
		}
		var s = byName[messagename];
		if (s && a.length) send(s, Number(a[0]));
		return;
	}
	switch (messagename) {
	case "param":
		if (a.length >= 2) fromPlugin(a[0], a[1]);
		break;
	case "loaded":
		loaded = 1;
		status("FG-116 " + MODELS[current].label);
		pushAll();
		break;
	case "gr_supported":
		if (!a[0]) status("no GR data");
		break;
	}
}

// --- PoormansConsole link ----------------------------------------------
var devId = 0;          // this device's Live API id (session-only; re-read every 2 s)
var idTask = null;
var thisDev = null;
var lastGr = 999, lastGrTime = 0;

function refreshId() {
	try {
		// one object for the session: a LiveAPI left to the garbage collector can crash Live (#7)
		if (!thisDev) thisDev = new LiveAPI("this_device");
		else thisDev.goto("this_device");
		var id = Number(thisDev.id);
		if (id > 0) devId = id;
	} catch (e) {}
}

function init() {
	refreshId();
	if (!idTask) {
		idTask = new Task(refreshId, this);
		idTask.interval = 2000;
		idTask.repeat();
	}
	var v = panelValue("Model");
	wanted = Math.max(0, Math.min(MODELS.length - 1, Math.round(v === null ? 0 : v)));
	started = 1;
	applyTheme(MODELS[wanted]);
	loadWanted();
}

// GR from vst3host~: only send changes, plus a refresh every second for late listeners
function msg_float(v) {
	if (inlet != 2 || !devId) return;
	var t = now();
	if (Math.abs(v - lastGr) < 0.05 && t - lastGrTime < 1000) return;
	lastGr = v;
	lastGrTime = t;
	messnamed("pmc_meter", devId, v);
}
function msg_int(v) { msg_float(v); }

// "editor <id>" on pmc_cmd: open the editor of the addressed strip
function editor(id) {
	if (devId && Number(id) == devId && loaded) outlet(0, "open");
}
