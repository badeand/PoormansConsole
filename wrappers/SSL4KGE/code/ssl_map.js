// SSL4KGE – maps the panel's live.* controls to SSL 4K G or SSL 4K E parameters (via vst3host~)
// and swaps the hosted plug-in when the SSL Model selector changes.
// GENERATED into code/ssl_map.js by other/build_device.py – edit other/ssl_map_template.js.
//
// inlet 0 : "<varname> <value>" from a panel control (physical units, enum index or 0/1)
// inlet 1 : info outlet of vst3host~ (param / loaded / gr_supported / latency ...)
// inlet 2 : gain reduction in dB from vst3host~ (forwarded to PoormansConsole)
// inlet 3 : "init" from live.thisdevice, "editor <device id>" from [r pmc_cmd]
// outlet 0: "plug <path>" / "param <index> <0..1>" / "open" to vst3host~
// outlet 1: DYNAMICS IN state (0/1) for the GR meter's bottom LED
//
// PoormansConsole link: GR goes to the global receive "pmc_meter" as "<device id> <dB>".
// The console finds this device and its parameters through the Live API by itself.
//
// Each plug-in parameter is a piecewise-linear taper; SPEC holds [normalized, physical]
// breakpoints taken from the plug-in's own display strings (tools/vst3dump). The panel is in
// 4K G units; SPEC[i].models[m] is that control's {index, table?} in model m's plug-in (the
// models order their parameters differently, and 4K E's EQ gains are narrower), or null if
// the model lacks it: then the control is switched off and nothing is sent.
//
// vst3host~ starts empty. "init" arrives once Live has restored the parameters, so the saved
// model is the first one loaded and the saved state blob goes to the plug-in that wrote it.
// On a switch the panel's values, which are Live parameters, are sent to the new plug-in, and
// so is Bypass, which only the editor can change.

inlets = 4;
outlets = 2;
autowatch = 0;

var SPEC = [{"name":"Input","index":6,"table":[[0.0,-20.0],[1.0,20.0]],"models":[{"index":6},{"index":2}]},{"name":"Mic","index":10,"table":[[0.0,0.0],[1.0,50.0]],"models":[{"index":10},{"index":4}]},{"name":"Polarity","index":11,"models":[{"index":11},{"index":5}]},{"name":"Pre","index":9,"models":[{"index":9},{"index":3}]},{"name":"HPF","index":20,"table":[[0.01,10.1],[0.2,20.0],[0.5,120.0],[0.65,200.0],[0.8,300.0],[1.0,350.0]],"outLow":10.1,"models":[{"index":20},{"index":14}]},{"name":"LPF","index":21,"table":[[0.01,34500.0],[0.2,12000.0],[0.35,8000.0],[0.5,5000.0],[0.65,4000.0],[0.81,3470.0],[1.0,3000.0]],"outHigh":22000.0,"models":[{"index":21},{"index":15}]},{"name":"FiltersIn","index":19,"models":[{"index":19},{"index":13}]},{"name":"LF_Gain","index":25,"table":[[0.0,-18.0],[1.0,18.0]],"models":[{"index":25},{"index":22,"table":[[0.0,-15.0],[1.0,15.0]]}]},{"name":"LF_Freq","index":24,"table":[[0.0,30.0],[0.2,50.0],[0.35,100.0],[0.8,400.0],[1.0,450.0]],"models":[{"index":24},{"index":21}]},{"name":"LMF_Gain","index":29,"table":[[0.0,-22.0],[1.0,22.0]],"models":[{"index":29},{"index":25,"table":[[0.0,-15.0],[1.0,15.0]]}]},{"name":"LMF_Freq","index":28,"table":[[0.0,200.0],[0.2,300.0],[0.35,800.0],[0.5,1000.0],[0.79,1970.0],[1.0,2500.0]],"models":[{"index":28},{"index":24}]},{"name":"LMF_Q","index":30,"table":[[0.0,3.0],[0.29,2.03],[0.47,1.57],[0.695,1.01],[1.0,0.5]],"models":[{"index":30},{"index":26}]},{"name":"HMF_Gain","index":33,"table":[[0.0,-22.0],[1.0,22.0]],"models":[{"index":33},{"index":28,"table":[[0.0,-15.0],[1.0,15.0]]}]},{"name":"HMF_Freq","index":32,"table":[[0.0,600.0],[0.2,800.0],[0.35,1500.0],[0.8,6000.0],[1.0,7000.0]],"models":[{"index":32},{"index":27}]},{"name":"HMF_Q","index":34,"table":[[0.0,3.0],[0.29,2.03],[0.47,1.57],[0.695,1.01],[1.0,0.5]],"models":[{"index":34},{"index":29}]},{"name":"HF_Gain","index":36,"table":[[0.0,-20.0],[1.0,20.0]],"models":[{"index":36},{"index":31,"table":[[0.0,-15.0],[1.0,15.0]]}]},{"name":"HF_Freq","index":35,"table":[[0.0,1500.0],[0.2,2000.0],[0.5,8000.0],[0.65,10000.0],[0.8,14000.0],[1.0,16000.0]],"models":[{"index":35},{"index":30}]},{"name":"LF_Bell","index":26,"models":[{"index":26},{"index":23}]},{"name":"HF_Bell","index":37,"models":[{"index":37},{"index":32}]},{"name":"EQIn","index":22,"models":[{"index":22},{"index":18}]},{"name":"EQType","index":23,"models":[{"index":23},null]},{"name":"DynPre","index":5,"models":[{"index":5},{"index":34}]},{"name":"Ratio","index":39,"table":[[0.0,1.0],[0.205,2.0],[0.36,3.1],[0.495,4.9],[0.65,8.0],[0.8,20.0],[1.0,40.0]],"models":[{"index":39},{"index":35}]},{"name":"CompThresh","index":40,"table":[[0.0,10.0],[0.19,5.3],[0.79,-14.7],[1.0,-20.0]],"enumStart":10.0,"enumStep":-0.5,"enumMax":60,"models":[{"index":40},{"index":36}]},{"name":"CompRel","index":41,"table":[[0.0,0.1],[0.21,0.15],[0.35,0.2],[0.5,0.4],[0.65,1.0],[0.8,2.0],[1.0,4.0]],"models":[{"index":41},{"index":37}]},{"name":"CompMix","index":42,"table":[[0.0,0.0],[1.0,100.0]],"models":[{"index":42},{"index":38}]},{"name":"GateRange","index":46,"table":[[0.0,0.0],[0.2,5.0],[0.35,10.0],[0.65,30.0],[0.81,35.3],[1.0,40.0]],"models":[{"index":46},{"index":42}]},{"name":"GateThresh","index":47,"table":[[0.0,-30.0],[0.2,-25.0],[0.35,-20.0],[0.645,-4.3],[0.8,5.0],[1.0,10.0]],"models":[{"index":47},{"index":43}]},{"name":"GateRel","index":48,"table":[[0.0,0.1],[0.21,0.15],[0.35,0.2],[0.5,0.4],[0.65,1.0],[0.8,2.0],[1.0,4.0]],"models":[{"index":48},{"index":44}]},{"name":"DynIn","index":38,"models":[{"index":38},{"index":33}]},{"name":"CompFast","index":43,"models":[{"index":43},{"index":39}]},{"name":"AutoMakeup","index":44,"models":[{"index":44},{"index":40}]},{"name":"GateExp","index":50,"models":[{"index":50},{"index":46}]},{"name":"GateFast","index":49,"models":[{"index":49},{"index":45}]},{"name":"Output","index":14,"table":[[0.0,-20.0],[1.0,20.0]],"models":[{"index":14},{"index":8}]},{"name":"Analog","index":13,"models":[{"index":13},{"index":7}]}];
var MODELS = [{"label":"SSL 4K G","path":"/Library/Audio/Plug-Ins/VST3/SSL 4K G.vst3","bg":[0.3411764705882353,0.3411764705882353,0.3411764705882353,1.0],"section":[0.3843137254901961,0.3843137254901961,0.3843137254901961,1.0],"border":[0.47843137254901963,0.47843137254901963,0.47843137254901963,1.0],"text":[0.9411764705882353,0.9333333333333333,0.9098039215686274,1.0],"dim":[0.8156862745098039,0.807843137254902,0.7843137254901961,1.0],"tick":[0.8784313725490196,0.8784313725490196,0.8588235294117647,0.85],"caps":{"LF_Freq":[0.11372549019607843,0.11372549019607843,0.12156862745098039,1.0],"LF_Gain":[0.11372549019607843,0.11372549019607843,0.12156862745098039,1.0]}},{"label":"SSL 4K E","path":"/Library/Audio/Plug-Ins/VST3/SSL 4K E.vst3","bg":[0.16862745098039217,0.1803921568627451,0.2,1.0],"section":[0.20784313725490197,0.2235294117647059,0.25098039215686274,1.0],"border":[0.2901960784313726,0.30980392156862746,0.3411764705882353,1.0],"text":[0.9098039215686274,0.9019607843137255,0.8745098039215686,1.0],"dim":[0.6627450980392157,0.6588235294117647,0.6352941176470588,1.0],"tick":[0.8784313725490196,0.8784313725490196,0.8588235294117647,0.85],"caps":{"LF_Freq":[0.4196078431372549,0.2901960784313726,0.19607843137254902,1.0],"LF_Gain":[0.4196078431372549,0.2901960784313726,0.19607843137254902,1.0]}}];
var THEME = {"bg":"sslBg","sections":["sslSection0","sslSection1","sslSection2","sslSection3","sslSection4"],"text":["sslText0","sslText1","sslText2","sslText3","sslText4","sslText9","sslText11","sslText14","sslText17","status"],"dim":["sslDim5","sslDim6","sslDim7","sslDim8","sslDim10","sslDim12","sslDim13","sslDim15","sslDim16","sslDim18","sslDim19","sslDim20","sslDim21","sslDim22","sslDim28","sslDim29"],"dials":["CompMix","CompRel","CompThresh","GateRange","GateRel","GateThresh","HF_Freq","HF_Gain","HMF_Freq","HMF_Gain","HMF_Q","HPF","Input","LF_Freq","LF_Gain","LMF_Freq","LMF_Gain","LMF_Q","LPF","Mic","Output","Ratio"],"caps":["LF_Freq","LF_Gain"]};

var BYPASS = 0;        // plug-in index of Bypass in both models (not on the panel)
var GUARD_MS = 300;    // ignore the plug-in's echo of what we just sent
var SWITCH_MS = 150;   // a knob dragged across models only loads the one it stops on

var P = this.patcher;
var byIndex = [];      // per model: plug-in index -> spec
var byName = {};       // varname -> spec
var lastSent = {};     // plug-in index -> time we last sent it (feedback guard)
var bypass = null;     // last known Bypass value (0..1), carried across a switch
var loaded = 0;        // a plug-in is loaded and takes parameters
var started = 0;       // "init" has arrived
var wanted = 0;        // model the selector is on
var current = -1;      // model last sent to vst3host~

(function () {
	for (var m = 0; m < MODELS.length; m++) byIndex.push({});
	for (var i = 0; i < SPEC.length; i++) {
		byName[SPEC[i].name] = SPEC[i];
		for (var m = 0; m < MODELS.length; m++)
			if (SPEC[i].models[m]) byIndex[m][SPEC[i].models[m].index] = SPEC[i];
	}
})();

// spec's {index, table} in the loaded model, or null if that plug-in lacks it
function inModel(s) {
	var e = s.models[Math.max(0, current)];
	return e ? {index: e.index, table: e.table || s.table} : null;
}

function now() { return new Date().getTime(); }

// --- tables ------------------------------------------------------------
function physToNorm(s, t, p) {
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

function normToPhys(s, t, n) {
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
	if (s.name == "DynIn") outlet(1, panelValue ? 1 : 0);
	var e = inModel(s);
	if (!e) return;
	var n = physToNorm(s, e.table, panelToPhys(s, panelValue));
	n = Math.max(0, Math.min(1, n));
	lastSent[e.index] = now();
	if (loaded) outlet(0, "param", e.index, n);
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
	var s = byIndex[Math.max(0, current)][index];
	if (!s) return;
	if (lastSent[index] && now() - lastSent[index] < GUARD_MS) return;   // our own echo
	var e = inModel(s);
	var pv = physToPanel(s, normToPhys(s, e.table, norm));
	if (!e.table) pv = norm >= 0.5 ? 1 : 0;
	var o = P.getnamed(s.name);
	if (o) o.message("set", pv);
	if (s.name == "DynIn") outlet(1, pv);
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
	for (i = 0; i < THEME.dials.length; i++) color(THEME.dials[i], "tricolor", m.tick);
	for (i = 0; i < THEME.caps.length; i++) color(THEME.caps[i], "activedialcolor", m.caps[THEME.caps[i]]);
}

// controls the model's plug-in lacks are greyed out and ignore the mouse
function applyActive(m) {
	for (var i = 0; i < SPEC.length; i++) {
		var o = P.getnamed(SPEC[i].name);
		if (o) o.message("active", SPEC[i].models[m] ? 1 : 0);
	}
}

function loadWanted() {
	if (wanted == current) return;
	current = wanted;
	loaded = 0;
	status("loading");
	outlet(0, "plug", MODELS[current].path);
}

var switchTask = new Task(loadWanted, this);

function selectModel(v) {
	var m = Math.max(0, Math.min(MODELS.length - 1, Math.round(v)));
	if (m != wanted) {
		wanted = m;
		applyTheme(MODELS[m]);
		applyActive(m);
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
	var v = panelValue("Model");
	wanted = Math.max(0, Math.min(MODELS.length - 1, Math.round(v === null ? 0 : v)));
	started = 1;
	applyTheme(MODELS[wanted]);
	applyActive(wanted);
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
