// Tests the console's Live group tracks (PoormansConsole/other/pmc_console_template.js): group
// bars above the headers, columns hidden while a group is folded, and a click on a bar
// folding the group in Live. Runs the generated PoormansConsole/code/pmc_console.js against
// the fake Live Set of scripts/catalogue_render.js. Run after the console build:
//   node scripts/test_console_groups.js
"use strict";
const assert = require("assert");
const path = require("path");
const vm = require("vm");
const { execFileSync } = require("child_process");
const { runConsole } = require("./catalogue_render.js");

const REPO = path.dirname(__dirname);
const CONSOLE_JS = path.join(REPO, "PoormansConsole", "code", "pmc_console.js");

// fake devices for some profiles, as the catalogue makes them
const DEV = JSON.parse(execFileSync("python3", ["-c", `
import json, sys
sys.path.insert(0, "scripts")
import build_catalogue as cat
prs = {d["profile"]["id"]: d["profile"] for d in cat.load_devices()}
print(json.dumps({k: cat.fake_device(prs[k]) for k in ("ssl4kge", "fg2a", "live_compressor")}))
`], { cwd: REPO, encoding: "utf8" }));

function track(name, devs, more) {
	return Object.assign({ name, color: 0x5480E4, devices: devs.map(d => DEV[d]) }, more || {});
}
function run(tracks) {
	const r = runConsole({ console_js: CONSOLE_JS, tracks });
	const get = expr => vm.runInContext(expr, r.ctx);
	// as JSON: arrays made in the console's context aren't this context's Arrays
	const list = expr => JSON.parse(get("JSON.stringify(" + expr + ")"));
	r.cols = () => list("cols.map(function (c) { return c.track.name; })");
	r.bars = () => list("bars.map(function (b) { return [b.g.name, b.level, b.c0, b.c1, b.g.fold]; })");
	r.get = get;
	return r;
}

const tests = {
	"no groups: no bars, the headers at the top"() {
		const r = run([track("Vox", ["ssl4kge"]), track("Bass", ["fg2a"])]);
		assert.deepStrictEqual(r.cols(), ["Vox", "Bass", "Master"]);
		assert.deepStrictEqual(r.bars(), []);
		assert.strictEqual(r.get("GRP_Y"), 0);
	},

	"an open group: one bar over its tracks' columns, the group track without a strip has none"() {
		const r = run([
			track("Vox", ["ssl4kge"]),
			track("Drums", [], { foldable: true }),
			track("Kick", ["fg2a"], { group: "Drums" }),
			track("Snare", ["live_compressor"], { group: "Drums" }),
			track("Bass", ["fg2a"])
		]);
		assert.deepStrictEqual(r.cols(), ["Vox", "Kick", "Snare", "Bass", "Master"]);
		assert.deepStrictEqual(r.bars(), [["Drums", 0, 1, 2, 0]]);
		assert.strictEqual(r.get("GRP_Y"), r.get("GRP_H"));
		assert.strictEqual(r.get("TOP_Y"), r.get("GRP_H + HEAD_H + VU_H + PAD"));
	},

	"a group track with a strip has a column inside its own bar"() {
		const r = run([
			track("Drums", ["ssl4kge"], { foldable: true }),
			track("Kick", ["fg2a"], { group: "Drums" })
		]);
		assert.deepStrictEqual(r.cols(), ["Drums", "Kick", "Master"]);
		assert.deepStrictEqual(r.bars(), [["Drums", 0, 0, 1, 0]]);
	},

	"a folded group: its tracks are hidden, and the group track has a column"() {
		const r = run([
			track("Drums", [], { foldable: true, fold: true }),
			track("Kick", ["fg2a"], { group: "Drums" }),
			track("Snare", ["live_compressor"], { group: "Drums" }),
			track("Bass", ["fg2a"])
		]);
		assert.deepStrictEqual(r.cols(), ["Drums", "Bass", "Master"]);
		assert.deepStrictEqual(r.bars(), [["Drums", 0, 0, 0, 1]]);
		assert.strictEqual(r.strips.length, 1, "the hidden tracks' devices have no strips");
	},

	"a folded group without strips has no column"() {
		const r = run([
			track("FX", [], { foldable: true, fold: true }),
			track("Riser", [], { group: "FX" }),
			track("Bass", ["fg2a"])
		]);
		assert.deepStrictEqual(r.cols(), ["Bass", "Master"]);
		assert.deepStrictEqual(r.bars(), []);
	},

	"nested groups: one row of bars per level"() {
		const r = run([
			track("Band", [], { foldable: true }),
			track("Drums", [], { foldable: true, group: "Band" }),
			track("Kick", ["fg2a"], { group: "Drums" }),
			track("Snare", ["fg2a"], { group: "Drums" }),
			track("Gtr", ["ssl4kge"], { group: "Band" }),
			track("Vox", ["ssl4kge"])
		]);
		assert.deepStrictEqual(r.cols(), ["Kick", "Snare", "Gtr", "Vox", "Master"]);
		assert.deepStrictEqual(r.bars(), [["Band", 0, 0, 2, 0], ["Drums", 1, 0, 1, 0]]);
		assert.strictEqual(r.get("GRP_Y"), 2 * r.get("GRP_H"));
	},

	"a folded group inside a group: the inner group's column, under the outer bar"() {
		const r = run([
			track("Band", [], { foldable: true }),
			track("Drums", [], { foldable: true, fold: true, group: "Band" }),
			track("Kick", ["fg2a"], { group: "Drums" }),
			track("Gtr", ["ssl4kge"], { group: "Band" })
		]);
		assert.deepStrictEqual(r.cols(), ["Drums", "Gtr", "Master"]);
		assert.deepStrictEqual(r.bars(), [["Band", 0, 0, 1, 0], ["Drums", 1, 0, 0, 1]]);
	},

	"a folded outer group hides the groups inside it"() {
		const r = run([
			track("Band", [], { foldable: true, fold: true }),
			track("Drums", ["ssl4kge"], { foldable: true, group: "Band" }),
			track("Kick", ["fg2a"], { group: "Drums" })
		]);
		assert.deepStrictEqual(r.cols(), ["Band", "Master"]);
		assert.deepStrictEqual(r.bars(), [["Band", 0, 0, 0, 1]]);
	},

	"a click on a group bar folds the group in Live and shows it at once"() {
		const r = run([
			track("Drums", [], { foldable: true }),
			track("Kick", ["fg2a"], { group: "Drums" }),
			track("Snare", ["fg2a"], { group: "Drums" })
		]);
		const gid = r.get("bars[0].g.id");
		r.ctx.onclick(r.get("PAD + STRIP_W + 10"), r.get("GRP_H / 2"), 1);
		assert.strictEqual(r.live.objs[gid].fold_state, 1, "fold_state set in Live");
		assert.deepStrictEqual(r.cols(), ["Drums", "Master"]);
		// and a click on the folded bar unfolds it
		r.ctx.onclick(r.get("PAD + 10"), r.get("GRP_H / 2"), 1);
		assert.strictEqual(r.live.objs[gid].fold_state, 0);
		assert.deepStrictEqual(r.cols(), ["Kick", "Snare", "Master"]);
	},

	"a group folded or unfolded in Live is found by polling, not by observing fold_state"() {
		const r = run([
			track("Drums", [], { foldable: true }),
			track("Kick", ["fg2a"], { group: "Drums" })
		]);
		assert.deepStrictEqual(r.live.unobservable, [], "Live can't observe fold_state (\"property cannot be listened to\")");
		// pollFolds() is the 250 ms poll's whole job. It must rescan by itself: a debounced
		// requestScan() would be pushed back by every poll and never run.
		const gid = r.get("bars[0].g.id");
		const before = r.get("cols[0]");
		r.ctx.pollFolds();
		assert.strictEqual(r.get("cols[0]"), before, "no change, no rescan");
		r.live.objs[gid].fold_state = 1;            // folded in Live
		r.ctx.pollFolds();
		assert.deepStrictEqual(r.cols(), ["Drums", "Master"]);
		r.live.objs[gid].fold_state = 0;            // unfolded in Live
		r.ctx.pollFolds();
		assert.deepStrictEqual(r.cols(), ["Kick", "Master"]);
	},

	"the headers and controls are hit below the bars"() {
		const r = run([
			track("Drums", [], { foldable: true }),
			track("Kick", ["fg2a"], { group: "Drums" })
		]);
		const y = r.get("GRP_Y + 5");
		assert.ok(r.get("hit(PAD + 10, " + y + ").head"), "the track header starts under the bar");
		assert.ok(r.get("hit(PAD + 10, GRP_H / 2).bar"), "the bar is above it");
		r.ctx.paint();      // and it draws
	}
};

let failed = 0;
for (const [name, fn] of Object.entries(tests)) {
	try { fn(); console.log("ok   " + name); }
	catch (e) { failed++; console.log("FAIL " + name + "\n     " + (e.stack || e).toString().split("\n").slice(0, 3).join("\n     ")); }
}
console.log(failed ? failed + " failed" : "all passed");
process.exit(failed ? 1 : 0);
