// Tests the console's scrolling device area (PoormansConsole/other/pmc_console_template.js):
// in a window too short for every device, the headers and meters stay at the top, MIX stays
// at the bottom, and only the device blocks between them scroll. Runs the generated
// PoormansConsole/code/pmc_console.js against the fake Live Set of scripts/catalogue_render.js,
// with a fake console window. Run after the console build:
//   node scripts/test_console_scroll.js [<picture.svg>]   (draws a scrolled console there)
"use strict";
const assert = require("assert");
const fs = require("fs");
const path = require("path");
const vm = require("vm");
const { execFileSync } = require("child_process");
const { runConsole } = require("./catalogue_render.js");

const REPO = path.dirname(__dirname);
const CONSOLE_JS = path.join(REPO, "PoormansConsole", "code", "pmc_console.js");

const DEV = JSON.parse(execFileSync("python3", ["-c", `
import json, sys
sys.path.insert(0, "scripts")
import build_catalogue as cat
prs = {d["profile"]["id"]: d["profile"] for d in cat.load_devices()}
print(json.dumps({k: cat.fake_device(prs[k]) for k in ("ssl4kge", "fg2a", "live_compressor")}))
`], { cwd: REPO, encoding: "utf8" }));

function track(name, devs) {
	return { name, color: 0x5480E4, devices: devs.map(d => DEV[d]) };
}

// a console with a tall column (three devices) and a window `winH` high (0: never opened)
function run(winH) {
	const r = runConsole({
		console_js: CONSOLE_JS,
		tracks: [track("Vox", ["ssl4kge", "fg2a", "live_compressor"]), track("Bass", ["fg2a"])],
		returns: [{ name: "Rev", devices: [] }, { name: "Dly", devices: [] }]
	});
	const get = expr => vm.runInContext(expr, r.ctx);
	r.get = get;
	r.box = { rect: [0, 0, 0, 0] };
	r.ctx.box = r.box;
	r.win = { visible: 1, size: [800, winH || 2000], title: "" };
	r.ctx.patcher = { wind: r.win };
	if (winH) r.ctx.watchWindow();
	return r;
}

// the window resized by hand to height h
function resize(r, h) {
	r.win.size = [r.win.size[0], h];
	r.ctx.watchWindow();
}

const tests = {
	"a window tall enough: nothing scrolls, MIX right under the devices"() {
		const r = run(0);
		resize(r, r.get("totalH + 50"));
		assert.strictEqual(r.get("scrollMax"), 0);
		assert.strictEqual(r.get("mixY"), r.get("devEnd"));
		assert.strictEqual(r.box.rect[3], r.get("totalH"), "the jsui is as tall as its content");
		assert.strictEqual(r.box.rect[2], r.get("cols.length * STRIP_W + 2 * PAD"), "no scroll bar gutter");
	},

	"a short window: the jsui fits it, MIX at its bottom, the devices scroll"() {
		const r = run(0);
		const full = r.get("totalH");
		resize(r, full - 200);
		assert.strictEqual(r.box.rect[3], full - 200, "the jsui is as tall as the window");
		assert.strictEqual(r.get("mixY + MIX_SEC.h + PAD"), full - 200, "MIX ends at the window's bottom");
		assert.strictEqual(r.get("scrollMax"), 200);
		assert.strictEqual(r.box.rect[2], r.get("cols.length * STRIP_W + 2 * PAD + SCROLL_W"), "a gutter for the scroll bar");
		// the fader and the sends are in reach at the bottom, the header at the top
		const fader = r.get("MIX_CELLS.filter(function (c) { return c.kind == 'fader'; })[0]");
		const h = r.get("hit(PAD + 10, mixY + " + (fader.y + 30) + ")");
		assert.strictEqual(h.cell.kind, "fader");
		const send = r.get("hit(PAD + 10, mixY + SEC_HEAD + 5)");
		assert.strictEqual(send.cell.kind, "send");
		assert.ok(r.get("hit(PAD + 10, GRP_Y + 5).head"), "the header");
	},

	"a window shorter than header + MIX: the device area keeps its minimum"() {
		const r = run(0);
		resize(r, 100);
		assert.strictEqual(r.get("mixY"), r.get("TOP_Y + MIN_DEV_H"));
		assert.strictEqual(r.box.rect[3], r.get("TOP_Y + MIN_DEV_H + MIX_SEC.h + PAD"));
	},

	"scrolled: a click in the device area hits the device under it, not under the header"() {
		const r = run(0);
		resize(r, r.get("totalH - 200"));
		const third = r.get("cols[0].strips[2].y");      // the compressor's title bar (content y)
		r.ctx.scrollTo(150);
		assert.strictEqual(r.get("scrollY"), 150);
		const h = r.get("hit(PAD + 20, " + (third - 150 + 5) + ")");
		assert.ok(h && h.dev, "a title bar");
		assert.strictEqual(h.st, r.get("cols[0].strips[2]"));
		// above TOP_Y (the meter band) nothing scrolled underneath is hit
		assert.strictEqual(r.get("hit(PAD + 20, TOP_Y - 2)"), null);
		// a knob's cell offset is where it's drawn (for the value popup)
		const st = r.get("cols[0].strips[0]"), knob = st.lay.cells.filter(c => c.kind == "knob").pop();
		const hk = r.get("hit(PAD + " + (knob.x + 5) + ", " + (st.y + knob.y + 5 - 150) + ")");
		if (hk) assert.strictEqual(hk.oy, st.y - 150);
	},

	"scrolling stays inside the content"() {
		const r = run(0);
		resize(r, r.get("totalH - 200"));
		r.ctx.scrollTo(-30);
		assert.strictEqual(r.get("scrollY"), 0);
		r.ctx.scrollTo(9999);
		assert.strictEqual(r.get("scrollY"), 200);
	},

	"the mouse wheel scrolls the device area"() {
		const r = run(0);
		resize(r, r.get("totalH - 200"));
		r.ctx.onwheel(50, 200, 0, -1);
		assert.strictEqual(r.get("scrollY"), r.get("WHEEL_PX"));
		r.ctx.onwheel(50, 200, 0, 1);
		assert.strictEqual(r.get("scrollY"), 0);
	},

	"dragging the scroll bar's thumb to the bottom scrolls to the end"() {
		const r = run(0);
		resize(r, r.get("totalH - 200"));
		const b = r.get("scrollBar()");
		r.ctx.onclick(b.x + 2, b.ty + 3, 1);
		r.ctx.ondrag(b.x + 2, b.ty + 3 + b.h, 1);
		assert.strictEqual(r.get("scrollY"), 200);
		r.ctx.ondrag(b.x + 2, b.ty + 3 + b.h, 0);       // released
		assert.strictEqual(r.get("drag"), null);
		// a click low in the trough jumps there
		r.ctx.scrollTo(0);
		r.ctx.onclick(b.x + 2, b.y + b.h - 2, 1);
		assert.strictEqual(r.get("scrollY"), 200);
	},

	"the window grown back: no more scrolling, the scroll position reset"() {
		const r = run(0);
		resize(r, r.get("totalH - 200"));
		r.ctx.scrollTo(120);
		resize(r, r.get("totalH + 10"));
		assert.strictEqual(r.get("scrollMax"), 0);
		assert.strictEqual(r.get("scrollY"), 0);
		assert.strictEqual(r.get("scrollBar()"), null);
	},

	"folding devices shortens the content and the scrolling with it"() {
		const r = run(0);
		resize(r, r.get("totalH - 200"));
		r.ctx.scrollTo(200);
		r.ctx.setFold(r.get("cols[0].strips[0].dev"), 1);
		assert.ok(r.get("scrollMax") < 200);
		assert.ok(r.get("scrollY <= scrollMax"));
	},

	"fit sizes the window to everything, up to MAX_WIN_H, and scrolls the rest"() {
		const r = run(0);
		r.win.size = [100, 100];
		r.ctx.fit();
		assert.strictEqual(r.win.size[1], Math.min(r.get("totalH"), r.get("MAX_WIN_H")));
		assert.strictEqual(r.box.rect[3], r.win.size[1]);
	},

	"it draws scrolled"() {
		const r = run(0);
		resize(r, r.get("totalH - 200"));
		r.ctx.scrollTo(90);
		r.ctx.mgraphics.size = [r.box.rect[2], r.box.rect[3]];
		r.ctx.paint();
		const out = process.argv[2];
		if (out) {
			const mg = r.ctx.mgraphics;
			fs.writeFileSync(out, '<svg xmlns="http://www.w3.org/2000/svg" width="' + mg.size[0] + '" height="' +
				mg.size[1] + '" font-family="Arial, Helvetica, sans-serif">\n' + mg.svg() + "\n</svg>\n");
		}
	}
};

let failed = 0;
for (const [name, fn] of Object.entries(tests)) {
	try { fn(); console.log("ok   " + name); }
	catch (e) { failed++; console.log("FAIL " + name + "\n     " + (e.stack || e).toString().split("\n").slice(0, 3).join("\n     ")); }
}
console.log(failed ? failed + " failed" : "all passed");
process.exit(failed ? 1 : 0);
