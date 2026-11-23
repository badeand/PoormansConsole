// ClassicStrip – console-style knob painter for live.dial (@jspainterfile cs_knob.js)
// Cap colour comes from the dial's activedialcolor attribute, scale ticks from its tricolor,
// the rim round the cap from its dialcolor (an orange, blue or green ring marks an input,
// output or mix knob) and the needle from its needlecolor on a dark cap or its
// activeneedlecolor on a light one (docs/knob-style-guide.md). The choice is made here, at
// paint time, because a model switch can recolour the caps.
// jspainter files must NOT call mgraphics.init(); the host object owns the context.
// If anything here fails, we fall back to the stock live.dial drawing so a knob never disappears.

function first(v, d) {
	if (v === undefined || v === null) return d;
	if (typeof v === "object" && v.length !== undefined) return v.length ? v[0] : d;
	return v;
}

function num(v, d) {
	v = first(v, d);
	v = Number(v);
	return isNaN(v) ? d : v;
}

function norm() {
	var v = num(box.getvalueof(), 0);
	var mn = 0, mx = 1, e = 1;
	var r = null;
	try { r = box.getattr("_parameter_range"); } catch (err) {}
	if (r && r.length >= 2) {
		if (r.length > 2 || isNaN(Number(r[0]))) { mn = 0; mx = r.length - 1; }   // enum: list of labels
		else { mn = Number(r[0]); mx = Number(r[1]); }
	}
	try { e = num(box.getattr("_parameter_exponent"), 1); } catch (err) {}
	if (!e) e = 1;
	var n = (mx != mn) ? (v - mn) / (mx - mn) : 0;
	n = Math.max(0, Math.min(1, n));
	if (e != 1) n = Math.pow(n, 1 / e);
	return n;
}

function tickcolour() {
	var c = null;
	try { c = box.getattr("tricolor"); } catch (err) {}
	if (!c || c.length < 3) return [0.88, 0.88, 0.86, 0.85];
	return [Number(c[0]), Number(c[1]), Number(c[2]), c.length > 3 ? Number(c[3]) : 1];
}

function attrcolour(name, d) {
	var c = null;
	try { c = box.getattr(name); } catch (err) {}
	if (!c || c.length < 3) return d;
	return [Number(c[0]), Number(c[1]), Number(c[2]), 1];
}

function capcolour() {
	var c = null;
	try { c = box.getattr("activedialcolor"); } catch (err) {}
	if (!c || c.length < 3) return [0.55, 0.55, 0.55, 1];
	return [Number(c[0]), Number(c[1]), Number(c[2]), 1];
}

// live.dial in "Large" appearance paints into a fixed area (~51x44 px) anchored at the box's
// top-left corner, whatever the box size, and the real box size isn't reliably readable here.
// So the build script passes each knob's intended diameter in the (otherwise unused, since
// name/number are hidden) fontsize attribute. Fallback: the paint area itself.
var _posted = 0;
function boxsize() {
	var s = mgraphics.size;
	var d = 0;
	try { d = num(box.getattr("fontsize"), 0); } catch (err) {}
	if (!(d >= 12)) d = Math.min(s[0], s[1]);
	d = Math.min(d, s[0], s[1]);
	if (_posted < 2) {
		_posted++;
		post("cs_knob: paint area " + s[0] + "x" + s[1] + ", knob " + d + "\n");
	}
	return [d, d];
}

function drawknob() {
	var s = boxsize();
	var w = s[0], h = s[1];
	var cx = w / 2, cy = h / 2;
	var R = Math.min(w, h) / 2 - 1;
	var n = norm();
	var cap = capcolour();
	var deg = Math.PI / 180;
	var i, a, r0;

	// scale ticks (7:30 -> 4:30, 270 degrees)
	mgraphics.set_line_width(1);
	var tc = tickcolour();
	mgraphics.set_source_rgba(tc[0], tc[1], tc[2], tc[3]);
	for (i = 0; i <= 10; i++) {
		a = (135 + i * 27) * deg;
		r0 = (i == 0 || i == 5 || i == 10) ? R - 3.5 : R - 2;
		mgraphics.move_to(cx + Math.cos(a) * r0, cy + Math.sin(a) * r0);
		mgraphics.line_to(cx + Math.cos(a) * R, cy + Math.sin(a) * R);
		mgraphics.stroke();
	}

	// skirt + drop shadow
	var rs = R - 4;
	mgraphics.set_source_rgba(0, 0, 0, 0.45);
	mgraphics.ellipse(cx - rs + 1, cy - rs + 1.5, rs * 2, rs * 2);
	mgraphics.fill();
	var rim = attrcolour("dialcolor", [0.12, 0.12, 0.13, 1]);
	mgraphics.set_source_rgba(rim[0], rim[1], rim[2], 1);
	mgraphics.ellipse(cx - rs, cy - rs, rs * 2, rs * 2);
	mgraphics.fill();

	// shadow on the lower right of the ring (light from the upper left, as for the cap's
	// highlight): overlapping translucent arcs round 45 degrees, darkest in the middle.
	// Same as ringShade in pmc_console_template.js.
	var rc = rs * 0.78;
	var spans = [90, 60, 30], k;
	mgraphics.set_line_width(rs - rc + 1);
	mgraphics.set_source_rgba(0, 0, 0, 0.14);
	for (k = 0; k < spans.length; k++) {
		mgraphics.new_path();
		mgraphics.arc(cx, cy, (rs + rc) / 2 - 0.5, (45 - spans[k]) * deg, (45 + spans[k]) * deg);
		mgraphics.stroke();
	}

	// coloured cap
	mgraphics.set_source_rgba(cap[0], cap[1], cap[2], 1);
	mgraphics.ellipse(cx - rc, cy - rc, rc * 2, rc * 2);
	mgraphics.fill();
	// simple highlight (no gradients, keeps it portable)
	mgraphics.set_source_rgba(1, 1, 1, 0.16);
	mgraphics.ellipse(cx - rc * 0.75, cy - rc * 0.85, rc * 1.1, rc * 0.9);
	mgraphics.fill();

	// pointer
	a = (135 + n * 270) * deg;
	mgraphics.set_line_width(Math.max(1.5, R * 0.12));
	var light = 0.3 * cap[0] + 0.59 * cap[1] + 0.11 * cap[2] > 0.55;
	var nc = light ? attrcolour("activeneedlecolor", [0.07, 0.07, 0.08, 1])
		: attrcolour("needlecolor", [0.97, 0.97, 0.95, 1]);
	mgraphics.set_source_rgba(nc[0], nc[1], nc[2], 1);
	mgraphics.move_to(cx + Math.cos(a) * rs * 0.15, cy + Math.sin(a) * rs * 0.15);
	mgraphics.line_to(cx + Math.cos(a) * (rs - 1), cy + Math.sin(a) * (rs - 1));
	mgraphics.stroke();
}

function paint() {
	try {
		drawknob();
	} catch (err) {
		post("cs_knob.js: " + err + " – falling back to default dial\n");
		mgraphics.parentpaint();
	}
}
