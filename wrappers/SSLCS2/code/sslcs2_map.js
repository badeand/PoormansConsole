// SSLCS2 – maps the panel's live.* controls to SSL Native Channel Strip 2 parameters (via vst3host~)
// GENERATED into code/sslcs2_map.js by other/build_device.py – edit other/sslcs2_map_template.js.
//
// inlet 0 : "<varname> <value>" from a panel control (physical units, enum index or 0/1)
// inlet 1 : info outlet of vst3host~ (param / loaded / gr_supported / latency ...)
// inlet 2 : gain reduction in dB from vst3host~ (forwarded to PoormansConsole)
// inlet 3 : "init" from live.thisdevice, "editor <device id>" from [r pmc_cmd]
// outlet 0: "param <index> <0..1>" / "open" to vst3host~
// outlet 1: DYNAMICS IN state (0/1) for the GR meter's bottom LED
//
// PoormansConsole link: GR goes to the global receive "pmc_meter" as "<device id> <dB>".
// The console finds this device and its parameters through the Live API by itself.
//
// SPEC entries: a continuous parameter has a piecewise-linear taper ("table": [normalized,
// physical] breakpoints from the plug-in's own display strings, tools/vst3dump); a list
// parameter has "steps" (enum index i <-> normalized i/steps); a switch has neither.
// outLow/outHigh: that end of the dial is OUT. OUT is normalized 0, or 1 with "outNorm": 1
// (the LPF, whose OUT is the top of its range).

inlets = 4;
outlets = 2;
autowatch = 0;

var SPEC = [{"name":"Input","index":2,"table":[[0.0,-20.0],[1.0,20.0]]},{"name":"Polarity","index":3},{"name":"HPF","index":5,"table":[[0.005,20.0],[0.11,20.6],[0.2,23.8],[0.27,29.4],[0.335,38.0],[0.4,50.7],[0.47,69.8],[0.535,93.5],[0.585,116.1],[0.64,145.8],[0.7,184.6],[0.75,222.5],[0.805,270.4],[0.855,320.0],[0.9,369.9],[0.95,431.5],[1.0,500.0]],"outLow":20.0},{"name":"LPF","index":4,"table":[[0.0,3000.0],[0.065,3130.0],[0.115,3420.0],[0.17,3920.0],[0.24,4840.0],[0.3,5880.0],[0.365,7260.0],[0.425,8780.0],[0.49,10680.0],[0.55,12680.0],[0.615,15100.0],[0.67,17360.0],[0.74,20520.0],[0.8,23480.0],[0.865,26940.0],[0.925,30380.0],[0.995,34680.0]],"outHigh":22000.0,"outNorm":1},{"name":"FiltersIn","index":46},{"name":"LF_Gain","index":10,"table":[[0.0,-16.5],[1.0,16.5]]},{"name":"LF_Freq","index":9,"table":[[0.0,40.0],[0.06,42.1],[0.125,49.1],[0.185,59.8],[0.255,77.4],[0.31,95.1],[0.375,120.3],[0.43,145.3],[0.495,179.2],[0.56,217.7],[0.615,253.9],[0.675,297.2],[0.745,352.7],[0.815,413.5],[0.875,469.9],[0.94,535.4],[1.0,600.0]]},{"name":"LMF_Gain","index":12,"table":[[0.0,-20.0],[1.0,20.0]]},{"name":"LMF_Freq","index":11,"table":[[0.0,200.0],[0.025,200.0],[0.11,250.0],[0.22,360.0],[0.365,560.0],[0.47,740.0],[0.62,1040.0],[0.705,1230.0],[0.855,1600.0],[1.0,2000.0]]},{"name":"LMF_Q","index":13,"table":[[0.0,0.5],[1.0,2.5]]},{"name":"HMF_Gain","index":15,"table":[[0.0,-20.0],[1.0,20.0]]},{"name":"HMF_Freq","index":14,"table":[[0.0,600.0],[0.045,620.0],[0.12,740.0],[0.165,850.0],[0.25,1130.0],[0.305,1360.0],[0.365,1650.0],[0.42,1950.0],[0.49,2380.0],[0.55,2790.0],[0.6,3160.0],[0.67,3720.0],[0.75,4420.0],[0.83,5180.0],[0.885,5740.0],[0.935,6270.0],[1.0,7000.0]]},{"name":"HMF_Q","index":16,"table":[[0.0,0.5],[1.0,2.5]]},{"name":"HF_Gain","index":19,"table":[[0.0,-20.0],[1.0,20.0]]},{"name":"HF_Freq","index":18,"table":[[0.0,1500.0],[0.045,1580.0],[0.115,1940.0],[0.175,2430.0],[0.235,3070.0],[0.315,4140.0],[0.365,4930.0],[0.43,6090.0],[0.48,7080.0],[0.55,8600.0],[0.605,9910.0],[0.675,11710.0],[0.74,13520.0],[0.8,15300.0],[0.865,17350.0],[0.925,19350.0],[1.0,22000.0]]},{"name":"LF_Bell","index":8},{"name":"HF_Bell","index":17},{"name":"EQIn","index":6},{"name":"EQType","index":7},{"name":"DynPre","index":34},{"name":"Ratio","index":23,"table":[[0.0,1.0],[0.11,1.0],[0.21,1.4],[0.3,2.5],[0.365,4.0],[0.43,6.3],[0.475,8.5],[0.54,12.7],[0.595,17.4],[0.62,19.9],[0.625,21.0],[0.63,21.0],[0.635,22.0],[0.64,22.0],[0.645,23.0],[0.65,23.0],[0.66,25.0],[0.665,25.0],[0.67,26.0],[0.675,26.0],[0.685,28.0],[0.69,28.0],[0.705,31.0],[0.71,31.0],[0.725,34.0],[0.73,34.0],[0.75,38.0],[0.755,38.0],[0.85,57.0],[0.855,59.0],[0.875,63.0],[0.88,65.0],[0.895,68.0],[0.9,70.0],[0.91,72.0],[0.915,74.0],[0.92,75.0],[0.925,77.0],[0.93,78.0],[0.935,80.0],[0.945,82.0],[0.95,84.0],[0.955,85.0],[0.965,89.0],[0.97,90.0],[0.975,92.0],[0.98,93.0],[0.99,97.0],[0.995,98.0],[1.0,100.0]]},{"name":"CompThresh","index":24,"table":[[0.0,-20.0],[1.0,10.0]]},{"name":"CompRel","index":25,"table":[[0.0,0.1],[0.07,0.11],[0.12,0.14],[0.18,0.2],[0.265,0.33],[0.33,0.47],[0.38,0.6],[0.46,0.85],[0.5,1.0],[0.51,1.0],[0.515,1.1],[0.535,1.1],[0.54,1.2],[0.56,1.2],[0.565,1.3],[0.58,1.3],[0.585,1.4],[0.605,1.4],[0.61,1.5],[0.625,1.5],[0.63,1.6],[0.645,1.6],[0.65,1.7],[0.665,1.7],[0.67,1.8],[0.68,1.8],[0.685,1.9],[0.7,1.9],[0.705,2.0],[0.72,2.0],[0.725,2.1],[0.735,2.1],[0.74,2.2],[0.75,2.2],[0.755,2.3],[0.77,2.3],[0.775,2.4],[0.785,2.4],[0.79,2.5],[0.8,2.5],[0.805,2.6],[0.815,2.6],[0.82,2.7],[0.83,2.7],[0.835,2.8],[0.845,2.8],[0.85,2.9],[0.86,2.9],[0.865,3.0],[0.875,3.0],[0.88,3.1],[0.89,3.1],[0.895,3.2],[0.9,3.2],[0.905,3.3],[0.915,3.3],[0.92,3.4],[0.93,3.4],[0.935,3.5],[0.94,3.5],[0.945,3.6],[0.955,3.6],[0.96,3.7],[0.965,3.7],[0.97,3.8],[0.98,3.8],[0.985,3.9],[0.99,3.9],[0.995,4.0],[1.0,4.0]]},{"name":"CompMix","index":26,"table":[[0.0,0.0],[1.0,100.0]]},{"name":"GateRange","index":31,"table":[[0.0,0.0],[1.0,40.0]]},{"name":"GateThresh","index":30,"table":[[0.0,-30.0],[1.0,10.0]]},{"name":"GateRel","index":32,"table":[[0.0,0.1],[0.07,0.11],[0.12,0.14],[0.18,0.2],[0.265,0.33],[0.33,0.47],[0.38,0.6],[0.46,0.85],[0.5,1.0],[0.51,1.0],[0.515,1.1],[0.535,1.1],[0.54,1.2],[0.56,1.2],[0.565,1.3],[0.58,1.3],[0.585,1.4],[0.605,1.4],[0.61,1.5],[0.625,1.5],[0.63,1.6],[0.645,1.6],[0.65,1.7],[0.665,1.7],[0.67,1.8],[0.68,1.8],[0.685,1.9],[0.7,1.9],[0.705,2.0],[0.72,2.0],[0.725,2.1],[0.735,2.1],[0.74,2.2],[0.75,2.2],[0.755,2.3],[0.77,2.3],[0.775,2.4],[0.785,2.4],[0.79,2.5],[0.8,2.5],[0.805,2.6],[0.815,2.6],[0.82,2.7],[0.83,2.7],[0.835,2.8],[0.845,2.8],[0.85,2.9],[0.86,2.9],[0.865,3.0],[0.875,3.0],[0.88,3.1],[0.89,3.1],[0.895,3.2],[0.9,3.2],[0.905,3.3],[0.915,3.3],[0.92,3.4],[0.93,3.4],[0.935,3.5],[0.94,3.5],[0.945,3.6],[0.955,3.6],[0.96,3.7],[0.965,3.7],[0.97,3.8],[0.98,3.8],[0.985,3.9],[0.99,3.9],[0.995,4.0],[1.0,4.0]]},{"name":"GateHold","index":29,"table":[[0.0,0.0],[0.25,1.0],[0.26,1.0],[0.265,1.1],[0.285,1.1],[0.29,1.2],[0.31,1.2],[0.315,1.3],[0.335,1.3],[0.34,1.4],[0.36,1.4],[0.365,1.5],[0.385,1.5],[0.39,1.6],[0.41,1.6],[0.415,1.7],[0.435,1.7],[0.44,1.8],[0.46,1.8],[0.465,1.9],[0.485,1.9],[0.49,2.0],[0.51,2.0],[0.515,2.1],[0.535,2.1],[0.54,2.2],[0.56,2.2],[0.565,2.3],[0.585,2.3],[0.59,2.4],[0.61,2.4],[0.615,2.5],[0.635,2.5],[0.64,2.6],[0.66,2.6],[0.665,2.7],[0.685,2.7],[0.69,2.8],[0.71,2.8],[0.715,2.9],[0.735,2.9],[0.74,3.0],[0.76,3.0],[0.765,3.1],[0.785,3.1],[0.79,3.2],[0.81,3.2],[0.815,3.3],[0.835,3.3],[0.84,3.4],[0.86,3.4],[0.865,3.5],[0.885,3.5],[0.89,3.6],[0.91,3.6],[0.915,3.7],[0.935,3.7],[0.94,3.8],[0.96,3.8],[0.965,3.9],[0.985,3.9],[0.99,4.0],[1.0,4.0]]},{"name":"DynIn","index":20},{"name":"CompFast","index":22},{"name":"CompPeak","index":21},{"name":"AutoMakeup","index":49},{"name":"GateExp","index":27},{"name":"GateFast","index":28},{"name":"Output","index":39,"table":[[0.0,-20.0],[1.0,20.0]]}];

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
	if (s.outLow !== undefined && p <= s.outLow) return 0;
	if (s.outHigh !== undefined && p >= s.outHigh) return s.outNorm || 0;   // OUT: LPF's top end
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
	if (n < t[0][0]) {                               // below the first numeric value = OUT
		if (s.outLow !== undefined) return s.outLow;
		if (s.outHigh !== undefined) return s.outHigh;
		return t[0][1];
	}
	if (s.outNorm && n > t[t.length - 1][0]) return s.outHigh;   // above the last value = OUT
	if (n >= t[t.length - 1][0]) return t[t.length - 1][1];
	for (var i = 0; i < t.length - 1; i++)
		if (n >= t[i][0] && n <= t[i + 1][0])
			return t[i][1] + (t[i + 1][1] - t[i][1]) * (n - t[i][0]) / (t[i + 1][0] - t[i][0]);
	return t[0][1];
}

// panel value <-> physical (only the reversed threshold dial is an enum)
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
	if (s.name == "DynIn") outlet(1, panelValue ? 1 : 0);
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
	var s = byIndex[index];
	if (!s) return;
	if (lastSent[index] && now() - lastSent[index] < GUARD_MS) return;   // our own echo
	var pv = physToPanel(s, normToPhys(s, norm));
	if (!s.table && !s.steps) pv = norm >= 0.5 ? 1 : 0;
	var o = this.patcher.getnamed(s.name);
	if (o) o.message("set", pv);
	if (s.name == "DynIn") outlet(1, pv);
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
		status("SSL CS 2");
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

// "editor <id>" on pmc_cmd: open the editor of the addressed strip
function editor(id) {
	if (devId && Number(id) == devId && loaded) outlet(0, "open");
}
