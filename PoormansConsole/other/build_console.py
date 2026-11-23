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
  writes dist/PoormansConsole/PoormansConsole.amxd (frozen), code/pmc_console.js, patchers/PoormansConsole.maxpat
"""
import glob, json, os, re, shutil, subprocess, sys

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
# Live gives every device, native or Max for Live, its on/off switch as a parameter with this
# name. It isn't in a strip's patcher, so strip profiles may use it without the check. The
# console observes it for every device and deactivates the device's controls while it's off.
POWER = "Device On"

# A row is hidden while the parameter an item of it names as "show" is off (EQ Eight's band
# switches), so a device takes only the space of what it uses.

# A profile may give its device block its own colours ("colors"), e.g. the FG2A wrapper's
# light faceplate. Any key left out keeps the console's dark palette.
COLOR_KEYS = {"bg", "section", "border", "text", "dim", "tick"}
CAPS = {"red", "green", "blue", "black", "brown", "grey", "white", "gate", "orange", "navy", "lightblue"}
METER_STYLES = {"leds", "needle"}
# docs/knob-style-guide.md: a knob's "ring" marks where it sits in the signal path, its
# "needle" what a dynamics control does. The colours are in pmc_console_template.js.
RINGS = {"input", "output", "mix"}
NEEDLES = {"threshold", "ratio", "attack", "release"}


def check_roles(path, pr):
    for sec in pr["sections"]:
        for row in sec["rows"]:
            for it in row:
                for k, ok in (("ring", RINGS), ("needle", NEEDLES)):
                    if k in it and (not it.get("knob") or it[k] not in ok):
                        sys.exit("%s: %s %r on %s (knobs only; one of %s)"
                                 % (os.path.basename(path), k, it[k],
                                    it.get("knob") or it.get("button") or "a meter", ", ".join(sorted(ok))))


def check_colors(path, cols):
    for k, v in cols.items():
        if k not in COLOR_KEYS or not re.fullmatch(r"#[0-9a-fA-F]{6}", str(v)):
            sys.exit("%s: colors.%s = %r (keys %s, values #rrggbb)"
                     % (os.path.basename(path), k, v, ", ".join(sorted(COLOR_KEYS))))


def resolve_variants(path, pr, params, used, api):
    """A strip that hosts several plug-ins has "variants": the enum parameter that selects one
    and, per enum entry, the label, colours and knob caps the console shows for it."""
    v = pr["variants"]
    name = os.path.basename(path)
    if v["param"] not in used:
        sys.exit("%s: variants.param %r is not a control in the profile" % (name, v["param"]))
    labels = [it["label"] for it in v["items"]]
    if labels != params[v["param"]]["enum"]:
        sys.exit("%s: variant labels %s differ from %s's entries %s"
                 % (name, labels, v["param"], params[v["param"]]["enum"]))
    for it in v["items"]:
        check_colors(path, it["colors"])
        caps = it.get("caps", {})
        bad = sorted(k for k, c in caps.items() if k not in used or c not in CAPS)
        if bad:
            sys.exit("%s: variant %s: bad caps for %s" % (name, it["label"], ", ".join(bad)))
        it["caps"] = {api(k): c for k, c in caps.items()}
    v["param"] = api(v["param"])


profiles = []
for path in sorted(glob.glob(os.path.join(ROOT, "profiles", "*.json"))):
    pr = json.load(open(path, encoding="utf-8"))
    check_colors(path, pr.get("colors", {}))
    check_roles(path, pr)
    if pr.get("native"):
        if "variants" in pr:
            sys.exit("%s: a native profile has no variants" % os.path.basename(path))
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
                if it.get("show"):
                    used.add(it["show"])
                if it.get("meter") and it.get("style", "leds") not in METER_STYLES:
                    sys.exit("%s: unknown meter style %r" % (os.path.basename(path), it["style"]))
    used.discard(POWER)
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
    if POWER in shorts:
        sys.exit("%s: a parameter in %s has the short name %r, which Live reserves"
                 % (os.path.basename(path), src, POWER))
    api = lambda ln: ln if ln == POWER else params[ln]["short"]
    pr["match"] = [api(n) for n in pr["match"]]
    if "variants" in pr:
        resolve_variants(path, pr, params, used, api)
    exp = {}
    for sec in pr["sections"]:
        if sec.get("enable"):
            sec["enable"] = api(sec["enable"])
        for row in sec["rows"]:
            for it in row:
                if it.get("show"):
                    it["show"] = api(it["show"])
                for k in ("knob", "button"):
                    if it.get(k):
                        ln = it[k]
                        it[k] = api(ln)
                        if k == "knob" and ln != POWER and params[ln]["exp"] not in (None, 1, 1.0):
                            exp[it[k]] = params[ln]["exp"]
    pr["exp"] = exp
    profiles.append(pr)
if not profiles:
    sys.exit("no profiles/*.json")

# =============================================================== Mira remote slots
# The Mira page is a fixed bank of objects (Mira can't mirror the jsui): knob pairs, laid out
# like the console's two-wide rows, and a row of buttons. Each profile gets its slot list here:
# every row with knobs takes one pair (a lone knob leaves the pair's right slot empty), and
# every button goes to the button row. A profile that doesn't fit fails the build.
R_PAIR_COLS, R_PAIR_ROWS, R_BUTTONS = 3, 3, 8
# A remote object the jsui shows and hides is built hidden, R_HIDE_DX to the right of its place
# (outside the mira.frame), so Mira never sees one the jsui hasn't shown: not while the device
# loads, and not a slot no profile fills. The jsui works out its place from that offset.
R_HIDE_DX = 2000
R_KNOBS = 2 * R_PAIR_COLS * R_PAIR_ROWS
R_SENDS = 12                          # send dials, one per return track (Live allows 12)


def remote_slots(pr):
    knobs, buttons = [], []
    for sec in pr["sections"]:
        for row in sec["rows"]:
            ks = [[it["knob"], it.get("label", ""), it.get("cap", "grey"), it.get("ring"), it.get("needle")]
                  for it in row if it.get("knob")]
            if ks:
                knobs += ks + [None] * (2 - len(ks))
            buttons += [[it["button"], it.get("label", ""), it.get("off"), it.get("led", "red")]
                        for it in row if it.get("button")]
    if len(knobs) > R_KNOBS or len(buttons) > R_BUTTONS:
        sys.exit("%s: too many controls for the Mira remote (%d knob rows of %d, %d buttons of %d)"
                 % (pr["id"], len(knobs) // 2, R_KNOBS // 2, len(buttons), R_BUTTONS))
    return {"k": knobs + [None] * (R_KNOBS - len(knobs)),
            "b": buttons + [None] * (R_BUTTONS - len(buttons))}


for pr in profiles:
    pr["remote"] = remote_slots(pr)

# =============================================================== logo
# docs/assets/poormansconsole-logo-bare.svg (the fader emblem and wordmark on a transparent
# background) rendered to a PNG, since Max's own SVG renderer drops its text. It's shown on
# the device panel (LOGO_RECT, at twice that size: sharp on Retina screens) and in the console
# window's master column, which the jsui scales it down to.
LOGO_SVG = os.path.join(os.path.dirname(ROOT), "docs", "assets", "poormansconsole-logo-bare.svg")
LOGO_PNG = "poormansconsole-logo-bare.png"
LOGO_RECT = [8, 14, 154, 34]          # 396 x 86 logo, inside the panel's border
if not shutil.which("rsvg-convert"):
    sys.exit("rsvg-convert not found (brew install librsvg): it renders the logo")
os.makedirs(CODE, exist_ok=True)
subprocess.run(["rsvg-convert", "-w", str(2 * LOGO_RECT[2]), "-o", os.path.join(CODE, LOGO_PNG),
                LOGO_SVG], check=True)

tmpl = open(os.path.join(HERE, "pmc_console_template.js"), encoding="utf-8").read()
os.makedirs(CODE, exist_ok=True)
with open(os.path.join(CODE, "pmc_console.js"), "w", encoding="utf-8") as f:
    f.write(tmpl.replace("/*PROFILES*/", "var PROFILES = " + json.dumps(profiles, ensure_ascii=False) + ";\n"
                         + "var R_HIDE_DX = %d, R_SENDS = %d;" % (R_HIDE_DX, R_SENDS)))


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
P.add({"maxclass": "fpic", "pic": LOGO_PNG, "autofit": 1, "forceaspect": 1, "ignoreclick": 1,
       "numinlets": 1, "numoutlets": 1, "outlettype": ["jit_matrix"],
       "patching_rect": [LOGO_RECT[0] + 600, LOGO_RECT[1] + 600, LOGO_RECT[2], LOGO_RECT[3]],
       "presentation": 1, "presentation_rect": LOGO_RECT})
openb = button("OPEN CONSOLE", [20, 62, DEVICE_W - 40, 26], 300)
scanb = button("RESCAN", [20, 98, 62, 18], 340)
mirab = button("MIRA", [DEVICE_W - 82, 98, 62, 18], 500)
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

# =============================================================== Mira remote
# A mira.frame with plain Max UI objects in its own subpatcher window [p PoormansRemote]
# (MIRA opens it). In the device's own presentation, outside its visible width, Mira showed
# the tab but none of the objects. The jsui fills them through their varnames ("set" only,
# so nothing is output) and each control's output comes back to it, through the
# subpatcher's outlet, as "remote <kind> <slot> <v>". Continuous controls run 0..1000 and
# the jsui applies each parameter's taper.
R = Patch()
r_in = R.add({"maxclass": "inlet", "numinlets": 0, "numoutlets": 1, "outlettype": [""],
              "patching_rect": [20, 820, 30, 30]})
r_out = R.add({"maxclass": "outlet", "numinlets": 1, "numoutlets": 0,
               "patching_rect": [20, 1000, 30, 30]})
r_pre = [0]
R_W, R_H = 1024, 768
KW, KH, PAIR_GAP = 108, 160, 12
KX0, KY0 = 16, 72
BX0, BY0, BW = 16, KY0 + R_PAIR_ROWS * KH + 16, 84
MX0 = KX0 + R_PAIR_COLS * (2 * KW + PAIR_GAP) + 12      # MIX column


def rbox(maxclass, rect, start_hidden=False, **kw):
    x, y, w, h = rect
    if start_hidden:                  # the jsui shows it (see R_HIDE_DX)
        x += R_HIDE_DX
        kw["hidden"] = 1
    b = {"maxclass": maxclass, "patching_rect": [x, y, w, h],
         "presentation": 1, "presentation_rect": [x, y, w, h]}
    b.update(kw)
    return R.add(b)


# Mira draws every panel on top of the other objects (whatever the layer or order), so the
# remote has none, and its text is dark for the light grey background Mira draws.
R_BG, R_TEXT, R_DIM = rgba("#c0c0c0"), rgba("#1e2023"), rgba("#4a4f55")


def rtext(name, rect, size=13.0, color=R_TEXT, text=" ", just=1, start_hidden=False):
    return rbox("comment", rect, start_hidden, varname=name, text=text, numinlets=1, numoutlets=0,
                fontsize=size, fontname="Arial Bold", textcolor=color, textjustification=just)


def rcontrol(maxclass, name, rect, cmd, size=None, start_hidden=False, **kw):
    attrs = {"varname": name, "numinlets": 1, "numoutlets": 1,
             "outlettype": ["int"] if maxclass == "toggle" else [""], "parameter_enable": 0}
    if size:
        attrs["size"] = float(size)
    attrs.update(kw)
    c = rbox(maxclass, rect, start_hidden, **attrs)
    n = r_pre[0]                      # prepends in rows below the frame, out of Mira's view
    r_pre[0] += 1
    pre = R.obj("prepend remote " + cmd, 1, 1, 80 + (n % 8) * 120, R_H + 40 + (n // 8) * 30, w=110)
    R.link(c, 0, pre, 0)
    R.link(pre, 0, r_out, 0)
    return c


# as Max creates it: in the background layer, no inlets or outlets. In the foreground layer,
# Mira showed the tab but none of the objects in it.
rbox("mira.frame", [0, 0, R_W, R_H], numinlets=0, numoutlets=0, background=1, ignoreclick=1,
     tabname="Poormans Console", taborder=0, draw_tab_name=1)
rtext("mr_title", [KX0, 8, 640, 30], size=22.0, just=0, text="Poormans Console")
rtext("mr_dev", [KX0, 40, 640, 22], size=14.0, color=R_DIM, just=0)

knob_kw = dict(needlecolor=rgba("#f0eee6"), outlinecolor=rgba("#5a5f66"), bgcolor=rgba("#111214"),
               vtracking=1)
for pi in range(R_PAIR_COLS * R_PAIR_ROWS):
    px = KX0 + (pi // R_PAIR_ROWS) * (2 * KW + PAIR_GAP)    # column-major, like the console's flow
    py = KY0 + (pi % R_PAIR_ROWS) * KH
    for side in (0, 1):
        i, x = 2 * pi + side, px + side * KW
        rtext("mr_kl%d" % i, [x, py + 6, KW, 20], size=13.0, start_hidden=True)
        rcontrol("dial", "mr_kd%d" % i, [x + (KW - 80) // 2, py + 28, 80, 80], "k %d" % i, size=1001,
                 start_hidden=True, **knob_kw)
        rtext("mr_kv%d" % i, [x, py + 116, KW, 20], size=12.0, color=R_DIM, start_hidden=True)

for i in range(R_BUTTONS):
    x = BX0 + i * BW
    rcontrol("toggle", "mr_bt%d" % i, [x + (BW - 44) // 2, BY0 + 12, 44, 44], "b %d" % i,
             checkedcolor=rgba("#e8a81e"), uncheckedcolor=rgba("#3a3d41"), bgcolor=rgba("#111214"),
             start_hidden=True)
    rtext("mr_bl%d" % i, [x, BY0 + 62, BW, 20], size=12.0, start_hidden=True)

# SENDS: a row of small dials under the buttons, one per return track (A, B, ...); the jsui
# shows those the current track has
SX0, SY0, SW = KX0, BY0 + 92, 56
for i in range(R_SENDS):
    x = SX0 + i * SW
    rtext("mr_sl%d" % i, [x, SY0, SW, 18], size=12.0, start_hidden=True)
    rcontrol("dial", "mr_sd%d" % i, [x + (SW - 44) // 2, SY0 + 18, 44, 44], "send %d" % i, size=1001,
             start_hidden=True, **knob_kw)
    rtext("mr_sv%d" % i, [x, SY0 + 62, SW, 18], size=10.0, color=R_DIM, start_hidden=True)
assert SX0 + R_SENDS * SW <= MX0 and SY0 + 80 <= R_H, "send row doesn't fit the remote"

# MIX column: GR meter, the track's output meter, volume fader, SOLO, MUTE
MW = R_W - MX0 - 16
rtext("mr_grl", [MX0 + 8, KY0 + 6, 40, 20], just=0)
rbox("slider", [MX0 + 8, KY0 + 30, MW - 16, 20], varname="mr_gr", numinlets=1, numoutlets=1,
     outlettype=[""], size=1001.0, ignoreclick=1, parameter_enable=0,
     knobcolor=rgba("#e8a81e"), elementcolor=rgba("#e8a81e"), bgcolor=rgba("#0d0e0f"))
rtext("mr_grv", [MX0 + 48, KY0 + 6, MW - 56, 20], size=12.0, color=R_DIM, just=2)
rtext("mr_mix", [MX0 + 8, KY0 + 64, MW - 16, 20], text="MIX")
FY, FH = KY0 + 92, BY0 + 96 - KY0 - 92 - 40
for ch in (0, 1):
    rbox("slider", [MX0 + 12 + ch * 16, FY, 12, FH], varname="mr_vu%d" % ch, numinlets=1,
         numoutlets=1, outlettype=[""], size=1001.0, ignoreclick=1, parameter_enable=0,
         knobcolor=rgba("#3ccf5f"), elementcolor=rgba("#3ccf5f"), bgcolor=rgba("#0d0e0f"))
rcontrol("slider", "mr_vol", [MX0 + 56, FY, 56, FH], "vol 0", size=1001,
         knobcolor=rgba("#d9d7cf"), bgcolor=rgba("#060607"))
rtext("mr_volv", [MX0 + 36, FY + FH + 8, 96, 20], size=12.0, color=R_DIM)
for j, kind in enumerate(("solo", "mute")):
    y = FY + j * 100
    rcontrol("toggle", "mr_" + kind, [MX0 + MW - 72, y, 56, 56], kind + " 0",
             checkedcolor=rgba("#e8a81e" if kind == "solo" else "#e0362c"),
             uncheckedcolor=rgba("#3a3d41"), bgcolor=rgba("#111214"))
    rtext("mr_%sl" % kind, [MX0 + MW - 84, y + 60, 80, 20], size=12.0)
# PREV / NEXT: step to the neighbouring device on the same track, level with the button row.
# NEXT sits under SOLO and MUTE; the jsui hides a button with no device in its direction.
for j, kind in enumerate(("prev", "next")):
    cx = MX0 + MW - 44 - (1 - j) * 96
    rcontrol("button", "mr_" + kind, [cx - 22, BY0 + 12, 44, 44], kind + " 0",
             outlettype=["bang"], bgcolor=rgba("#111214"), outlinecolor=rgba("#3a3d41"),
             blinkcolor=rgba("#e8a81e"), start_hidden=True)
    rtext("mr_%sl" % kind, [cx - 40, BY0 + 62, 80, 20], size=12.0, start_hidden=True)
# PREV TRK / NEXT TRK: step to the neighbouring track with a strip, in the header row right of
# the track name, over the device buttons' columns; hidden with no track in that direction.
for j, kind in enumerate(("tprev", "tnext")):
    cx = MX0 + MW - 44 - (1 - j) * 96
    rcontrol("button", "mr_" + kind, [cx - 20, 8, 40, 40], kind + " 0",
             outlettype=["bang"], bgcolor=rgba("#111214"), outlinecolor=rgba("#3a3d41"),
             blinkcolor=rgba("#e8a81e"), start_hidden=True)
    rtext("mr_%sl" % kind, [cx - 44, 50, 88, 20], size=12.0, start_hidden=True)

remote_patcher = patcher_dict(R, [140, 100, 140 + R_W, 100 + R_H], presentation=False,
                              bgcolor=R_BG, editing_bgcolor=R_BG)
remotewin = P.add({"maxclass": "newobj", "text": "p PoormansRemote", "numinlets": 1, "numoutlets": 1,
                   "outlettype": [""], "patching_rect": [X + 360, 500, 130, 22],
                   "varname": "miraremote", "patcher": remote_patcher,
                   "saved_object_attributes": {"description": "", "digest": "",
                                               "globalpatchername": "", "tags": ""}})
mira_t = P.obj("t b", 1, 1, X + 200, 500, w=40, outtype=["bang"])
mira_m = P.msg("open", X + 200, 540)
mira_pc = P.obj("pcontrol", 1, 1, X + 200, 580, w=70)
P.link(mirab, 0, mira_t, 0)
P.link(mira_t, 0, mira_m, 0)
P.link(mira_m, 0, mira_pc, 0)
P.link(mira_pc, 0, remotewin, 0)
P.link(remotewin, 0, win, 0)       # "remote <kind> <slot> <v>" -> jsui

EMBED = [("pmc_console.js", "TEXT"), (LOGO_PNG, "PNG ")]
main = {"patcher": patcher_dict(
    P, [80, 80, 1200, 800], openrect=[0.0, 0.0, float(DEVICE_W), float(DEVICE_H)],
    devicewidth=float(DEVICE_W), toolbarvisible=1,
    description="Console window for all channel strips in the Live Set (SSL4KGE, ...)",
    dependency_cache=[{"name": n, "bootpath": ".", "type": t, "implicit": 1} for n, t in EMBED],
    autosave=0)}

m4l.write_maxpat(os.path.join(ROOT, "patchers", "PoormansConsole.maxpat"), main)
m4l.write_amxd(m4l.dist_path("PoormansConsole"), main, EMBED, CODE)
print("profiles:", ", ".join(p["id"] for p in profiles), "| boxes:", len(P.boxes))
