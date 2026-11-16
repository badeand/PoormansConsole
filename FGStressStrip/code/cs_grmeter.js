// LED gain-reduction meter (jsui) — from ClassicStrip's cs_grmeter.js
// inlet 0: gain reduction in dB (sign ignored). In SSL4KGStrip this is the value the
//          SSL 4K G reports through PreSonus IGainReductionInfo (compressor + gate).
// inlet 1: bottom LED state (0..1). SSL4KGStrip feeds DYNAMICS IN here.
// messages: "label <text>" sets the bottom LED's caption (default "G").

inlets = 2;
outlets = 0;

mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var gr = 0;
var gate = 1;
var lbl = "G";
var steps = [1, 2, 3, 4, 6, 8, 10, 14, 20];

function msg_float(v) {
	if (inlet == 0) gr = Math.abs(v); else gate = v;
	mgraphics.redraw();
}
function msg_int(v) { msg_float(v); }
function label(s) { lbl = "" + s; mgraphics.redraw(); }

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
	mgraphics.set_source_rgba(0.9, 0.9, 0.88, 1);
	mgraphics.move_to(2, 8);
	mgraphics.show_text("GR");

	for (var i = 0; i < steps.length; i++) {
		var y = top + i * pitch;
		var on = gr >= steps[i] - 0.25;
		var red = steps[i] >= 10;
		led(lx, y + 1, lw, pitch - 3, on, red ? 1.0 : 1.0, red ? 0.18 : 0.78, red ? 0.12 : 0.1);
		mgraphics.set_source_rgba(0.82, 0.82, 0.8, 1);
		mgraphics.move_to(1, y + pitch - 3);
		mgraphics.show_text("" + steps[i]);
	}

	// bottom LED (green = on)
	mgraphics.set_source_rgba(0.82, 0.82, 0.8, 1);
	mgraphics.move_to(1, h - 4);
	mgraphics.show_text(lbl);
	led(lx, h - 13, lw, 9, gate > 0.9, 0.2, 0.95, 0.35);
}
