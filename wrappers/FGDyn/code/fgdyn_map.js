// FGDyn – maps the panel's live.* controls to VM FG-Dynamics parameters (via vst3host~)
// GENERATED into code/fgdyn_map.js by other/build_device.py – edit other/fgdyn_map_template.js.
//
// inlet 0 : "<varname> <value>" from a panel control (physical units, enum index or 0/1)
// inlet 1 : info outlet of vst3host~ (param / loaded / gr_supported / latency ...)
// inlet 2 : gain reduction in dB from vst3host~ (forwarded to PoormansConsole)
// inlet 3 : "init" from live.thisdevice, "editor <device id>" from [r pmc_cmd]
// outlet 0: "param <index> <0..1>" / "open" to vst3host~
// outlet 1: IN state (0/1, the plug-in's Bypass inverted) for the GR meter's bottom LED
//
// PoormansConsole link: GR goes to the global receive "pmc_meter" as "<device id> <dB>".
// The console finds this device and its parameters through the Live API by itself.
//
// SPEC entries: a continuous parameter has a piecewise-linear taper ("table": [normalized,
// physical] breakpoints from the plug-in's own display strings, tools/vst3dump); a list
// parameter has "steps" (enum index i <-> normalized i/steps); a switch has neither.

inlets = 4;
outlets = 2;
autowatch = 0;

var SPEC = [{"name":"CompThresh","index":3,"table":[[0.0,4.0],[0.07,2.93],[0.165,0.86],[0.27,-1.82],[0.395,-5.38],[0.545,-10.0],[0.675,-14.3],[0.81,-19.0],[1.0,-26.0]],"enumStart":4.0,"enumStep":-0.5,"enumMax":60},{"name":"CompRatio","index":2,"table":[[0.0,1.0],[0.28,1.27],[0.36,1.87],[0.42,2.78],[0.485,4.47],[0.54,6.71],[0.585,9.27],[0.64,13.5],[0.675,17.0],[0.705,20.6],[0.75,27.1],[0.78,32.3],[0.8,36.2],[0.825,41.6],[0.845,46.4],[0.86,50.2],[0.885,57.2],[0.895,60.2],[0.925,70.0],[0.94,75.3],[0.965,84.9],[0.985,93.3],[1.0,100.0]]},{"name":"CompRel","index":6,"table":[[0.0,0.1],[0.13,0.1],[0.215,0.12],[0.3,0.17],[0.35,0.22],[0.395,0.28],[0.46,0.4],[0.53,0.58],[0.575,0.73],[0.63,0.95],[0.69,1.25],[0.745,1.58],[0.8,1.97],[0.83,2.21],[0.875,2.61],[0.915,3.01],[0.955,3.45],[1.0,4.0]]},{"name":"CompKnee","index":1},{"name":"CompLin","index":4},{"name":"CompFast","index":5},{"name":"GateThresh","index":8,"table":[[0.0,-30.0],[0.005,-28.8],[0.015,-27.6],[0.025,-26.6],[0.04,-25.3],[0.07,-23.2],[0.11,-20.8],[0.14,-19.2],[0.2,-16.3],[0.26,-13.7],[0.345,-10.3],[0.45,-6.53],[0.555,-3.0],[0.755,3.16],[0.89,7.01],[1.0,10.0]]},{"name":"GateRange","index":7,"table":[[0.0,0.0],[1.0,40.0]]},{"name":"GateRel","index":11,"table":[[0.0,0.1],[0.13,0.1],[0.215,0.12],[0.3,0.17],[0.35,0.22],[0.395,0.28],[0.46,0.4],[0.53,0.58],[0.575,0.73],[0.63,0.95],[0.69,1.25],[0.745,1.58],[0.8,1.97],[0.83,2.21],[0.875,2.61],[0.915,3.01],[0.955,3.45],[1.0,4.0]]},{"name":"GateExp","index":9},{"name":"GateFast","index":10},{"name":"Mix","index":12,"table":[[0.0,0.0],[1.0,100.0]]},{"name":"OutGain","index":14,"table":[[0.0,-24.0],[1.0,24.0]]},{"name":"Link","index":13}];

var BYPASS = 0;        // plug-in index of Bypass (not on the panel; drives the IN LED)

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

// panel value <-> physical (only the reversed Comp Threshold dial is an enum: index <-> dB)
function panelToPhys(s, v) { return s.enumStart !== undefined ? s.enumStart + s.enumStep * v : v; }
function physToPanel(s, p) {
	if (s.enumStart === undefined) return p;
	var i = Math.round((p - s.enumStart) / s.enumStep);
	return Math.max(0, Math.min(s.enumMax, i));
}

// --- sending -----------------------------------------------------------
function send(s, panelValue) {
	var n = physToNorm(s, panelToPhys(s, panelValue));
	n = Math.max(0, Math.min(1, n));
	lastSent[s.index] = now();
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
	if (index == BYPASS) {
		outlet(1, norm >= 0.5 ? 0 : 1);
		return;
	}
	var s = byIndex[index];
	if (!s) return;
	if (lastSent[index] && now() - lastSent[index] < GUARD_MS) return;   // our own echo
	var o = this.patcher.getnamed(s.name);
	if (o) o.message("set", physToPanel(s, normToPhys(s, norm)));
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
		status("FG-DYN");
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

// "editor <id>" on pmc_cmd: open the FG-Dynamics editor of the addressed strip
function editor(id) {
	if (devId && Number(id) == devId && loaded) outlet(0, "open");
}
