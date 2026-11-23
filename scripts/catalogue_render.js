// Renders the device catalogue's pictures (docs/devices) and the user manual's (docs/manual)
// as SVG, without Live. Called by scripts/build_catalogue.py and scripts/build_manual.py
// with a JSON job file:
//
//   node scripts/catalogue_render.js <job.json>
//
// job = {"jobs": [ {"kind": "console", ...} | {"kind": "strip", ...} ]}
//
// console: runs the generated PoormansConsole/code/pmc_console.js as it is, against a mock
//          Live API holding a fake Live Set, calls init() and paint(), and writes what it
//          draws. The set: {"tracks": [{"name", "color", "sends"?: [0..1, ...], "devices":
//          [{"class_name", "name", "gr", "fold"?, "params": [{"name", "min", "max", "quant",
//          "value", "def"}]}], "foldable"?, "fold"?, "group"?}], "returns"?: [same as tracks],
//          "master"?: {"devices"}}, and it always has a master track. Every track and return
//          track has one send per return track (at its "sends" level, else off); the master
//          has none. A track with "foldable": true is a group track ("fold": true while it's
//          folded), and "group": "<a group track's name>" puts a track in that group, which
//          comes before it. A device with "fold": true is folded to its title bar, as a click
//          on it would. With "crop": "device" the picture shows only the device block of a
//          one-device set, without the track header, track meter and MIX section.
// strip:   draws a wrapper's panel as Live shows it: the presentation view of its generated
//          .maxpat (panels, comments, live.text, live.meter~, fpic), with the dials painted by its
//          own cs_knob.js and the GR meter by its own cs_grmeter.js, inside a Live-style
//          device frame. "texts": {"<varname>": "<text>"} replaces those comments' text
//          (e.g. the status line a running device would show).
//
// Both draw through MG below: the subset of Max's mgraphics API these scripts use, written
// out as SVG paths and text. Text is measured with Helvetica's metrics, which Arial shares.
"use strict";
const fs = require("fs");
const path = require("path");
const vm = require("vm");

// ------------------------------------------------------------------ mgraphics -> SVG
// Helvetica / Helvetica-Bold advance widths (1/1000 em) for ASCII 32..126
const W_REG = [278, 278, 355, 556, 556, 889, 667, 191, 333, 333, 389, 584, 278, 333, 278, 278,
	556, 556, 556, 556, 556, 556, 556, 556, 556, 556, 278, 278, 584, 584, 584, 556, 1015, 667, 667,
	722, 722, 667, 611, 778, 722, 278, 500, 667, 556, 833, 722, 778, 667, 778, 722, 667, 611, 722,
	667, 944, 667, 667, 611, 278, 278, 278, 469, 556, 333, 556, 556, 500, 556, 556, 278, 556, 556,
	222, 222, 500, 222, 833, 556, 556, 556, 556, 333, 500, 278, 556, 500, 722, 500, 500, 500, 334,
	260, 334, 584];
const W_BOLD = [278, 333, 474, 556, 556, 889, 722, 238, 333, 333, 389, 584, 278, 333, 278, 278,
	556, 556, 556, 556, 556, 556, 556, 556, 556, 556, 333, 333, 584, 584, 584, 611, 975, 722, 722,
	722, 722, 667, 611, 778, 722, 278, 556, 722, 611, 833, 722, 778, 667, 778, 722, 667, 611, 722,
	667, 944, 667, 667, 611, 333, 278, 333, 584, 556, 333, 556, 611, 556, 611, 556, 333, 611, 611,
	278, 278, 556, 278, 889, 611, 611, 611, 611, 389, 556, 333, 611, 556, 778, 556, 556, 500, 389,
	280, 389, 584];

function textWidth(s, size, bold) {
	const t = bold ? W_BOLD : W_REG;
	let w = 0;
	for (const ch of String(s)) {
		const c = ch.codePointAt(0);
		w += (c >= 32 && c <= 126) ? t[c - 32] : 600;    // Ø and friends: about an O
	}
	return w * size / 1000;
}

function n2(v) { return Math.round(v * 100) / 100; }
function esc(s) {
	return String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}
function colour(c) {
	return "rgb(" + c.slice(0, 3).map(v => Math.round(Math.max(0, Math.min(1, v)) * 255)).join(",") + ")";
}

class MG {
	constructor(w, h) {
		this.size = [w, h];
		this.out = [];
		this.stack = [];
		this.group = null;
		this.d = "";
		this.cur = [0, 0];
		this.rgba = [0, 0, 0, 1];
		this.lw = 1;
		this.bold = false;
		this.fs = 10;
		this.relative_coords = 0;
		this.autofill = 0;
	}
	init() {}
	redraw() {}
	parentpaint() { throw new Error("parentpaint: the script fell back to the default drawing"); }
	set_source_rgba(r, g, b, a) { this.rgba = [r, g, b, a === undefined ? 1 : a]; }
	set_line_width(w) { this.lw = w; }
	new_path() { this.d = ""; this.cur = null; }
	// Max/Cairo: angles in radians, increasing clockwise on screen; joins the current point
	arc(cx, cy, r, a0, a1) {
		while (a1 < a0) a1 += 2 * Math.PI;
		const pt = a => [cx + r * Math.cos(a), cy + r * Math.sin(a)];
		const [x0, y0] = pt(a0);
		this.d += (this.cur ? "L" : "M") + n2(x0) + " " + n2(y0);
		for (let a = a0; a < a1 - 1e-9;) {
			const b = Math.min(a1, a + Math.PI), [x, y] = pt(b);
			this.d += "A" + n2(r) + " " + n2(r) + " 0 0 1 " + n2(x) + " " + n2(y);
			a = b;
		}
		this.cur = pt(a1);
	}
	move_to(x, y) { this.d += "M" + n2(x) + " " + n2(y); this.cur = [x, y]; }
	line_to(x, y) { this.d += "L" + n2(x) + " " + n2(y); this.cur = [x, y]; }
	close_path() { this.d += "Z"; }
	rectangle(x, y, w, h) { this.d += "M" + n2(x) + " " + n2(y) + "h" + n2(w) + "v" + n2(h) + "h" + n2(-w) + "Z"; }
	// Max: the corners are ovals ow wide and oh high
	rectangle_rounded(x, y, w, h, ow, oh) {
		const rx = Math.min(ow / 2, w / 2), ry = Math.min(oh / 2, h / 2);
		const a = (dx, dy) => "a" + n2(rx) + " " + n2(ry) + " 0 0 1 " + n2(dx) + " " + n2(dy);
		this.d += "M" + n2(x + rx) + " " + n2(y) + "h" + n2(w - 2 * rx) + a(rx, ry) + "v" + n2(h - 2 * ry) +
			a(-rx, ry) + "h" + n2(-(w - 2 * rx)) + a(-rx, -ry) + "v" + n2(-(h - 2 * ry)) + a(rx, -ry) + "Z";
	}
	ellipse(x, y, w, h) {
		const rx = w / 2, ry = h / 2, cy = y + ry;
		this.d += "M" + n2(x) + " " + n2(cy) + "a" + n2(rx) + " " + n2(ry) + " 0 1 0 " + n2(w) + " 0" +
			"a" + n2(rx) + " " + n2(ry) + " 0 1 0 " + n2(-w) + " 0Z";
	}
	emit(s) { this.out.push(s); }
	fill() {
		if (this.d) this.emit('<path d="' + this.d + '" fill="' + colour(this.rgba) + '"' +
			(this.rgba[3] < 1 ? ' fill-opacity="' + n2(this.rgba[3]) + '"' : "") + "/>");
		this.d = "";
	}
	stroke() {
		if (this.d) this.emit('<path d="' + this.d + '" fill="none" stroke="' + colour(this.rgba) + '"' +
			(this.rgba[3] < 1 ? ' stroke-opacity="' + n2(this.rgba[3]) + '"' : "") +
			' stroke-width="' + n2(this.lw) + '"/>');
		this.d = "";
	}
	select_font_face(name) { this.bold = /bold/i.test(String(name)); }
	set_font_size(s) { this.fs = s; }
	text_measure(s) { return [textWidth(s, this.fs, this.bold), this.fs * 1.15]; }
	show_text(s) {
		s = String(s);
		this.emit('<text x="' + n2(this.cur[0]) + '" y="' + n2(this.cur[1]) + '" font-size="' + n2(this.fs) + '"' +
			(this.bold ? ' font-weight="bold"' : "") + ' fill="' + colour(this.rgba) + '"' +
			(this.rgba[3] < 1 ? ' fill-opacity="' + n2(this.rgba[3]) + '"' : "") + ">" + esc(s) + "</text>");
		this.cur = [this.cur[0] + textWidth(s, this.fs, this.bold), this.cur[1]];
		this.d = "";
	}
	push_group() { this.stack.push(this.out); this.out = []; }
	pop_group_to_source() { this.group = this.out; this.out = this.stack.pop(); }
	// transforms open nested <g>s; restore() closes the ones opened since its save()
	save() { this.saved = (this.saved || []).concat([0]); }
	transform(t) { this.emit('<g transform="' + t + '">'); if (this.saved && this.saved.length) this.saved[this.saved.length - 1]++; }
	translate(x, y) { this.transform("translate(" + n2(x) + "," + n2(y) + ")"); }
	scale(x, y) { this.transform("scale(" + x + "," + y + ")"); }
	restore() { for (let n = this.saved.pop(); n > 0; n--) this.emit("</g>"); }
	image_surface_draw(img) {
		if (img.size[0]) this.emit('<image width="' + img.size[0] + '" height="' + img.size[1] + '" href="' + img.href + '"/>');
	}
	paint_with_alpha(a) {
		if (this.group) this.emit('<g opacity="' + n2(a) + '">' + this.group.join("") + "</g>");
		this.group = null;
	}
	svg() { return this.out.join("\n"); }
}

// (x, y): the drawing's point at the picture's top left, to show only part of it
function svgDoc(w, h, body, x, y) {
	return '<svg xmlns="http://www.w3.org/2000/svg" width="' + n2(w) + '" height="' + n2(h) +
		'" viewBox="' + n2(x || 0) + " " + n2(y || 0) + " " + n2(w) + " " + n2(h) +
		'" font-family="Arial, Helvetica, sans-serif">\n' +
		body + "\n</svg>\n";
}

// globals every Max js script expects; post() collects into `log`
function maxGlobals(mg, log) {
	return {
		mgraphics: mg,
		post: function () { log.push(Array.prototype.join.call(arguments, " ").trim()); },
		outlet: function () {},
		messnamed: function () {},
		arrayfromargs: function (a) { return Array.prototype.slice.call(a); },
		Task: function () { this.schedule = this.cancel = this.repeat = function () {}; },
		Math: Math, Date: Date, Number: Number, String: String, Array: Array, Object: Object,
		JSON: JSON, isNaN: isNaN, parseInt: parseInt, parseFloat: parseFloat
	};
}

// ------------------------------------------------------------------ console
// A fake Live Set behind a LiveAPI mock: ids are handed out per object, and "id <n>" or a
// named path ("live_set", "live_set view", ...) picks the object. Observers never fire on
// their own; meters are fed in after the scan through the observer callbacks.
function fakeLive(set) {
	const objs = {};
	let next = 1;
	function add(o) { const id = next++; objs[id] = o; return id; }
	const trackIds = [], returnIds = [], grOf = {}, foldIds = [];
	const nSends = (set.returns || []).length;
	function devices(t) {
		const devIds = [];
		for (const d of t.devices || []) {
			const pids = d.params.map(p => add({
				name: p.name, min: p.min, max: p.max, is_quantized: p.quant ? 1 : 0,
				value: p.value, default_value: p.def === undefined ? p.value : p.def
			}));
			const did = add({ class_name: d.class_name, name: d.name, can_have_chains: 0, parameters: pids });
			if (d.gr) grOf[did] = d.gr;
			if (d.fold) foldIds.push(did);
			devIds.push(did);
		}
		return devIds;
	}
	const groupId = {};
	for (const t of set.tracks.concat(set.returns || [])) {
		const devIds = devices(t);
		const sends = [];
		for (let i = 0; i < nSends; i++)
			sends.push(add({ name: "Send " + String.fromCharCode(65 + i), min: 0, max: 1, is_quantized: 0,
				value: (t.sends || [])[i] || 0, default_value: 0 }));
		const tid = track(t.name, t.color, devIds, sends);
		if (t.group && !groupId[t.group]) throw new Error("fake Live: " + t.name + "'s group " + t.group + " isn't a group track before it");
		Object.assign(objs[tid], { is_foldable: t.foldable ? 1 : 0, fold_state: t.fold ? 1 : 0,
			group_track: t.group ? [groupId[t.group]] : [] });
		if (t.foldable) groupId[t.name] = tid;
		(trackIds.length < set.tracks.length ? trackIds : returnIds).push(tid);
	}
	// the master track: its devices, a volume and a pan, no sends
	const masterId = track("Master", 0x5D5D5D, devices(set.master || {}), []);
	const allIds = trackIds.concat(returnIds, [masterId]);
	function track(name, color, devIds, sends) {
		const vol = add({ name: "Track Volume", min: 0, max: 1, is_quantized: 0, value: 0.85, default_value: 0.85, _str: "0.0 dB" });
		const pan = add({ name: "Track Panning", min: -1, max: 1, is_quantized: 0, value: 0, default_value: 0, _str: "C" });
		const mixer = add({ volume: [vol], panning: [pan], sends });
		return add({
			name, color, devices: devIds, mute: 0, solo: 0, muted_via_solo: 0,
			has_audio_output: 1, mixer_device: [mixer], output_meter_left: 0, output_meter_right: 0
		});
	}
	const named = {
		"live_set": { tracks: trackIds, return_tracks: returnIds, master_track: [masterId], appointed_device: [] },
		"live_set view": { selected_track: [] },
		"live_app view": {}
	};
	const observers = [];
	function LiveAPI(cb, p) {
		if (typeof cb !== "function") { p = cb; cb = null; }
		const m = /^id (\d+)$/.exec(p || "");
		this.id = m ? Number(m[1]) : 0;
		this._o = m ? objs[this.id] : named[p];
		if (!this._o) throw new Error("fake Live: no object at '" + p + "'");
		this._cb = cb;
		this._prop = "";
		observers.push(this);
	}
	// as in Live, an observer is called with the property's value as soon as it's set; a
	// property Live can't observe isn't, and is noted in `unobservable`
	const UNOBSERVABLE = { fold_state: 1 }, unobservable = [];
	Object.defineProperty(LiveAPI.prototype, "property", {
		get: function () { return this._prop; },
		set: function (v) {
			if (UNOBSERVABLE[v]) { unobservable.push(v); v = ""; }
			this._prop = v;
			if (this._cb && v && v in this._o) this._cb([v].concat(this.get(v)));
		}
	});
	LiveAPI.prototype.get = function (prop) {
		const v = this._o[prop];
		if (Array.isArray(v)) {
			const out = [];
			for (const id of v) out.push("id", id);
			return out;
		}
		return [v === undefined ? 0 : v];
	};
	// set a property ("id <n>" for an object) and call its observers, as Live does
	LiveAPI.prototype.set = function (prop) {
		const a = Array.prototype.slice.call(arguments, 1);
		this._o[prop] = a[0] === "id" ? [Number(a[1])] : a[0];
		for (const o of observers)
			if (o._cb && o._o === this._o && o._prop === prop) o._cb([prop].concat(this.get(prop)));
	};
	LiveAPI.prototype.call = function (fn, v) {
		if (fn !== "str_for_value") return 0;
		if (this._o._str) return this._o._str;
		return String(Math.round(Number(v) * 10) / 10);
	};
	// fire every observer of `prop` on track `t`: an index into the tracks, then the return
	// tracks, then the master track
	function fire(t, prop, v) {
		const id = allIds[t];
		for (const o of observers)
			if (o._cb && o.id === id && o._prop === prop) o._cb([prop, v]);
	}
	return { LiveAPI, fire, grOf, foldIds, objs, allIds, unobservable };
}

// the console's script running against the fake Live Set of `job`, after init(): {ctx (its
// globals), live (fakeLive's), log (what it posted), strips}
function runConsole(job) {
	const log = [];
	const live = fakeLive(job);
	const mg = new MG(10, 10);
	const ctx = maxGlobals(mg, log);
	ctx.LiveAPI = live.LiveAPI;
	// Max's Image of a PNG next to the script (size [0, 0] when there's none)
	ctx.Image = function (file) {
		const f = path.join(path.dirname(job.console_js), file);
		if (!fs.existsSync(f)) { this.size = [0, 0]; return; }
		const png = fs.readFileSync(f);
		this.size = [png.readUInt32BE(16), png.readUInt32BE(20)];
		this.href = "data:image/png;base64," + png.toString("base64");
	};
	vm.createContext(ctx);
	vm.runInContext(fs.readFileSync(job.console_js, "utf8"), ctx, { filename: job.console_js });
	ctx.init();
	return { ctx, live, log, strips: vm.runInContext("strips", ctx) };
}

function renderConsole(job) {
	const { ctx, live, log, strips } = runConsole(job);
	const mg = ctx.mgraphics;
	// every device has a strip, except those on tracks in a folded group
	const hidden = {}, byName = {};
	for (const t of job.tracks) {
		const g = t.group ? byName[t.group] : null;
		hidden[t.name] = !!(g && (hidden[g.name] || g.fold));
		byName[t.name] = t;
	}
	const want = job.tracks.filter(t => !hidden[t.name]).concat(job.returns || [], [job.master || {}])
		.reduce((n, t) => n + (t.devices || []).length, 0);
	if (strips.length !== want)
		throw new Error("the console found " + strips.length + " of " + want + " devices:\n  " + log.join("\n  "));
	// a signal on every track, return and the master (the peak a little above the level), and GR on the
	// strips with a meter
	job.tracks.concat(job.returns || [], [null]).forEach((t, i) => {
		for (const [prop, a, b] of [["output_meter_left", 0.74, 0.62], ["output_meter_right", 0.71, 0.58]]) {
			live.fire(i, prop, a);
			live.fire(i, prop, b);
		}
	});
	for (const st of strips) if (live.grOf[st.dev]) ctx.list(st.dev, live.grOf[st.dev]);
	// devices marked "fold" are folded to their title bar, as a click on it would
	for (const dev of live.foldIds) ctx.setFold(dev, 1);
	const w = vm.runInContext("cols.length * STRIP_W + 2 * PAD", ctx);
	const h = vm.runInContext("totalH", ctx);
	mg.size = [w, h];
	ctx.paint();
	if (job.crop === "device") {
		if (strips.length !== 1) throw new Error("crop: device needs a set with one device, not " + strips.length);
		const st = strips[0], pad = vm.runInContext("PAD", ctx), sw = vm.runInContext("STRIP_W", ctx);
		// the block runs from st.y to st.y + st.h, a PAD gap at its bottom; give it the same on top
		return svgDoc(sw + 2 * pad, st.h + pad, mg.svg(), 0, st.y - pad);
	}
	return svgDoc(w, h, mg.svg());
}

// ------------------------------------------------------------------ strip (Live view)
const LIVE = {
	frame: [0.09, 0.09, 0.09], title: [0.19, 0.19, 0.19], body: [0.25, 0.25, 0.25],
	name: [0.86, 0.86, 0.86], power: [1.0, 0.71, 0.2], meterBg: [0.07, 0.07, 0.07],
	meter: [0.33, 0.85, 0.36]
};
const TITLE_H = 20, DEVICE_H = 169;

function attr(b, k, d) { return b[k] === undefined ? d : b[k]; }

// a jsui or jspainter script, run in its own context with `box` (for jspainters) and the
// messages it gets at load time (e.g. "label IN" for cs_grmeter.js)
function runScript(file, mg, box, calls) {
	const log = [];
	const ctx = maxGlobals(mg, log);
	if (box) ctx.box = box;
	vm.createContext(ctx);
	vm.runInContext(fs.readFileSync(file, "utf8"), ctx, { filename: file });
	for (const c of calls || []) {
		if (typeof ctx[c.fn] !== "function") throw new Error(path.basename(file) + " has no " + c.fn + "()");
		ctx.inlet = c.inlet || 0;
		ctx[c.fn].apply(ctx, c.args);
	}
	ctx.paint();
	return mg.svg();
}

// textjustification 0/1/2 = left/centre/right; Max insets comment text by about 4 px
function textAt(mg, s, x, w, just, size) {
	const tw = textWidth(s, size, mg.bold);
	return just === 1 ? x + (w - tw) / 2 : just === 2 ? x + w - 4 - tw : x + 4;
}

function renderStrip(job) {
	const pat = JSON.parse(fs.readFileSync(job.maxpat, "utf8")).patcher;
	const boxes = pat.boxes.map(b => b.box);
	const byId = {};
	for (const b of boxes) byId[b.id] = b;
	const W = pat.devicewidth, H = DEVICE_H;
	const ox = 0, oy = TITLE_H;
	const mg = new MG(W, H + TITLE_H);
	const out = [];

	// Live's device frame: title bar with the power switch and the device name
	mg.set_source_rgba(...LIVE.frame, 1); mg.rectangle(0, 0, W, H + TITLE_H); mg.fill();
	mg.set_source_rgba(...LIVE.title, 1); mg.rectangle(0, 0, W, TITLE_H); mg.fill();
	mg.set_source_rgba(...LIVE.power, 1); mg.ellipse(6, 5, 10, 10); mg.fill();
	mg.select_font_face("Arial Bold"); mg.set_font_size(10);
	mg.set_source_rgba(...LIVE.name, 1); mg.move_to(22, 14); mg.show_text(job.title);
	mg.set_source_rgba(...LIVE.body, 1); mg.rectangle(ox, oy, W, H); mg.fill();
	out.push(mg.svg());

	// load-time messages from message boxes wired into a jsui ("label IN", "ink r g b")
	const msgsTo = {};
	for (const l of pat.lines || []) {
		const src = byId[l.patchline.source[0]], dst = byId[l.patchline.destination[0]];
		if (src && dst && src.maxclass === "message" && dst.maxclass === "jsui") {
			const a = String(src.text).split(/\s+/);
			(msgsTo[dst.id] = msgsTo[dst.id] || []).push({ fn: a[0], args: a.slice(1), inlet: l.patchline.destination[1] });
		}
	}

	// presentation objects in patcher order (background panels are drawn first, as in Max)
	const shown = boxes.filter(b => b.presentation && b.presentation_rect);
	shown.sort((a, b) => (b.background ? 1 : 0) - (a.background ? 1 : 0));
	for (const b of shown) {
		const [x, y, w, h] = b.presentation_rect;
		const g = new MG(w, h);
		const vo = (b.saved_attribute_attributes || {}).valueof || {};
		const init = (vo.parameter_initial || [0])[0];
		switch (b.maxclass) {
		case "panel": {
			const r = attr(b, "rounded", 0);
			g.set_source_rgba(...attr(b, "bgcolor", [0.2, 0.2, 0.2, 1]));
			r ? g.rectangle_rounded(0, 0, w, h, r * 2, r * 2) : g.rectangle(0, 0, w, h);
			g.fill();
			if (b.border) {
				g.set_source_rgba(...attr(b, "bordercolor", [0.4, 0.4, 0.4, 1]));
				g.set_line_width(b.border);
				r ? g.rectangle_rounded(0.5, 0.5, w - 1, h - 1, r * 2, r * 2) : g.rectangle(0.5, 0.5, w - 1, h - 1);
				g.stroke();
			}
			break;
		}
		case "comment": {
			const size = attr(b, "fontsize", 9);
			const text = (job.texts || {})[b.varname] !== undefined ? job.texts[b.varname] : b.text;
			g.select_font_face(attr(b, "fontname", "Arial")); g.set_font_size(size);
			g.set_source_rgba(...attr(b, "textcolor", [0.9, 0.9, 0.9, 1]));
			g.move_to(textAt(g, text, 0, w, attr(b, "textjustification", 0), size), size + 1);
			g.show_text(text);
			break;
		}
		case "live.tab": {
			// num_lines_presentation rows, the entries filling each row left to right
			const labels = vo.parameter_enum || [], size = attr(b, "fontsize", 8);
			const rows = Math.max(1, Math.min(labels.length, attr(b, "num_lines_presentation", 1)));
			const cols = Math.ceil((labels.length || 1) / rows), cw = w / cols, rh = h / rows;
			g.select_font_face(attr(b, "fontname", "Arial Bold")); g.set_font_size(size);
			labels.forEach((s, i) => {
				const on = i === init, x = (i % cols) * cw, y = Math.floor(i / cols) * rh;
				g.set_source_rgba(...attr(b, on ? "bgoncolor" : "bgcolor", [0.12, 0.12, 0.12, 1]));
				g.rectangle(x, y, cw, rh); g.fill();
				g.set_source_rgba(...attr(b, "bordercolor", [0.35, 0.35, 0.35, 1])); g.set_line_width(1);
				g.rectangle(x + 0.5, y + 0.5, cw - 1, rh - 1); g.stroke();
				g.set_source_rgba(...attr(b, on ? "textoncolor" : "textcolor", [0.8, 0.8, 0.8, 1]));
				g.move_to(textAt(g, s, x, cw, 1, size), y + rh / 2 + size * 0.36); g.show_text(s);
			});
			break;
		}
		case "live.text": {
			const on = b.mode === 1 && init >= 0.5;
			const size = attr(b, "fontsize", 8);
			g.set_source_rgba(...attr(b, on ? "bgoncolor" : "bgcolor", [0.12, 0.12, 0.12, 1]));
			g.rectangle_rounded(0, 0, w, h, 4, 4); g.fill();
			g.set_source_rgba(...attr(b, "bordercolor", [0.35, 0.35, 0.35, 1])); g.set_line_width(1);
			g.rectangle_rounded(0.5, 0.5, w - 1, h - 1, 4, 4); g.stroke();
			const s = on ? attr(b, "texton", b.text) : b.text;
			g.select_font_face(attr(b, "fontname", "Arial Bold")); g.set_font_size(size);
			g.set_source_rgba(...attr(b, on ? "textoncolor" : "textcolor", [0.8, 0.8, 0.8, 1]));
			g.move_to(textAt(g, s, 0, w, 1, size), h / 2 + size * 0.36); g.show_text(s);
			break;
		}
		case "live.dial": {
			if (b.jspainterfile !== "cs_knob.js") throw new Error(b.varname + ": only cs_knob.js dials are drawn");
			const range = vo.parameter_type === 2 ? vo.parameter_enum : [vo.parameter_mmin || 0, vo.parameter_mmax === undefined ? 1 : vo.parameter_mmax];
			const at = { _parameter_range: range, _parameter_exponent: [vo.parameter_exponent || 1] };
			const box = {
				getvalueof: () => init,
				getattr: k => (k in at ? at[k] : b[k] === undefined ? null : [].concat(b[k]))
			};
			runScript(path.join(job.code_dir, "cs_knob.js"), g, box);
			break;
		}
		case "jsui": {
			const calls = (msgsTo[b.id] || []).concat([{ fn: "msg_float", args: [job.gr || 0], inlet: 0 }]);
			runScript(path.join(job.code_dir, b.filename), g, null, calls);
			break;
		}
		case "fpic": {
			// a picture from the device's code folder, scaled to fit with its aspect kept
			// (autofit, forceaspect)
			const png = fs.readFileSync(path.join(job.code_dir, b.pic)).toString("base64");
			g.emit('<image width="' + n2(w) + '" height="' + n2(h) + '" preserveAspectRatio="xMinYMin ' +
				(b.forceaspect ? "meet" : "none") + '" href="data:image/png;base64,' + png + '"/>');
			break;
		}
		case "live.meter~": {
			g.set_source_rgba(...LIVE.meterBg, 1); g.rectangle(0, 0, w, h); g.fill();
			const lvl = h * 0.55;
			g.set_source_rgba(...LIVE.meter, 1); g.rectangle(1, h - lvl, w - 2, lvl - 1); g.fill();
			break;
		}
		default:
			throw new Error("no drawing for presentation object " + b.maxclass + " (" + b.id + ")");
		}
		out.push('<g transform="translate(' + n2(ox + x) + "," + n2(oy + y) + ')">' + g.svg() + "</g>");
	}
	return svgDoc(W, H + TITLE_H, out.join("\n"));
}

// ------------------------------------------------------------------ main
module.exports = { runConsole };
if (require.main !== module) return;
const spec = JSON.parse(fs.readFileSync(process.argv[2], "utf8"));
for (const job of spec.jobs) {
	try {
		const svg = job.kind === "console" ? renderConsole(job) : renderStrip(job);
		fs.writeFileSync(job.out, svg);
	} catch (e) {
		process.stderr.write(job.out + ": " + (e && e.stack || e) + "\n");
		process.exit(1);
	}
}
