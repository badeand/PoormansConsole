// SSL4KGStrip – maps the panel's live.* controls to SSL 4K G parameters (via vst3host~)
// GENERATED into code/ssl_map.js by other/build_device.py – edit other/ssl_map_template.js.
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
// Each plug-in parameter is a piecewise-linear taper; SPEC holds [normalized, physical]
// breakpoints taken from the plug-in's own display strings (tools/vst3dump).

inlets = 4;
outlets = 2;
autowatch = 0;

var SPEC = [{"name":"Input","index":6,"table":[[0.0,-20.0],[1.0,20.0]]},{"name":"Mic","index":10,"table":[[0.0,0.0],[1.0,50.0]]},{"name":"Polarity","index":11},{"name":"Pre","index":9},{"name":"HPF","index":20,"table":[[0.01,10.1],[0.2,20.0],[0.5,120.0],[0.65,200.0],[0.8,300.0],[1.0,350.0]],"outLow":10.1},{"name":"LPF","index":21,"table":[[0.01,34500.0],[0.2,12000.0],[0.35,8000.0],[0.5,5000.0],[0.65,4000.0],[0.81,3470.0],[1.0,3000.0]],"outHigh":22000.0},{"name":"FiltersIn","index":19},{"name":"LF_Gain","index":25,"table":[[0.0,-18.0],[1.0,18.0]]},{"name":"LF_Freq","index":24,"table":[[0.0,30.0],[0.2,50.0],[0.35,100.0],[0.8,400.0],[1.0,450.0]]},{"name":"LMF_Gain","index":29,"table":[[0.0,-22.0],[1.0,22.0]]},{"name":"LMF_Freq","index":28,"table":[[0.0,200.0],[0.2,300.0],[0.35,800.0],[0.5,1000.0],[0.79,1970.0],[1.0,2500.0]]},{"name":"LMF_Q","index":30,"table":[[0.0,3.0],[0.29,2.03],[0.47,1.57],[0.695,1.01],[1.0,0.5]]},{"name":"HMF_Gain","index":33,"table":[[0.0,-22.0],[1.0,22.0]]},{"name":"HMF_Freq","index":32,"table":[[0.0,600.0],[0.2,800.0],[0.35,1500.0],[0.8,6000.0],[1.0,7000.0]]},{"name":"HMF_Q","index":34,"table":[[0.0,3.0],[0.29,2.03],[0.47,1.57],[0.695,1.01],[1.0,0.5]]},{"name":"HF_Gain","index":36,"table":[[0.0,-20.0],[1.0,20.0]]},{"name":"HF_Freq","index":35,"table":[[0.0,1500.0],[0.2,2000.0],[0.5,8000.0],[0.65,10000.0],[0.8,14000.0],[1.0,16000.0]]},{"name":"LF_Bell","index":26},{"name":"HF_Bell","index":37},{"name":"EQIn","index":22},{"name":"EQType","index":23},{"name":"DynPre","index":5},{"name":"Ratio","index":39,"table":[[0.0,1.0],[0.205,2.0],[0.36,3.1],[0.495,4.9],[0.65,8.0],[0.8,20.0],[1.0,40.0]]},{"name":"CompThresh","index":40,"table":[[0.0,10.0],[0.19,5.3],[0.79,-14.7],[1.0,-20.0]],"enumStart":10.0,"enumStep":-0.5,"enumMax":60},{"name":"CompRel","index":41,"table":[[0.0,0.1],[0.21,0.15],[0.35,0.2],[0.5,0.4],[0.65,1.0],[0.8,2.0],[1.0,4.0]]},{"name":"CompMix","index":42,"table":[[0.0,0.0],[1.0,100.0]]},{"name":"GateRange","index":46,"table":[[0.0,0.0],[0.2,5.0],[0.35,10.0],[0.65,30.0],[0.81,35.3],[1.0,40.0]]},{"name":"GateThresh","index":47,"table":[[0.0,-30.0],[0.2,-25.0],[0.35,-20.0],[0.645,-4.3],[0.8,5.0],[1.0,10.0]]},{"name":"GateRel","index":48,"table":[[0.0,0.1],[0.21,0.15],[0.35,0.2],[0.5,0.4],[0.65,1.0],[0.8,2.0],[1.0,4.0]]},{"name":"DynIn","index":38},{"name":"CompFast","index":43},{"name":"AutoMakeup","index":44},{"name":"GateExp","index":50},{"name":"GateFast","index":49},{"name":"Output","index":14,"table":[[0.0,-20.0],[1.0,20.0]]},{"name":"Analog","index":13}];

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
	var t = s.table;
	if (!t) return p ? 1 : 0;                       // switch
	if (s.outLow !== undefined && p <= s.outLow) return 0;
	if (s.outHigh !== undefined && p >= s.outHigh) return 0;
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
	var t = s.table;
	if (!t) return n >= 0.5 ? 1 : 0;
	if (n < t[0][0]) {                               // below the first numeric value = OUT
		if (s.outLow !== undefined) return s.outLow;
		if (s.outHigh !== undefined) return s.outHigh;
		return t[0][1];
	}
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
	if (!s.table) pv = norm >= 0.5 ? 1 : 0;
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
		status("SSL 4K G");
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

// "editor <id>" on pmc_cmd: open the SSL editor of the addressed strip
function editor(id) {
	if (devId && Number(id) == devId && loaded) outlet(0, "open");
}
