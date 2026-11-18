// VTC – maps the panel's live.* controls to the Virtual Tube Collection (via vst3host~) and
// swaps the hosted plug-in when the Tube Model selector changes.
// GENERATED into code/vtc_map.js by other/build_device.py – edit other/vtc_map_template.js.
//
// inlet 0 : "<varname> <value>" from a panel control (physical units, enum index or 0/1)
// inlet 1 : info outlet of vst3host~ (param / loaded / latency ...)
// inlet 2 : gain reduction from vst3host~ (ignored: these plug-ins report 0 dB)
// inlet 3 : "init" from live.thisdevice, "editor <device id>" from [r pmc_cmd]
// outlet 0: "plug <path>" / "param <index> <0..1>" / "open" to vst3host~
//
// The three plug-ins have identical parameters. On a switch the panel's values, which are Live
// parameters, are sent to the new plug-in, and so is Bypass, which only the editor can change.
//
// vst3host~ starts empty. "init" arrives once Live has restored the parameters, so the saved
// model is the first one loaded and the saved state blob goes to the plug-in that wrote it.

inlets = 4;
outlets = 2;
autowatch = 0;

/*SPEC*/

var BYPASS = 0;        // plug-in index of Bypass (not on the panel)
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
	if (p <= t[0][1]) return t[0][0];
	if (p >= t[t.length - 1][1]) return t[t.length - 1][0];
	for (var i = 0; i < t.length - 1; i++) {
		var a = t[i][1], b = t[i + 1][1];
		if (p >= a && p <= b && a != b)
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
	var i;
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
}

function loadWanted() {
	if (wanted == current) return;
	current = wanted;
	loaded = 0;
	status("loading " + MODELS[current].label);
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
		status(MODELS[current].label);
		pushAll();
		break;
	}
}

function msg_float(v) {}
function msg_int(v) {}

// --- PoormansConsole link ----------------------------------------------
var devId = 0;          // this device's Live API id (session-only; re-read every 2 s)
var idTask = null;
var thisDev = null;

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

// "editor <id>" on pmc_cmd: open the editor of the addressed strip
function editor(id) {
	if (devId && Number(id) == devId && loaded) outlet(0, "open");
}
