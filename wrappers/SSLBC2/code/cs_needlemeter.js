// Analog gain-reduction meter (jsui): a needle on a backlit 0-20 dB scale, after the meter in
// the SSL Native Bus Compressor 2 editor.
// inlet 0: gain reduction in dB (sign ignored), from vst3host~ (IGainReductionInfo).
// inlet 1: lamp state (0..1): the backlight dims while the compressor is out.
// messages: "label <text>" sets the caption under "dB".
//
// The needle moves like a moving-coil meter: it follows the value through a one-pole lag on a
// 33 ms Task, so it glides over the 30 ms GR updates instead of stepping.

inlets = 2;
outlets = 0;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var SCALE = [0, 4, 8, 12, 16, 20];
var MAX_DB = 20, DEG_PER_DB = 5, START_DEG = -50;   // the editor's scale: 5 degrees per dB
var TICK_MS = 33, LAG_MS = 70;

var target = 0, pos = null;       // pos null: no value yet, the first one is shown at once
var lamp = 1;
var caption = "COMPRESSION";

function tick() {
	if (pos === null) return;
	var next = pos + (target - pos) * (1 - Math.exp(-TICK_MS / LAG_MS));
	if (Math.abs(target - next) < 0.01) next = target;
	if (next != pos) { pos = next; mgraphics.redraw(); }
}
var ballistics = new Task(tick, this);
ballistics.interval = TICK_MS;
ballistics.repeat();
function notifydeleted() { ballistics.cancel(); }

function msg_float(v) {
	if (inlet == 0) {
		target = Math.min(MAX_DB, Math.abs(v));
		if (pos === null) { pos = target; mgraphics.redraw(); }
	} else {
		lamp = v;
		mgraphics.redraw();
	}
}
function msg_int(v) { msg_float(v); }
function label(s) { caption = "" + s; mgraphics.redraw(); }

function rad(db) { return (START_DEG + db * DEG_PER_DB) * Math.PI / 180; }
function mix(a, b, t) { return a + (b - a) * t; }

function centred(s, x, y) {
	var w = mgraphics.text_measure(s)[0];
	mgraphics.move_to(x - w / 2, y);
	mgraphics.show_text(s);
}

function paint() {
	var s = mgraphics.size, w = s[0], h = s[1], i;
	var left = 3, top = 3, right = w - 3, bottom = h - 3;
	var cx = w / 2, cy = h * 1.15, R = Math.min(h * 0.92, w * 0.5);
	var light = lamp > 0.5 ? 1 : 0.3;

	// bezel
	mgraphics.set_source_rgba(0.043, 0.047, 0.059, 1);
	mgraphics.rectangle(0, 0, w, h);
	mgraphics.fill();

	// glass: dark at the top, blue towards the lamp
	var BANDS = 16, bh = (bottom - top) / BANDS;
	for (i = 0; i < BANDS; i++) {
		var t = (i / (BANDS - 1)) * light;
		mgraphics.set_source_rgba(mix(0.106, 0.2, t), mix(0.11, 0.25, t), mix(0.125, 0.39, t), 1);
		mgraphics.rectangle(left, top + i * bh, right - left, bh + 0.5);
		mgraphics.fill();
	}

	// lamp glow rising from the bottom edge, in layers cut off at the window
	for (var g = 0; g < 6; g++) {
		var rx = (w * 0.46) * (1 - g / 6), ry = (h * 0.34) * (1 - g / 6);
		mgraphics.set_source_rgba(0.5, 0.63, 0.88, 0.09 * light);
		mgraphics.move_to(cx - rx, bottom);
		for (i = 1; i <= 16; i++) {
			var a = Math.PI * (1 - i / 16);
			mgraphics.line_to(cx + rx * Math.cos(a), bottom - ry * Math.sin(a));
		}
		mgraphics.close_path();
		mgraphics.fill();
	}

	// scale
	mgraphics.select_font_face("Arial");
	mgraphics.set_font_size(Math.max(7.5, h * 0.105));
	mgraphics.set_line_width(1);
	for (i = 0; i < SCALE.length; i++) {
		var ang = rad(SCALE[i]), sn = Math.sin(ang), cs = Math.cos(ang);
		mgraphics.set_source_rgba(0.9, 0.91, 0.94, 0.85);
		mgraphics.move_to(cx + (R - 8) * sn, cy - (R - 8) * cs);
		mgraphics.line_to(cx + R * sn, cy - R * cs);
		mgraphics.stroke();
		mgraphics.set_source_rgba(0.95, 0.95, 0.97, 1);
		centred("" + SCALE[i], cx + (R + 7) * sn, cy - (R + 7) * cs + 3);
	}

	// caption
	mgraphics.set_source_rgba(0.95, 0.95, 0.97, 1);
	mgraphics.select_font_face("Arial Bold");
	mgraphics.set_font_size(Math.max(7.5, h * 0.1));
	centred("dB", cx, h * 0.62);
	mgraphics.select_font_face("Arial");
	mgraphics.set_font_size(Math.max(6.5, h * 0.085));
	centred(caption, cx, h * 0.75);

	// needle, from the window's bottom edge to just under the ticks
	var na = rad(pos === null ? 0 : pos), ns = Math.sin(na), nc = Math.cos(na);
	var r0 = (cy - bottom) / nc;
	mgraphics.set_source_rgba(0.95, 0.95, 0.97, 1);
	mgraphics.set_line_width(1.5);
	mgraphics.move_to(cx + r0 * ns, cy - r0 * nc);
	mgraphics.line_to(cx + (R - 2) * ns, cy - (R - 2) * nc);
	mgraphics.stroke();
}
