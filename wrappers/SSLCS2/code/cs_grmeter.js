// LED gain-reduction meter (jsui) — from ClassicStrip's cs_grmeter.js
// inlet 0: gain reduction in dB (sign ignored). In SSL4KGE this is the value the
//          SSL 4K G reports through PreSonus IGainReductionInfo (compressor + gate).
// inlet 1: bottom LED state (0..1). SSL4KGE feeds DYNAMICS IN here.
// messages: "label <text>" sets the bottom LED's caption (default "G").
//           "ink <r> <g> <b>" sets the text colour (default light, for a dark panel).

inlets = 2;
outlets = 0;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var gr = 0;
var gate = 1;
var lbl = "G";
var inkrgb = null;   // null: the light defaults below
var steps = [1, 2, 3, 4, 6, 8, 10, 14, 20];

function msg_float(v) {
	if (inlet == 0) gr = Math.abs(v); else gate = v;
	mgraphics.redraw();
}
function msg_int(v) { msg_float(v); }
function label(s) { lbl = "" + s; mgraphics.redraw(); }
function ink(r, g, b) { inkrgb = [Number(r), Number(g), Number(b)]; mgraphics.redraw(); }
function inkcolour(dflt) {
	if (inkrgb) mgraphics.set_source_rgba(inkrgb[0], inkrgb[1], inkrgb[2], 1);
	else mgraphics.set_source_rgba(dflt, dflt, dflt * 0.978, 1);
}

function led(x, y, w, h, on, r, g, b) {
	mgraphics.set_source_rgba(0.05, 0.05, 0.05, 1);
	mgraphics.rectangle(x - 1, y - 1, w + 2, h + 2);
	mgraphics.fill();
	if (on) mgraphics.set_source_rgba(r, g, b, 1);
	else mgraphics.set_source_rgba(r * 0.22, g * 0.22, b * 0.22, 1);
	mgraphics.rectangle(x, y, w, h);
	mgraphics.fill();
}

function paint() {
	var s = mgraphics.size;
	var w = s[0], h = s[1];
	var top = 12, bottom = h - 26;
	var pitch = (bottom - top) / steps.length;
	var lw = 9, lx = w - lw - 3;

	mgraphics.select_font_face("Arial Bold");
	mgraphics.set_font_size(7.5);
	inkcolour(0.9);
	mgraphics.move_to(2, 8);
	mgraphics.show_text("GR");

	for (var i = 0; i < steps.length; i++) {
		var y = top + i * pitch;
		var on = gr >= steps[i] - 0.25;
		var red = steps[i] >= 10;
		led(lx, y + 1, lw, pitch - 3, on, red ? 1.0 : 1.0, red ? 0.18 : 0.78, red ? 0.12 : 0.1);
		inkcolour(0.82);
		mgraphics.move_to(1, y + pitch - 3);
		mgraphics.show_text("" + steps[i]);
	}

	// bottom LED (green = on)
	inkcolour(0.82);
	mgraphics.move_to(1, h - 4);
	mgraphics.show_text(lbl);
	led(lx, h - 13, lw, 9, gate > 0.9, 0.2, 0.95, 0.35);
}
