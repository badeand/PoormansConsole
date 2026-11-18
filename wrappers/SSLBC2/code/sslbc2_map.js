// SSLBC2 – maps the panel's live.* controls to SSL Native Bus Compressor 2 parameters (via vst3host~)
// GENERATED into code/sslbc2_map.js by other/build_device.py – edit other/sslbc2_map_template.js.
//
// inlet 0 : "<varname> <value>" from a panel control (physical units, enum index or 0/1)
// inlet 1 : info outlet of vst3host~ (param / loaded / gr_supported / latency ...)
// inlet 2 : gain reduction in dB from vst3host~ (forwarded to PoormansConsole)
// inlet 3 : "init" from live.thisdevice, "editor <device id>" from [r pmc_cmd]
// outlet 0: "param <index> <0..1>" / "open" to vst3host~
// outlet 1: IN state (0/1, the plug-in's Comp Bypass inverted) for the meter's lamp
//
// PoormansConsole link: GR goes to the global receive "pmc_meter" as "<device id> <dB>".
// The console finds this device and its parameters through the Live API by itself.
//
// SPEC entries: a continuous parameter has a piecewise-linear taper ("table": [normalized,
// physical] breakpoints from the plug-in's own display strings, tools/vst3dump); a list
// parameter has "steps" (enum index i <-> normalized i/steps); a switch has neither, and
// "invert" flips it. "outLow": the dial's lowest value is the plug-in's OFF (normalized 0).

inlets = 4;
outlets = 2;
autowatch = 0;

var SPEC = [{"name":"Thresh","index":2,"table":[[0.0,-20.0],[1.0,20.0]]},{"name":"Makeup","index":3,"table":[[0.0,-5.0],[1.0,15.0]]},{"name":"Attack","index":4,"steps":6},{"name":"Release","index":5,"steps":6},{"name":"Ratio","index":6,"steps":6},{"name":"ScHpf","index":7,"table":[[0.005,20.8],[1.0,185.0]],"outLow":20.0},{"name":"Mix","index":8,"table":[[0.0,0.0],[1.0,100.0]]},{"name":"CompIn","index":10,"invert":1}];

var BYPASS = 10;       // plug-in index of Comp Bypass (the panel's IN, inverted)

var byIndex = {};      // plug-in index -> spec
var byName = {};       // varname -> spec
var lastSent = {};     // plug-in index -> time we last sent it (feedback guard)
var loaded = 0;
var GUARD_MS = 300;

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
	if (!t) return (p ? 1 : 0) == (s.invert ? 1 : 0) ? 0 : 1;   // switch
	if (s.outLow !== undefined && p <= s.outLow) return 0;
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
	if (!t) return (n >= 0.5 ? 1 : 0) == (s.invert ? 1 : 0) ? 0 : 1;
	if (n < t[0][0] && s.outLow !== undefined) return s.outLow;
	if (n <= t[0][0]) return t[0][1];
	if (n >= t[t.length - 1][0]) return t[t.length - 1][1];
	for (var i = 0; i < t.length - 1; i++)
		if (n >= t[i][0] && n <= t[i + 1][0])
			return t[i][1] + (t[i + 1][1] - t[i][1]) * (n - t[i][0]) / (t[i + 1][0] - t[i][0]);
	return t[0][1];
}

// --- sending -----------------------------------------------------------
function send(s, panelValue) {
	var n = physToNorm(s, panelValue);
	n = Math.max(0, Math.min(1, n));
	lastSent[s.index] = now();
	if (s.index == BYPASS) outlet(1, n >= 0.5 ? 0 : 1);
	if (loaded) outlet(0, "param", s.index, n);
}

function pushAll() {
	for (var i = 0; i < SPEC.length; i++) {
		var o = this.patcher.getnamed(SPEC[i].name);
		if (!o) continue;
		var v = o.getvalueof();
		if (v !== undefined && v !== null) send(SPEC[i], Number(v.length !== undefined ? v[0] : v));
	}
}

// --- receiving ---------------------------------------------------------
function fromPlugin(index, norm) {
	if (index == BYPASS) outlet(1, norm >= 0.5 ? 0 : 1);
	var s = byIndex[index];
	if (!s) return;
	if (lastSent[index] && now() - lastSent[index] < GUARD_MS) return;   // our own echo
	var o = this.patcher.getnamed(s.name);
	if (o) o.message("set", normToPhys(s, norm));
}

function status(txt) {
	var o = this.patcher.getnamed("status");
	if (o) o.message("set", txt);
}

function anything() {
	var a = arrayfromargs(arguments);
	if (inlet == 0) {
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
		status("BUS COMP 2");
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
var lastGr = 999, lastGrTime = 0;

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

// "editor <id>" on pmc_cmd: open the plug-in editor of the addressed strip
function editor(id) {
	if (devId && Number(id) == devId && loaded) outlet(0, "open");
}
