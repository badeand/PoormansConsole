// PoormansConsole – console window (jsui inside the device's floating [p PoormansConsole] window)
// GENERATED into code/pmc_console.js by other/build_console.py – edit other/pmc_console_template.js.
//
// Finds every channel strip device in the Live Set through the Live API, matching each
// Max for Live device against the PROFILES (profiles/*.json, by parameter names). Every
// profile parameter is observed ("value") and edited through its DeviceParameter, so the
// strip's own panel, automation and undo stay in sync. Meters arrive on the global receive
// "pmc_meter" as "<device id> <value>"; commands go out on "pmc_cmd".
//
// messages: init (from live.thisdevice) · scan · fit (size the open window to the strips)
//           list <device id> <dB> (meter, from [r pmc_meter])
// outlet 0: "set <status text>" for the device panel
//
// mouse: drag a knob (shift = fine) · double-click a knob = default · click a button = toggle
//        click a track header = select the track · double-click it = open the plug-in editor

inlets = 1;
outlets = 1;
autowatch = 0;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var PROFILES = [{"id": "ssl4kg", "label": "SSL 4K G", "match": ["Input", "Mic", "C Thresh", "Dynamics In", "Analogue VCA", "EQ Type"], "meter": "gr", "sections": [{"name": "INPUT", "rows": [[{"knob": "Input", "label": "INPUT", "cap": "grey"}, {"knob": "Mic", "label": "MIC", "cap": "orange"}], [{"knob": "HPF", "label": "HPF", "cap": "white"}, {"knob": "LPF", "label": "LPF", "cap": "white"}], [{"button": "Polarity", "label": "Ø", "led": "amber"}, {"button": "Filters In", "label": "FLT IN", "led": "green"}]]}, {"name": "EQ", "enable": "EQ In", "rows": [[{"knob": "HF", "label": "HF", "cap": "red"}, {"knob": "HF Hz", "label": "kHz", "cap": "red"}], [{"knob": "HMF", "label": "HMF", "cap": "green"}, {"knob": "HMF Hz", "label": "kHz", "cap": "green"}], [{"knob": "LMF", "label": "LMF", "cap": "blue"}, {"knob": "LMF Hz", "label": "kHz", "cap": "blue"}], [{"knob": "LF", "label": "LF", "cap": "black"}, {"knob": "LF Hz", "label": "Hz", "cap": "black"}], [{"button": "EQ In", "label": "EQ IN", "led": "green"}, {"button": "EQ Type", "label": "G-TYPE", "off": "E-TYPE", "led": "white"}]]}, {"name": "COMP", "enable": "Dynamics In", "rows": [[{"knob": "Ratio", "label": "RATIO", "cap": "grey"}, {"knob": "C Thresh", "label": "THRESH", "cap": "grey"}], [{"knob": "C Rel", "label": "RELEASE", "cap": "grey"}, {"knob": "Mix", "label": "MIX", "cap": "grey"}], [{"button": "Dynamics In", "label": "DYN IN", "led": "red"}, {"button": "Comp Fast", "label": "F.ATK", "led": "amber"}], [{"meter": "gr", "label": "GR"}]]}, {"name": "OUTPUT", "rows": [[{"knob": "Output", "label": "OUTPUT", "cap": "grey"}, {"button": "Analogue VCA", "label": "ANALOG", "led": "red"}]]}], "exp": {"HPF": 1.58, "LPF": 3.34, "HF Hz": 1.3, "HMF Hz": 1.56, "LMF Hz": 1.42, "LF Hz": 1.42, "Ratio": 2.82, "C Rel": 3.08}}];

// ------------------------------------------------------------------ layout & palette
var STRIP_W = 84, COL_W = 42, PAD = 4, HEAD_H = 40, SEC_HEAD = 13;
var ROW_H = { knob: 46, button: 20, meter: 20 };
var KNOB_D = 28;
var MAX_WIN_W = 1800, MIN_W = 260, MIN_H = 160;
var GR_STEPS = [1, 2, 3, 4, 6, 8, 10, 14, 20];

function hex(h, a) {
	return [parseInt(h.substr(1, 2), 16) / 255, parseInt(h.substr(3, 2), 16) / 255,
		parseInt(h.substr(5, 2), 16) / 255, a === undefined ? 1 : a];
}
var C = {
	bg: hex("#1e2023"), section: hex("#35393d"), border: hex("#4a4f55"),
	text: hex("#e8e6df"), dim: hex("#a9a8a2"), head: hex("#2b2e31"), headSel: hex("#474d55"),
	btnOff: hex("#1f2124"), btnBorder: hex("#5a5f66"), popup: hex("#111214", 0.92)
};
var CAP = {
	red: hex("#c42a2a"), green: hex("#2e8a45"), blue: hex("#2c5fb0"), black: hex("#1d1d1f"),
	brown: hex("#6b4a32"), grey: hex("#9a9c9e"), white: hex("#e6e4dc"), gate: hex("#3f7d4f"),
	orange: hex("#c8762a")
};
var LED = { red: hex("#e0362c"), green: hex("#35c25a"), amber: hex("#e8a81e"), white: hex("#f0eee6") };

// Precompute each profile's cell layout (strip-local coordinates).
function layoutProfile(pr) {
	var y = HEAD_H + PAD;
	pr.cells = [];
	pr.names = {};
	for (var s = 0; s < pr.sections.length; s++) {
		var sec = pr.sections[s];
		sec.y = y;
		y += SEC_HEAD;
		if (sec.enable) pr.names[sec.enable] = 1;
		for (var r = 0; r < sec.rows.length; r++) {
			var row = sec.rows[r], h = 0, c, it, kind;
			for (c = 0; c < row.length; c++) {
				it = row[c];
				kind = it.knob ? "knob" : it.button ? "button" : "meter";
				h = Math.max(h, ROW_H[kind]);
			}
			for (c = 0; c < row.length; c++) {
				it = row[c];
				kind = it.knob ? "knob" : it.button ? "button" : "meter";
				var span = kind == "meter";
				var cell = {
					kind: kind, param: it.knob || it.button || null, meter: it.meter || null,
					label: it.label || "", off: it.off || null, cap: it.cap || "grey", led: it.led || "red",
					x: span ? 0 : c * COL_W, y: y, w: span ? STRIP_W : COL_W, h: h, sec: sec
				};
				if (cell.param) pr.names[cell.param] = 1;
				pr.cells.push(cell);
			}
			y += h;
		}
		y += 3;
		sec.h = y - sec.y;
		y += PAD;
	}
	pr.height = y;
}
for (var _i = 0; _i < PROFILES.length; _i++) layoutProfile(PROFILES[_i]);

// ------------------------------------------------------------------ model
var strips = [];        // {track, dev, prof, p: {longname: param}, gr}
var byDev = {};         // device id -> strip
var observers = [];
var gen = 0;            // bumps on every rescan; stale callbacks check it
var selTrack = 0;
var scanned = 0, ready = 0;
var dirty = 1;
var drag = null;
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
function cursor(path) { return lapi(null, path); }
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

function obs(path, prop, fn) {
	var g = gen;
	var a = lapi(function (args) {
		if (g != gen || !args || args[0] != prop) return;
		fn(Array.prototype.slice.call(args, 1));
	}, path);
	a.property = prop;
	observers.push(a);
	return a;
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
	gen++;
	for (var i = 0; i < observers.length; i++) {
		try { observers[i].property = ""; } catch (e) {}
	}
	observers = [];
	strips = [];
	byDev = {};
	drag = null;
}

// ------------------------------------------------------------------ discovery
function matchProfile(names) {
	for (var i = 0; i < PROFILES.length; i++) {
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
		var m = PROFILES[i].match, miss = [];
		for (var k = 0; k < m.length; k++) if (!names[m[k]]) miss.push(m[k]);
		out.push(PROFILES[i].id + ": " + miss.join(", "));
	}
	return out.join("; ");
}

function scanDevice(did, track, found, depth) {
	var a = cursor("id " + did);
	var cls = sget(a, "class_name");
	if (cls.indexOf("MxDevice") == 0) {
		var pids = ids(a.get("parameters"));
		var names = {}, byName = {};
		for (var i = 0; i < pids.length; i++) {
			var n = sget(cursor("id " + pids[i]), "name");
			names[n] = 1;
			byName[n] = pids[i];
		}
		var pr = matchProfile(names);
		if (pr) found.push({ track: track, dev: did, prof: pr, pids: byName });
		else {
			var dn = "?";
			try { dn = sget(cursor("id " + did), "name"); } catch (e) {}
			diag.push(track.name + " / " + dn + " (" + pids.length +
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
	var found = [], tids = [];
	diag = [];
	try {
		var song = cursor("live_set");
		tids = ids(song.get("tracks")).concat(ids(song.get("return_tracks")))
			.concat(ids(song.get("master_track")));
		for (var t = 0; t < tids.length; t++) {
			var ta = cursor("id " + tids[t]);
			var track = { id: tids[t], name: sget(ta, "name"), color: nget(ta, "color"), hasStrip: 0 };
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
	obs("live_set view", "selected_track", function (v) {
		var s = ids(v);
		selTrack = s.length ? s[0] : 0;
		dirty = 1;
	});

	for (var i = 0; i < found.length; i++) {
		var f = found[i];
		var st = { track: f.track, dev: f.dev, prof: f.prof, p: {}, gr: 0 };
		if (!f.track.hasStrip) {
			f.track.hasStrip = 1;
			watchTrack(f.track);
		}
		for (var name in f.prof.names) {
			if (f.pids[name]) st.p[name] = watchParam(f.pids[name], f.prof, name);
		}
		strips.push(st);
		byDev[f.dev] = st;
	}
	scanned = 1;
	post("PoormansConsole: " + tids.length + " tracks, " + strips.length + " strips\n");
	for (i = 0; i < diag.length; i++) post("PoormansConsole: not a strip: " + diag[i] + "\n");
	outlet(0, "set", strips.length + (strips.length == 1 ? " strip" : " strips"));
	fitBox();
	dirty = 1;
}

function watchTrack(tr) {
	obs("id " + tr.id, "name", function (v) { tr.name = strOf(v); dirty = 1; });
	obs("id " + tr.id, "color", function (v) { tr.color = Number(v[0]); dirty = 1; });
}

function watchParam(pid, pr, name) {
	var a = cursor("id " + pid);
	var p = {
		id: pid, name: name, min: nget(a, "min"), max: nget(a, "max"), quant: nget(a, "is_quantized"),
		exp: (pr.exp && pr.exp[name]) || 1, value: nget(a, "value"), def: null, api: null
	};
	if (!p.quant) {
		try { p.def = nget(a, "default_value"); if (isNaN(p.def)) p.def = null; } catch (e) {}
	}
	p.api = obs("id " + pid, "value", function (v) {
		if (drag && drag.p === p) return;           // our own echo while dragging
		p.value = Number(v[0]);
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
	scan();
}

function list() {
	var a = arrayfromargs(arguments);
	var st = byDev[Number(a[0])];
	if (!st) return;
	st.gr = Math.abs(Number(a[1]));
	dirty = 1;
}

function contentSize() {
	var h = MIN_H;
	for (var i = 0; i < strips.length; i++) h = Math.max(h, strips[i].prof.height);
	return [Math.max(MIN_W, strips.length * STRIP_W + 2 * PAD), h];
}

// the jsui box follows the strip count; the window itself is only sized on "fit", which the
// OPEN button sends after opening it (a closed window has no valid window object)
function fitBox() {
	var s = contentSize();
	try { this.box.rect = [0, 0, s[0], s[1]]; } catch (e) {}
	try { this.box.setboxattr("presentation_rect", 0, 0, s[0], s[1]); } catch (e) {}
	dirty = 1;
	return s;
}

function fit() {
	var s = fitBox();
	try {
		var w = this.patcher.wind;
		w.size = [Math.min(s[0], MAX_WIN_W), s[1]];
		w.title = "Poormans Console";
	} catch (e) {}
}

function anything() {}     // ignore pcontrol / unknown messages

var redrawTask = new Task(function () {
	if (dirty) { dirty = 0; mgraphics.redraw(); }
}, this);
redrawTask.interval = 33;
redrawTask.repeat();

function notifydeleted() {
	redrawTask.cancel();
	scanTask.cancel();
	teardown();
}

// ------------------------------------------------------------------ parameters
function clamp(v) { return Math.max(0, Math.min(1, v)); }
function toPos(p, v) {
	var n = p.max != p.min ? clamp((v - p.min) / (p.max - p.min)) : 0;
	return p.exp != 1 ? Math.pow(n, 1 / p.exp) : n;
}
function fromPos(p, pos) {
	pos = clamp(pos);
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

function drawKnob(cx, cy, d, n, cap, alpha) {
	var R = d / 2, i, a, r0, deg = Math.PI / 180;
	mgraphics.set_line_width(1);
	mgraphics.set_source_rgba(0.88, 0.88, 0.86, 0.7 * alpha);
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
	mgraphics.set_source_rgba(0.12, 0.12, 0.13, alpha);
	mgraphics.ellipse(cx - rs, cy - rs, rs * 2, rs * 2);
	mgraphics.fill();
	var rc = rs * 0.78;
	mgraphics.set_source_rgba(cap[0], cap[1], cap[2], alpha);
	mgraphics.ellipse(cx - rc, cy - rc, rc * 2, rc * 2);
	mgraphics.fill();
	mgraphics.set_source_rgba(1, 1, 1, 0.16 * alpha);
	mgraphics.ellipse(cx - rc * 0.75, cy - rc * 0.85, rc * 1.1, rc * 0.9);
	mgraphics.fill();
	a = (135 + n * 270) * deg;
	mgraphics.set_line_width(Math.max(1.5, R * 0.12));
	mgraphics.set_source_rgba(0.97, 0.97, 0.95, alpha);
	mgraphics.move_to(cx + Math.cos(a) * rs * 0.15, cy + Math.sin(a) * rs * 0.15);
	mgraphics.line_to(cx + Math.cos(a) * (rs - 1), cy + Math.sin(a) * (rs - 1));
	mgraphics.stroke();
}

function drawButton(x, y, w, h, on, label, led) {
	var col = LED[led] || LED.red;
	rgba(on ? col : C.btnOff);
	mgraphics.rectangle_rounded(x, y, w, h, 3, 3);
	mgraphics.fill();
	rgba(C.btnBorder);
	mgraphics.set_line_width(1);
	mgraphics.rectangle_rounded(x + 0.5, y + 0.5, w - 1, h - 1, 3, 3);
	mgraphics.stroke();
	textC(label, x + w / 2, y + h - 4, 7.5, on ? [0.07, 0.07, 0.07, 1] : C.dim);
}

function drawMeter(x, y, w, gr, label) {
	textC(label, x + 11, y + 10, 7.5, C.text);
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

function drawStrip(i) {
	var st = strips[i], pr = st.prof, x0 = PAD + i * STRIP_W, tr = st.track, s, c;

	// header: track colour, name, device type
	rgba(tr.id == selTrack ? C.headSel : C.head);
	mgraphics.rectangle_rounded(x0 + 1, 2, STRIP_W - 2, HEAD_H - 4, 5, 5);
	mgraphics.fill();
	rgba(trackRGB(tr.color));
	mgraphics.rectangle_rounded(x0 + 1, 2, STRIP_W - 2, 6, 3, 3);
	mgraphics.fill();
	textC(fitText(tr.name, STRIP_W - 8, 9), x0 + STRIP_W / 2, 21, 9, C.text);
	textC(pr.label, x0 + STRIP_W / 2, 32, 7, C.dim, false);

	for (s = 0; s < pr.sections.length; s++) {
		var sec = pr.sections[s];
		rgba(C.section);
		mgraphics.rectangle_rounded(x0 + 2, sec.y, STRIP_W - 4, sec.h, 6, 6);
		mgraphics.fill();
		rgba(C.border);
		mgraphics.set_line_width(1);
		mgraphics.rectangle_rounded(x0 + 2.5, sec.y + 0.5, STRIP_W - 5, sec.h - 1, 6, 6);
		mgraphics.stroke();
		textC(sec.name, x0 + STRIP_W / 2, sec.y + 10, 7.5, C.text);
	}

	for (c = 0; c < pr.cells.length; c++) {
		var cell = pr.cells[c], cx = x0 + cell.x + cell.w / 2;
		var live = !cell.sec.enable || isOn(st, cell.sec.enable);
		if (cell.kind == "meter") {
			drawMeter(x0 + cell.x + 2, cell.y + 3, cell.w - 4, live ? st.gr : 0, cell.label);
			continue;
		}
		var p = st.p[cell.param];
		if (cell.kind == "knob") {
			textC(cell.label, cx, cell.y + 9, 7, live ? C.dim : [C.dim[0], C.dim[1], C.dim[2], 0.5], false);
			drawKnob(cx, cell.y + 12 + KNOB_D / 2, KNOB_D, p ? toPos(p, p.value) : 0,
				CAP[cell.cap] || CAP.grey, p ? (live ? 1 : 0.45) : 0.2);
		} else {
			var on = p && p.value >= 0.5;
			drawButton(x0 + cell.x + 3, cell.y + 3, cell.w - 6, 14, on,
				(!on && cell.off) ? cell.off : cell.label, cell.led);
		}
	}
}

function drawPopup() {
	if (!drag || !drag.text) return;
	var x0 = PAD + drag.i * STRIP_W, cell = drag.cell;
	mgraphics.select_font_face("Arial Bold");
	mgraphics.set_font_size(9);
	var w = mgraphics.text_measure(drag.text)[0] + 10, h = 15;
	var cx = x0 + cell.x + cell.w / 2;
	var x = Math.max(1, Math.min(mgraphics.size[0] - w - 1, cx - w / 2)), y = cell.y - h + 2;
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
	if (!strips.length) {
		textC(scanned ? "No channel strips found." : "Waiting for Live...", sz[0] / 2, sz[1] / 2 - 6, 11, C.text);
		if (scanned) textC("Add a supported strip device (e.g. SSL4KGStrip) to a track.", sz[0] / 2, sz[1] / 2 + 10, 9, C.dim, false);
		return;
	}
	for (var i = 0; i < strips.length; i++) drawStrip(i);
	drawPopup();
}

// ------------------------------------------------------------------ mouse
function hit(x, y) {
	var i = Math.floor((x - PAD) / STRIP_W);
	if (i < 0 || i >= strips.length) return null;
	var st = strips[i], lx = x - PAD - i * STRIP_W;
	if (y < HEAD_H) return { st: st, i: i, head: 1 };
	var cells = st.prof.cells;
	for (var c = 0; c < cells.length; c++) {
		var k = cells[c];
		if (lx >= k.x && lx < k.x + k.w && y >= k.y && y < k.y + k.h) return { st: st, i: i, cell: k };
	}
	return null;
}

function onclick(x, y, but, cmd, shift, caps, opt, ctrl) {
	var h = hit(x, y);
	if (!h) return;
	if (h.head) { selectTrack(h.st.track.id); return; }
	var c = h.cell;
	if (c.kind == "meter") return;
	var p = h.st.p[c.param];
	if (!p) return;
	if (c.kind == "button") { setParam(p, p.value >= 0.5 ? p.min : p.max); return; }
	drag = { st: h.st, i: h.i, cell: c, p: p, y: y, pos: toPos(p, p.value), text: valueText(p, p.value) };
	dirty = 1;
}

function ondrag(x, y, but, cmd, shift) {
	if (!drag) return;
	if (!but) { drag = null; dirty = 1; return; }
	var dy = drag.y - y;
	drag.y = y;
	drag.pos = clamp(drag.pos + dy / (shift ? 900 : 150));
	var v = fromPos(drag.p, drag.pos);
	if (v != drag.p.value) {
		setParam(drag.p, v);
		drag.text = valueText(drag.p, v);
	}
}

function ondblclick(x, y) {
	var h = hit(x, y);
	if (!h) return;
	if (h.head) { messnamed("pmc_cmd", "editor", h.st.dev); return; }
	if (h.cell.kind != "knob") return;
	var p = h.st.p[h.cell.param];
	drag = null;
	if (p && p.def !== null) setParam(p, p.def);
}

function selectTrack(tid) {
	try {
		var v = new LiveAPI("live_set view");
		v.set("selected_track", "id", tid);
	} catch (e) { post("PoormansConsole: select track: " + e + "\n"); }
}
