#!/usr/bin/env python3
"""
Builds PoormansConsole.amxd: a Max for Live audio effect for the Master track that opens a
floating console window showing every supported channel strip in the Live Set.

  live.thisdevice -> "init" -> [p PoormansConsole] -> jsui pmc_console.js (Live API scan/observe)
  OPEN button -> pcontrol -> opens the [p PoormansConsole] window ("fit" sizes it first)
  [r pmc_meter] <- strips send "<device id> <dB>"     jsui -> messnamed pmc_cmd "editor <id>"

Native Live devices (Compressor, EQ Eight, ...) are profiles with "native": [class_name], written
with the Live API's parameter names and not checked at build time.

Max strip types are profiles/*.json, written with parameter LONGnames. The build checks them
against the strip's own patcher ("source"), reads each knob's exponent from it, and
translates the names to the SHORTnames the Live API reports, so a renamed parameter fails
here instead of silently disappearing from the console.

Usage: python3 other/build_console.py
  writes PoormansConsole.amxd (frozen), code/pmc_console.js, patchers/PoormansConsole.maxpat
"""
import glob, json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
CODE = os.path.join(ROOT, "code")
sys.path.insert(0, os.path.join(os.path.dirname(ROOT), "shared"))
import m4l  # noqa: E402

DEVICE_W, DEVICE_H = 170, 169
WIN_W, WIN_H = 600, 400          # initial window; the jsui resizes it to fit the strips


def rgba(h, a=1.0):
    h = h.lstrip("#")
    return [int(h[i:i + 2], 16) / 255.0 for i in (0, 2, 4)] + [a]


BG, SECTION, BORDER = rgba("#2b2e31"), rgba("#35393d"), rgba("#4a4f55")
TEXT, TEXT_DIM = rgba("#e8e6df"), rgba("#a9a8a2")

# =============================================================== profiles
profiles = []
for path in sorted(glob.glob(os.path.join(ROOT, "profiles", "*.json"))):
    pr = json.load(open(path, encoding="utf-8"))
    if pr.get("native"):
        # Native Live device: matched by class_name, written with the names the Live API
        # reports. There's no patcher to check them against: the console posts the device's
        # real parameter names when a profile name isn't found.
        if "source" in pr:
            sys.exit("%s: a native profile has no source" % os.path.basename(path))
        if isinstance(pr["native"], str):
            pr["native"] = [pr["native"]]
        for sec in pr["sections"]:
            for row in sec["rows"]:
                if any(it.get("meter") for it in row):
                    sys.exit("%s: native devices can't send meters" % os.path.basename(path))
        pr["match"], pr["exp"] = [], {}
        profiles.append(pr)
        continue
    src = os.path.normpath(os.path.join(ROOT, pr.pop("source")))
    if not os.path.exists(src):
        sys.exit("%s: source patcher %s not found (build that device first)" % (path, src))
    params = m4l.device_params(src)
    used = set(pr["match"])
    for sec in pr["sections"]:
        if sec.get("enable"):
            used.add(sec["enable"])
        for row in sec["rows"]:
            for it in row:
                if it.get("knob") or it.get("button"):
                    used.add(it.get("knob") or it.get("button"))
    missing = sorted(n for n in used if n not in params)
    if missing:
        sys.exit("%s: parameters not in %s: %s" % (os.path.basename(path), src, ", ".join(missing)))
    hidden = sorted(n for n in used if not params[n]["visible"])
    if hidden:
        sys.exit("%s: parameters not visible to the Live API (Stored Only/Hidden): %s"
                 % (os.path.basename(path), ", ".join(hidden)))
    # The Live API names a DeviceParameter by its SHORT name. Profiles use longnames for
    # readability; translate them here, and require the short names to be unique.
    shorts = {}
    for ln, v in params.items():
        if v["visible"]:
            shorts.setdefault(v["short"], []).append(ln)
    dup = sorted("%s (%s)" % (sn, ", ".join(lns)) for sn, lns in shorts.items() if len(lns) > 1)
    if dup:
        sys.exit("%s: shortnames not unique in %s: %s" % (os.path.basename(path), src, "; ".join(dup)))
    api = lambda ln: params[ln]["short"]
    pr["match"] = [api(n) for n in pr["match"]]
    exp = {}
    for sec in pr["sections"]:
        if sec.get("enable"):
            sec["enable"] = api(sec["enable"])
        for row in sec["rows"]:
            for it in row:
                for k in ("knob", "button"):
                    if it.get(k):
                        ln = it[k]
                        it[k] = api(ln)
                        if k == "knob" and params[ln]["exp"] not in (None, 1, 1.0):
                            exp[it[k]] = params[ln]["exp"]
    pr["exp"] = exp
    profiles.append(pr)
if not profiles:
    sys.exit("no profiles/*.json")

tmpl = open(os.path.join(HERE, "pmc_console_template.js"), encoding="utf-8").read()
os.makedirs(CODE, exist_ok=True)
with open(os.path.join(CODE, "pmc_console.js"), "w", encoding="utf-8") as f:
    f.write(tmpl.replace("/*PROFILES*/", "var PROFILES = " + json.dumps(profiles, ensure_ascii=False) + ";"))


# =============================================================== patcher helpers
class Patch:
    def __init__(self):
        self.boxes, self.lines, self.n = [], [], 0

    def add(self, box):
        self.n += 1
        box.setdefault("id", "obj-%d" % self.n)
        self.boxes.append({"box": box})
        return box["id"]

    def link(self, a, ao, b, bi):
        self.lines.append({"patchline": {"source": [a, ao], "destination": [b, bi]}})

    def obj(self, text, ninl, nout, x, y, w=None, outtype=None, **kw):
        b = {"maxclass": "newobj", "text": text, "numinlets": ninl, "numoutlets": nout,
             "outlettype": outtype if outtype is not None else [""] * nout,
             "patching_rect": [x, y, w or max(60, 7 * len(text)), 22]}
        b.update(kw)
        return self.add(b)

    def msg(self, text, x, y):
        return self.add({"maxclass": "message", "text": text, "numinlets": 2, "numoutlets": 1,
                         "outlettype": [""], "patching_rect": [x, y, max(50, 7 * len(text)), 22]})


def patcher_dict(p, rect, presentation=True, **extra):
    d = {
        "fileversion": 1,
        "appversion": {"major": 9, "minor": 0, "revision": 0, "architecture": "x64", "modernui": 1},
        "classnamespace": "box", "rect": rect, "bglocked": 0,
        "openinpresentation": 1 if presentation else 0,
        "default_fontsize": 10.0, "default_fontface": 0, "default_fontname": "Arial Bold",
        "gridonopen": 1, "gridsize": [8.0, 8.0], "gridsnaponopen": 1,
        "toolbarvisible": 0, "lefttoolbarpinned": 0, "toptoolbarpinned": 0,
        "righttoolbarpinned": 0, "bottomtoolbarpinned": 0, "toolbars_unpinned_last_save": 0,
        "tallnewobj": 0, "boxanimatetime": 200, "enablehscroll": 1, "enablevscroll": 1,
        "description": "", "digest": "", "tags": "", "style": "", "subpatcher_template": "",
        "assistshowspatchername": 0, "boxes": p.boxes, "lines": p.lines,
    }
    d.update(extra)
    return d


# =============================================================== console window subpatcher
sub = Patch()
s_in = sub.add({"maxclass": "inlet", "numinlets": 0, "numoutlets": 1, "outlettype": [""],
                "patching_rect": [20, 720, 30, 30]})
s_rcv = sub.obj("r pmc_meter", 1, 1, 80, 720, w=80)
s_ui = sub.add({"maxclass": "jsui", "filename": "pmc_console.js", "numinlets": 1, "numoutlets": 1,
                "outlettype": [""], "parameter_enable": 0, "border": 0, "varname": "console",
                "patching_rect": [0, 0, WIN_W, WIN_H],
                "presentation": 1, "presentation_rect": [0, 0, WIN_W, WIN_H]})
s_out = sub.add({"maxclass": "outlet", "numinlets": 1, "numoutlets": 0,
                 "patching_rect": [20, 780, 30, 30]})
sub.link(s_in, 0, s_ui, 0)
sub.link(s_rcv, 0, s_ui, 0)
sub.link(s_ui, 0, s_out, 0)
sub_patcher = patcher_dict(sub, [120, 120, 120 + WIN_W, 120 + WIN_H], bgcolor=rgba("#1e2023"),
                           editing_bgcolor=rgba("#1e2023"))

# =============================================================== device
P = Patch()
X = 40
plugin = P.obj("plugin~", 2, 2, X, 20, outtype=["signal", "signal"])
plugout = P.obj("plugout~", 2, 0, X, 80, outtype=[])
P.link(plugin, 0, plugout, 0)
P.link(plugin, 1, plugout, 1)

win = P.add({"maxclass": "newobj", "text": "p PoormansConsole", "numinlets": 1, "numoutlets": 1,
             "outlettype": [""], "patching_rect": [X + 200, 260, 130, 22], "varname": "consolewin",
             "patcher": sub_patcher, "saved_object_attributes": {"description": "", "digest": "",
                                                                 "globalpatchername": "", "tags": ""}})
pc = P.obj("pcontrol", 1, 1, X + 200, 220, w=70)
P.link(pc, 0, win, 0)

thisdev = P.obj("live.thisdevice", 1, 3, X + 360, 140, w=100, outtype=["bang", "int", "int"])
initm = P.msg("init", X + 360, 180)
P.link(thisdev, 0, initm, 0)
P.link(initm, 0, win, 0)


def panel(rect, color, border=None, rounded=0):
    b = {"maxclass": "panel", "numinlets": 1, "numoutlets": 0, "background": 1,
         "patching_rect": [rect[0] + 600, rect[1] + 400, rect[2], rect[3]],
         "presentation": 1, "presentation_rect": rect, "bgcolor": color, "rounded": rounded,
         "mode": 0, "ignoreclick": 1}
    if border:
        b["border"] = 1
        b["bordercolor"] = border
    return P.add(b)


def comment(text, rect, size=9.0, color=TEXT, bold=True, **kw):
    b = {"maxclass": "comment", "text": text, "numinlets": 1, "numoutlets": 0,
         "patching_rect": [rect[0] + 600, rect[1] + 600, rect[2], rect[3]],
         "presentation": 1, "presentation_rect": rect, "fontsize": size,
         "fontname": "Arial Bold" if bold else "Arial", "textcolor": color, "textjustification": 1}
    b.update(kw)
    return P.add(b)


def button(text, rect, y):
    return P.add({
        "maxclass": "live.text", "mode": 0, "parameter_enable": 0, "varname": text.lower(),
        "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""],
        "patching_rect": [X, y, rect[2], rect[3]], "presentation": 1, "presentation_rect": rect,
        "text": text, "texton": text, "fontname": "Arial Bold", "fontsize": 9.0,
        "bgcolor": rgba("#1f2124"), "bgoncolor": rgba("#f0eee6"),
        "activebgcolor": rgba("#1f2124"), "activebgoncolor": rgba("#f0eee6"),
        "bordercolor": rgba("#5a5f66"), "focusbordercolor": rgba("#8a9099"),
        "textcolor": TEXT, "textoncolor": rgba("#111111"),
        "activetextcolor": TEXT, "activetextoncolor": rgba("#111111")})


panel([0, 0, DEVICE_W, DEVICE_H], BG)
panel([4, 4, DEVICE_W - 8, DEVICE_H - 8], SECTION, BORDER, rounded=6)
comment("POORMANS", [4, 14, DEVICE_W - 8, 16], size=12.0)
comment("CONSOLE", [4, 30, DEVICE_W - 8, 16], size=12.0)
openb = button("OPEN CONSOLE", [20, 62, DEVICE_W - 40, 26], 300)
scanb = button("RESCAN", [45, 98, DEVICE_W - 90, 18], 340)
status = comment("-", [4, 130, DEVICE_W - 8, 14], size=9.0, color=TEXT_DIM, bold=False, varname="status")

# OPEN: open/bring the window to front, then size it to the strips
open_t = P.obj("t b b", 1, 2, X, 380, w=50, outtype=["bang", "bang"])
open_m = P.msg("open", X, 420)
fit_m = P.msg("fit", X + 60, 420)
defer = P.obj("deferlow", 1, 1, X + 60, 450, w=60)
P.link(openb, 0, open_t, 0)
P.link(open_t, 1, open_m, 0)     # right first: open the window ...
P.link(open_t, 0, fit_m, 0)      # ... then size it (its window object only exists while open)
P.link(open_m, 0, pc, 0)
P.link(fit_m, 0, defer, 0)
P.link(defer, 0, win, 0)

scan_t = P.obj("t b", 1, 1, X + 120, 380, w=40, outtype=["bang"])
scan_m = P.msg("scan", X + 120, 420)
P.link(scanb, 0, scan_t, 0)
P.link(scan_t, 0, scan_m, 0)
P.link(scan_m, 0, win, 0)

P.link(win, 0, status, 0)      # "set <n> strips"

EMBED = [("pmc_console.js", "TEXT")]
main = {"patcher": patcher_dict(
    P, [80, 80, 1200, 800], openrect=[0.0, 0.0, float(DEVICE_W), float(DEVICE_H)],
    devicewidth=float(DEVICE_W), toolbarvisible=1,
    description="Console window for all channel strips in the Live Set (SSL4KGStrip, ...)",
    dependency_cache=[{"name": n, "bootpath": ".", "type": t, "implicit": 1} for n, t in EMBED],
    autosave=0)}

m4l.write_maxpat(os.path.join(ROOT, "patchers", "PoormansConsole.maxpat"), main)
m4l.write_amxd(os.path.join(ROOT, "PoormansConsole.amxd"), main, EMBED, CODE)
print("profiles:", ", ".join(p["id"] for p in profiles), "| boxes:", len(P.boxes))
