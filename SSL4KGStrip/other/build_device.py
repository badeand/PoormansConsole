#!/usr/bin/env python3
"""
Builds SSL4KGStrip.amxd (Max for Live audio effect) + patchers/SSL4KGStrip.maxpat

A ClassicStrip-style panel on top of the real SSL 4K G VST3, hosted by the vst3host~ external:

  plugin~ -> vst3host~ "SSL 4K G" -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_grmeter.js LED meter
                 |  info outlet (param / loaded ...) -> ssl_map.js -> panel (set, no feedback)
  panel live.dial/live.text -> [prepend <varname>] -> ssl_map.js -> "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

Layout, palette, knob painter and GR meter are taken from ~/dev/ClassicStrip.
Each SSL parameter's taper comes from other/ssl4kg_params.json (tools/build_dump.sh).

Usage: python3 other/build_device.py
  writes SSL4KGStrip.amxd (project root, frozen), code/ssl_map.js,
  patchers/SSL4KGStrip.maxpat and patchers/SSL4KGStrip_test.maxpat
"""
import json, os, re, struct, time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
CODE = os.path.join(ROOT, "code")
PLUGIN_NAME = "SSL 4K G"
PARAMS = json.load(open(os.path.join(HERE, "ssl4kg_params.json"), encoding="utf-8"))["params"]

DEVICE_W, DEVICE_H = 668, 169

boxes, lines = [], []
_n = [0]


def nid():
    _n[0] += 1
    return "obj-%d" % _n[0]


def add(box):
    box.setdefault("id", nid())
    boxes.append({"box": box})
    return box["id"]


def link(src, so, dst, di):
    lines.append({"patchline": {"source": [src, so], "destination": [dst, di]}})


def rgba(h, a=1.0):
    h = h.lstrip("#")
    return [int(h[i:i + 2], 16) / 255.0 for i in (0, 2, 4)] + [a]


# --------------------------------------------------------------- palette (ClassicStrip)
BG = rgba("#2b2e31")
SECTION = rgba("#35393d")
SECTION_BORDER = rgba("#4a4f55")
TEXT = rgba("#e8e6df")
TEXT_DIM = rgba("#a9a8a2")
CAP = {
    "red": rgba("#c42a2a"), "green": rgba("#2e8a45"), "blue": rgba("#2c5fb0"),
    "black": rgba("#1d1d1f"), "brown": rgba("#6b4a32"), "grey": rgba("#9a9c9e"),
    "white": rgba("#e6e4dc"), "gate": rgba("#3f7d4f"), "orange": rgba("#c8762a"),
}

# =============================================================== SSL parameter tapers
NUM = re.compile(r"^[-+]?\d+(\.\d+)?$")


def raw_table(index, scale=1.0, inf=None):
    """[(norm, physical)] from the plug-in's own display strings; 'OUT' entries dropped.
    Also returns the display resolution (one step of the last shown digit, scaled)."""
    pts, quantum = [], 1.0
    for v, s in PARAMS[index]["display"]:
        s = s.strip()
        if s in ("∞", "inf") and inf is not None:
            pts.append((v, float(inf)))
        elif NUM.match(s):
            pts.append((v, float(s) * scale))
            dec = len(s.split(".")[1]) if "." in s else 0
            quantum = min(quantum, 10.0 ** -dec)
    return pts, quantum * scale


def simplify(raw, tol=0.002):
    """Ramer-Douglas-Peucker on (norm, phys/range) – keeps the taper's breakpoints but ignores
    the display strings' rounding (tolerance >= one display step)."""
    pts, quantum = raw
    ys = [p[1] for p in pts]
    rng = (max(ys) - min(ys)) or 1.0
    tol = max(tol, quantum / rng)

    def rdp(a, b):
        (x0, y0), (x1, y1) = pts[a], pts[b]
        worst, wi = 0.0, None
        for i in range(a + 1, b):
            x, y = pts[i]
            yl = y0 + (y1 - y0) * (x - x0) / (x1 - x0)
            d = abs(y - yl) / rng
            if d > worst:
                worst, wi = d, i
        if wi is None or worst <= tol:
            return [a, b]
        left = rdp(a, wi)
        return left[:-1] + rdp(wi, b)

    return [[round(pts[i][0], 5), round(pts[i][1], 4)] for i in rdp(0, len(pts) - 1)]


def norm_to_phys(t, n):
    if n <= t[0][0]:
        return t[0][1]
    for (x0, y0), (x1, y1) in zip(t, t[1:]):
        if x0 <= n <= x1:
            return y0 + (y1 - y0) * (n - x0) / (x1 - x0)
    return t[-1][1]


def fit_exponent(t, mn, mx):
    """Best live.dial exponent so the Live knob position follows the SSL knob (normalized) taper."""
    dec = t[-1][1] < t[0][1]
    best, be = 1e9, 1.0
    for k in range(20, 401):
        e = k / 100.0
        err = 0.0
        for i in range(1, 50):
            pos = i / 50.0
            val = mn + (mx - mn) * pos ** e
            # where the SSL knob would be for this value
            target = None
            for (x0, y0), (x1, y1) in zip(t, t[1:]):
                if (val - y0) * (val - y1) <= 0 and y0 != y1:
                    target = x0 + (x1 - x0) * (val - y0) / (y1 - y0)
                    break
            if target is None:
                continue
            t0, t1 = t[0][0], t[-1][0]
            sslpos = (target - t0) / (t1 - t0)
            if dec:
                sslpos = 1 - sslpos
            err += (sslpos - pos) ** 2
        if err < best:
            best, be = err, e
    return round(be, 2)


SPEC = []   # goes into ssl_map.js


def spec_for(key, index, table=None, **extra):
    s = {"name": key, "index": index}
    if table is not None:
        s["table"] = table
    s.update(extra)
    SPEC.append(s)
    return s


# =============================================================== object helpers
def obj(text, ninl, nout, outtype=None, x=900, y=20, w=None, **kw):
    b = {"maxclass": "newobj", "text": text, "numinlets": ninl, "numoutlets": nout,
         "outlettype": outtype if outtype is not None else [""] * nout,
         "patching_rect": [x, y, w or max(60, 7 * len(text)), 22]}
    b.update(kw)
    return add(b)


def msg(text, x, y):
    return add({"maxclass": "message", "text": text, "numinlets": 2, "numoutlets": 1,
                "outlettype": [""], "patching_rect": [x, y, max(50, 7 * len(text)), 22]})


def comment(text, rect, size=9.0, color=TEXT, just=1, bold=True, **kw):
    b = {"maxclass": "comment", "text": text, "numinlets": 1, "numoutlets": 0,
         "patching_rect": [rect[0], rect[1] + 600, rect[2], rect[3]],
         "presentation": 1, "presentation_rect": rect,
         "fontsize": size, "fontname": "Arial Bold" if bold else "Arial",
         "textcolor": color, "textjustification": just}
    b.update(kw)
    return add(b)


def panel(rect, color, border=None, rounded=0):
    b = {"maxclass": "panel", "numinlets": 1, "numoutlets": 0, "background": 1,
         "patching_rect": [rect[0], rect[1] + 600, rect[2], rect[3]],
         "presentation": 1, "presentation_rect": rect, "bgcolor": color, "rounded": rounded,
         "mode": 0, "ignoreclick": 1}
    if border:
        b["border"] = 1
        b["bordercolor"] = border
    return add(b)


controls = []   # (box id, varname) of every control that drives the plug-in
UNIT = {"int": 0, "float": 1, "time": 2, "hz": 3, "db": 4, "pct": 5, "custom": 9}


def dial(name, longname, short, rect, mn, mx, init, unit="float", exp=1.0, cap="grey", units=None):
    b = add({
        "maxclass": "live.dial", "varname": name,
        "numinlets": 1, "numoutlets": 2, "outlettype": ["", "float"], "parameter_enable": 1,
        "patching_rect": [rect[0], rect[1] + 400, rect[2], rect[3]],
        "presentation": 1, "presentation_rect": rect,
        # Large appearance + diameter in fontsize: see cs_knob.js
        "appearance": 3, "fontsize": float(rect[2]),
        "showname": 0, "shownumber": 0, "valuepopup": 1, "valuepopuplabel": 3,
        "jspainterfile": "cs_knob.js",
        "activedialcolor": CAP[cap], "dialcolor": rgba("#202224"), "needlecolor": TEXT,
        "saved_attribute_attributes": {"valueof": {
            "parameter_longname": longname, "parameter_shortname": short,
            "parameter_type": 0, "parameter_mmin": mn, "parameter_mmax": mx,
            "parameter_initial": [init], "parameter_initial_enable": 1,
            "parameter_unitstyle": UNIT[unit], "parameter_exponent": exp,
            **({"parameter_units": units} if units else {}),
        }},
    })
    controls.append((b, name))
    return b


def button(name, longname, rect, off, on, init=0, led="red", param=True):
    oncol = {"red": rgba("#e0362c"), "green": rgba("#35c25a"), "amber": rgba("#e8a81e"),
             "white": rgba("#f0eee6")}[led]
    b = {
        "maxclass": "live.text", "varname": name, "mode": 1 if param else 0,
        "numinlets": 1, "numoutlets": 2, "outlettype": ["", ""], "parameter_enable": 1 if param else 0,
        "patching_rect": [rect[0], rect[1] + 400, rect[2], rect[3]],
        "presentation": 1, "presentation_rect": rect,
        "text": off, "texton": on, "fontname": "Arial Bold", "fontsize": 8.0,
        "bgcolor": rgba("#1f2124"), "bgoncolor": oncol,
        "activebgcolor": rgba("#1f2124"), "activebgoncolor": oncol,
        "bordercolor": rgba("#5a5f66"), "focusbordercolor": rgba("#8a9099"),
        "textcolor": TEXT_DIM, "textoncolor": rgba("#111111"),
        "activetextcolor": TEXT_DIM, "activetextoncolor": rgba("#111111"),
    }
    if param:
        b["saved_attribute_attributes"] = {"valueof": {
            "parameter_longname": longname, "parameter_shortname": longname,
            "parameter_type": 2, "parameter_mmax": 1, "parameter_enum": ["off", "on"],
            "parameter_initial": [init], "parameter_initial_enable": 1,
        }}
    bid = add(b)
    if param:
        controls.append((bid, name))
    return bid


def default_norm(index):
    return PARAMS[index]["default"]


# --- the plug-in-backed control factories -------------------------------------------
def ssl_dial(label, x, ylbl, yk, size, key, index, longname, short, unit, cap,
             scale=1.0, inf=None, rng=None, out=None, units=None, lblcol=TEXT_DIM, bold=False):
    """A live.dial in physical units mapped onto SSL parameter `index`.
    rng=(min,max) overrides the table range; out='low'/'high' = that end of the dial is OUT."""
    raw = raw_table(index, scale, inf)
    t = simplify(raw)
    ys = [p[1] for p in t]
    mn, mx = rng if rng else (min(ys), max(ys))
    extra = {}
    if out == "low":
        extra["outLow"] = mn
    elif out == "high":
        extra["outHigh"] = mx
    spec_for(key, index, t, **extra)
    dn = default_norm(index)
    if out and dn < t[0][0]:
        init = mn if out == "low" else mx
    else:
        init = min(mx, max(mn, norm_to_phys(t, dn)))
    exp = fit_exponent([p for p in t if mn <= p[1] <= mx] or t, mn, mx)
    comment(label, [x - 8, ylbl, size + 16, 11], size=7.5, color=lblcol, bold=bold)
    return dial(key, longname, short, [x, yk, size, size], mn, mx, round(init, 3),
                unit=unit, exp=exp, cap=cap, units=units)


def ssl_button(key, index, longname, rect, off, on, led):
    spec_for(key, index)
    init = 1 if default_norm(index) >= 0.5 else 0
    return button(key, longname, rect, off, on, init, led=led)


# =============================================================== DSP (patching view)
X = 40
plugin = obj("plugin~", 2, 2, ["signal", "signal"], x=X, y=20)
host = obj('vst3host~ "%s" @grinterval 30' % PLUGIN_NAME, 4, 4, ["signal", "signal", "float", ""],
           x=X, y=80, w=260, varname="sslhost")
plugout = obj("plugout~", 2, 0, [], x=X, y=200)
link(plugin, 0, host, 0); link(plugin, 1, host, 1)
link(host, 0, plugout, 0); link(host, 1, plugout, 1)

# full plug-in state (incl. settings only reachable in the SSL editor) saved with the Live Set
state = add({"maxclass": "newobj", "text": "pattr sslstate @bindto sslhost", "varname": "sslstate",
             "numinlets": 1, "numoutlets": 3, "outlettype": ["", "", ""],
             "patching_rect": [X + 280, 80, 190, 22], "parameter_enable": 1,
             "saved_attribute_attributes": {"valueof": {
                 "parameter_longname": "SSL State", "parameter_shortname": "SSL State",
                 "parameter_type": 3, "parameter_invisible": 1}}})

mapper = obj("js ssl_map.js", 4, 2, ["", ""], x=X, y=140, w=120)
link(mapper, 0, host, 0)
link(host, 3, mapper, 1)
link(host, 2, mapper, 2)        # GR -> PoormansConsole (global receive pmc_meter)

# PoormansConsole link: learn our Live device id, take "editor <id>" commands
thisdev = obj("live.thisdevice", 1, 3, ["bang", "int", "int"], x=X + 280, y=120, w=100)
initm = msg("init", X + 280, 150)
pmccmd = obj("r pmc_cmd", 1, 1, [""], x=X + 340, y=150, w=70)
link(thisdev, 0, initm, 0)
link(initm, 0, mapper, 3)
link(pmccmd, 0, mapper, 3)

# =============================================================== Presentation / UI
panel([0, 0, DEVICE_W, DEVICE_H], BG)
SECTIONS = [("INPUT", 3, 62), ("FILTERS", 68, 56), ("EQUALISER", 127, 256),
            ("DYNAMICS", 370, 204), ("OUTPUT", 577, 72)]
for name, sx, sw in SECTIONS:
    panel([sx, 2, sw, DEVICE_H - 4], SECTION, SECTION_BORDER, rounded=6)
    comment(name, [sx, 3, sw, 12], size=8.5, color=TEXT)

R1_LBL, R1_KNOB, R2_LBL, R2_KNOB = 15, 25, 61, 71
B1, B2 = 110, 128
K = 34

# ---- INPUT
ssl_dial("INPUT", 17, R1_LBL, R1_KNOB, K, "Input", 6, "Input Trim", "Input", "db", "grey")
ssl_dial("MIC", 17, R2_LBL, R2_KNOB, K, "Mic", 10, "Mic Gain", "Mic", "db", "orange")
ssl_button("Polarity", 11, "Polarity", [8, B1, 52, 15], "Ø", "Ø", "amber")
ssl_button("Pre", 9, "Pre In", [8, B2, 52, 15], "PRE", "PRE", "red")

# ---- FILTERS (dial fully left / right = OUT, like the plug-in)
ssl_dial("HPF", 79, R1_LBL, R1_KNOB, K, "HPF", 20, "HPF", "HPF", "hz", "white", out="low")
ssl_dial("LPF", 79, R2_LBL, R2_KNOB, K, "LPF", 21, "LPF", "LPF", "hz", "white", scale=1000.,
         rng=(3000., 22000.), out="high")
ssl_button("FiltersIn", 19, "Filters In", [72, B1, 48, 15], "FLT IN", "FLT IN", "green")

# ---- EQ (LF | LMF | HMF | HF)
EQX = {"LF": 133, "LMF": 177, "HMF": 259, "HF": 339}
ssl_dial("LF", EQX["LF"] + 4, R1_LBL, R1_KNOB, K, "LF_Gain", 25, "LF Gain", "LF", "db", "black",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["LF"] + 4, R2_LBL, R2_KNOB, K, "LF_Freq", 24, "LF Freq", "LF Hz", "hz", "black")
ssl_dial("LMF", EQX["LMF"] + 19, R1_LBL, R1_KNOB, K, "LMF_Gain", 29, "LMF Gain", "LMF", "db", "blue",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["LMF"], R2_LBL, R2_KNOB, K, "LMF_Freq", 28, "LMF Freq", "LMF Hz", "hz", "blue", scale=1000.)
ssl_dial("Q", EQX["LMF"] + 38, R2_LBL, R2_KNOB, K, "LMF_Q", 30, "LMF Q", "LMF Q", "float", "blue")
ssl_dial("HMF", EQX["HMF"] + 19, R1_LBL, R1_KNOB, K, "HMF_Gain", 33, "HMF Gain", "HMF", "db", "green",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["HMF"], R2_LBL, R2_KNOB, K, "HMF_Freq", 32, "HMF Freq", "HMF Hz", "hz", "green", scale=1000.)
ssl_dial("Q", EQX["HMF"] + 38, R2_LBL, R2_KNOB, K, "HMF_Q", 34, "HMF Q", "HMF Q", "float", "green")
ssl_dial("HF", EQX["HF"] + 6, R1_LBL, R1_KNOB, K, "HF_Gain", 36, "HF Gain", "HF", "db", "red",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["HF"] + 6, R2_LBL, R2_KNOB, K, "HF_Freq", 35, "HF Freq", "HF Hz", "hz", "red", scale=1000.)
ssl_button("LF_Bell", 26, "LF Bell", [EQX["LF"], B1, 42, 15], "BELL", "BELL", "amber")
ssl_button("HF_Bell", 37, "HF Bell", [EQX["HF"] + 3, B1, 40, 15], "BELL", "BELL", "amber")
ssl_button("EQIn", 22, "EQ In", [EQX["LF"], B2, 56, 15], "EQ IN", "EQ IN", "green")
ssl_button("EQType", 23, "EQ Type", [EQX["LF"] + 61, B2, 56, 15], "E-TYPE", "G-TYPE", "white")  # Black = G
ssl_button("DynPre", 5, "Dyn Pre EQ", [EQX["LF"] + 122, B2, 56, 15], "DYN PRE", "DYN PRE", "amber")

# ---- DYNAMICS
DX = [376, 416, 456, 496]
ssl_dial("RATIO", DX[0], R1_LBL, R1_KNOB, K, "Ratio", 39, "Comp Ratio", "Ratio", "custom", "grey",
         inf=40., units="%0.1f:1")
# Threshold runs +10 dB (left) -> -20 dB (right) as on the console. live.dial can't have min > max,
# so it is an enum of 0.5 dB steps (index 0..60); ssl_map.js converts index <-> dB.
_thr = raw_table(40)
_thr_t = simplify(_thr)
spec_for("CompThresh", 40, _thr_t, enumStart=10.0, enumStep=-0.5, enumMax=60)
comment("THRESH", [DX[1] - 8, R1_LBL, K + 16, 11], size=7.5, color=TEXT_DIM, bold=False)
_thr_id = dial("CompThresh", "Comp Threshold", "C Thresh", [DX[1], R1_KNOB, K, K], 0, 60, 0)
for _b in boxes:
    if _b["box"]["id"] == _thr_id:
        v = _b["box"]["saved_attribute_attributes"]["valueof"]
        v.update({"parameter_type": 2, "parameter_enum": ["%+.1f dB" % (10 - 0.5 * i) for i in range(61)],
                  "parameter_mmin": 0, "parameter_mmax": 60,
                  "parameter_initial": [int(round((10 - norm_to_phys(_thr_t, default_norm(40))) / 0.5))],
                  "parameter_exponent": 1.0})
        v.pop("parameter_unitstyle", None)
ssl_dial("RELEASE", DX[2], R1_LBL, R1_KNOB, K, "CompRel", 41, "Comp Release", "C Rel", "custom", "grey",
         units="%0.2f s")
ssl_dial("MIX", DX[3], R1_LBL, R1_KNOB, K, "CompMix", 42, "Comp Mix", "Mix", "custom", "grey",
         units="%0.0f %%")
GLBL = rgba("#8fd3a0")
ssl_dial("RANGE", DX[0], R2_LBL, R2_KNOB, K, "GateRange", 46, "Gate Range", "Range", "db", "gate", lblcol=GLBL)
ssl_dial("THRESH", DX[1], R2_LBL, R2_KNOB, K, "GateThresh", 47, "Gate Threshold", "G Thresh", "db", "gate",
         lblcol=GLBL)
ssl_dial("RELEASE", DX[2], R2_LBL, R2_KNOB, K, "GateRel", 48, "Gate Release", "G Rel", "custom", "gate",
         units="%0.2f s", lblcol=GLBL)
comment("GATE /", [DX[3] - 6, R2_KNOB + 8, 46, 11], size=7.0, color=rgba("#7fcf92"))
comment("EXP", [DX[3] - 6, R2_KNOB + 19, 46, 11], size=7.0, color=rgba("#7fcf92"))
ssl_button("DynIn", 38, "Dynamics In", [DX[0] - 2, B1, 38, 15], "DYN IN", "DYN IN", "red")
ssl_button("CompFast", 43, "Comp Fast", [DX[1] - 2, B1, 38, 15], "F.ATK", "F.ATK", "amber")
ssl_button("AutoMakeup", 44, "Auto Makeup", [DX[2] - 2, B1, 38, 15], "AUTO", "AUTO", "amber")
ssl_button("GateExp", 50, "Gate Exp", [DX[0] - 2, B2, 38, 15], "EXP", "EXP", "amber")
ssl_button("GateFast", 49, "Gate Fast", [DX[1] - 2, B2, 38, 15], "F.ATK", "F.ATK", "amber")

grm = add({"maxclass": "jsui", "filename": "cs_grmeter.js", "numinlets": 2, "numoutlets": 0,
           "parameter_enable": 0, "border": 0,
           "patching_rect": [640, 430, 30, 140], "presentation": 1,
           "presentation_rect": [536, 16, 34, 148]})
link(host, 2, grm, 0)          # gain reduction in dB from IGainReductionInfo
link(mapper, 1, grm, 1)        # DYN IN -> bottom LED

# ---- OUTPUT
ssl_dial("OUTPUT", 584, R1_LBL, R1_KNOB, K, "Output", 14, "Output Trim", "Output", "db", "grey")
meters = []
for i, mxp in enumerate([624, 634]):
    m = add({"maxclass": "live.meter~", "numinlets": 1, "numoutlets": 1, "outlettype": ["float"],
             "patching_rect": [400 + 20 * i, 520, 8, 100], "presentation": 1,
             "presentation_rect": [mxp, 18, 8, 144]})
    meters.append(m)
link(host, 0, meters[0], 0); link(host, 1, meters[1], 0)
comment("L R", [618, 162 - 12, 30, 10], size=6.5, color=TEXT_DIM)
ssl_button("Analog", 13, "Analogue VCA", [581, B1 - 40, 38, 15], "ANALOG", "ANALOG", "red")
ed = button("Editor", "Editor", [581, B1 - 22, 38, 15], "EDIT", "EDIT", led="white", param=False)
comment("SSL 4K G", [579, 108, 44, 10], size=7.0, color=TEXT, varname="status")
comment("wrapper", [579, 120, 44, 10], size=6.5, color=TEXT_DIM, bold=False)

ed_t = obj("t b", 1, 1, ["bang"], x=1100, y=640, w=40)
ed_m = msg("open", 1100, 670)
link(ed, 0, ed_t, 0); link(ed_t, 0, ed_m, 0); link(ed_m, 0, host, 0)

lb = obj("loadbang", 1, 1, ["bang"], x=1200, y=640)
lbl = msg("label IN", 1200, 670)
link(lb, 0, lbl, 0); link(lbl, 0, grm, 0)

# control -> [prepend varname] -> ssl_map.js
for k, (cid, name) in enumerate(controls):
    p = obj("prepend %s" % name, 1, 1, [""], x=1100 + 170 * (k % 4), y=720 + 30 * (k // 4), w=150)
    link(cid, 0, p, 0)
    link(p, 0, mapper, 0)

# =============================================================== scale the panel (as ClassicStrip)
UI_SCALE = 1.2
EQ_WIDEN_AT, EQ_WIDEN_BY = 368, 16


def map_y(y):
    if y < 20:
        return y
    if y < 60:
        return 25 + (y - 25) * UI_SCALE
    if y < 70:
        return y + 7
    if y < 108:
        return 78 + (y - 71) * UI_SCALE
    if y < 150:
        return y + 14
    return y


for b in boxes:
    bx = b["box"]
    if not bx.get("presentation"):
        continue
    x, y, w, h = bx["presentation_rect"]
    if x >= EQ_WIDEN_AT:
        x += EQ_WIDEN_BY
    nx, nw = round(x * UI_SCALE, 1), round(w * UI_SCALE, 1)
    if bx["maxclass"] == "live.dial":
        ny, nh = round(map_y(y), 1), nw
        bx["patching_rect"] = [bx["patching_rect"][0], bx["patching_rect"][1], nw, nh]
        bx["fontsize"] = nw
    else:
        ny, nh = round(map_y(y), 1), h
    bx["presentation_rect"] = [nx, ny, nw, nh]
DEVICE_W = int(round(DEVICE_W * UI_SCALE))

# =============================================================== ssl_map.js
tmpl = open(os.path.join(HERE, "ssl_map_template.js"), encoding="utf-8").read()
spec_js = "var SPEC = " + json.dumps(SPEC, separators=(",", ":")) + ";"
with open(os.path.join(CODE, "ssl_map.js"), "w", encoding="utf-8") as f:
    f.write(tmpl.replace("/*SPEC*/", spec_js))

# =============================================================== write patcher
EMBED = [("cs_knob.js", "TEXT"), ("cs_grmeter.js", "TEXT"), ("ssl_map.js", "TEXT")]
patcher = {
    "patcher": {
        "fileversion": 1,
        "appversion": {"major": 9, "minor": 0, "revision": 0, "architecture": "x64", "modernui": 1},
        "classnamespace": "box",
        "rect": [80, 80, 1500, 900],
        "openrect": [0.0, 0.0, float(DEVICE_W), float(DEVICE_H)],
        "bglocked": 0, "openinpresentation": 1,
        "default_fontsize": 10.0, "default_fontface": 0, "default_fontname": "Arial Bold",
        "gridonopen": 1, "gridsize": [8.0, 8.0], "gridsnaponopen": 1,
        "toolbarvisible": 1, "lefttoolbarpinned": 0, "toptoolbarpinned": 0,
        "righttoolbarpinned": 0, "bottomtoolbarpinned": 0, "toolbars_unpinned_last_save": 0,
        "tallnewobj": 0, "boxanimatetime": 200, "enablehscroll": 1, "enablevscroll": 1,
        "devicewidth": float(DEVICE_W),
        "description": "ClassicStrip-style panel for the SSL 4K G VST3 (hosted by vst3host~), with gain-reduction meter",
        "digest": "", "tags": "", "style": "", "subpatcher_template": "",
        "assistshowspatchername": 0,
        "boxes": boxes, "lines": lines,
        "dependency_cache": [{"name": n, "bootpath": ".", "type": t, "implicit": 1} for n, t in EMBED],
        "autosave": 0,
    }
}
js = json.dumps(patcher, indent=1).encode("utf-8")
os.makedirs(os.path.join(ROOT, "patchers"), exist_ok=True)
with open(os.path.join(ROOT, "patchers", "SSL4KGStrip.maxpat"), "wb") as f:
    f.write(js)


# ------------------------------------------------------------ frozen .amxd (ClassicStrip format)
def mac_time():
    return (int(time.time()) + 2082844800) & 0xFFFFFFFF


def chunk(tag, data):
    return tag + struct.pack(">I", 8 + len(data)) + data


def dire(ftype, name, size, offset, flag):
    raw = name.encode("utf-8") + b"\0"
    raw += b"\0" * (-len(raw) % 4)
    body = (chunk(b"type", ftype.encode("latin1").ljust(4)[:4])
            + chunk(b"fnam", raw)
            + chunk(b"sz32", struct.pack(">I", size))
            + chunk(b"of32", struct.pack(">I", offset))
            + chunk(b"vers", struct.pack(">I", 0))
            + chunk(b"flag", struct.pack(">I", flag))
            + chunk(b"mdat", struct.pack(">I", mac_time())))
    return chunk(b"dire", body)


now = mac_time() - (1 << 32)
frozen = json.loads(js)
frozen["patcher"]["dependency_cache"] = [
    {"name": n, "bootpath": CODE, "type": t, "implicit": 1} for n, t in EMBED]
frozen["patcher"]["project"] = {
    "version": 1, "creationdate": now, "modificationdate": now,
    "viewrect": [25.0, 69.0, 300.0, 500.0], "autoorganize": 1, "hideprojectwindow": 1,
    "showdependencies": 1, "autolocalize": 0,
    "contents": {"patchers": {}, "code": {}}, "layout": {}, "searchpath": {},
    "detailsvisible": 0, "amxdtype": 1633771873, "readonly": 0}
main = json.dumps(frozen, indent=1).encode("utf-8") + b"\n\x00"

files = [("JSON", "SSL4KGStrip.amxd", main, 0x11)]
for n, t in EMBED:
    with open(os.path.join(CODE, n), "rb") as f:
        files.append((t, n, f.read(), 0))

blob, dirs, off = b"", b"", 16
for t, n, data, flag in files:
    dirs += dire(t, n, len(data), off, flag)
    blob += data
    off += len(data)
mxc = b"mx@c" + struct.pack(">III", 16, 0, 16 + len(blob)) + blob + chunk(b"dlst", dirs)
amxd = (b"ampf" + struct.pack("<I", 4) + b"aaaa"
        + b"meta" + struct.pack("<I", 4) + struct.pack("<I", 7)
        + b"ptch" + struct.pack("<I", len(mxc)) + mxc)
with open(os.path.join(ROOT, "SSL4KGStrip.amxd"), "wb") as f:
    f.write(amxd)

# ------------------------------------------------------------ standalone test host (amxd~)
tb, tl = [], []
def tbox(i, b): b["id"] = i; tb.append({"box": b})
def tlink(a, ao, c, ci): tl.append({"patchline": {"source": [a, ao], "destination": [c, ci]}})
tbox("t-c1", {"maxclass": "comment", "text": "SSL4KGStrip test host - plugin~/plugout~ are silent outside Live, so the device is hosted in amxd~ here.",
              "numinlets": 1, "numoutlets": 0, "patching_rect": [20, 10, 700, 20]})
tbox("t-c2", {"maxclass": "comment", "text": "1. drop an audio file on the playlist  2. turn on audio  3. press play (loop is on)",
              "numinlets": 1, "numoutlets": 0, "patching_rect": [20, 30, 640, 20]})
tbox("t-pl", {"maxclass": "playlist~", "numinlets": 1, "numoutlets": 5,
              "outlettype": ["signal", "signal", "signal", "", "dictionary"],
              "patching_rect": [20, 60, 300, 60], "loop": 1})
tbox("t-in", {"maxclass": "ezadc~", "numinlets": 1, "numoutlets": 2, "outlettype": ["signal", "signal"],
              "patching_rect": [340, 60, 45, 45]})
tbox("t-dev", {"maxclass": "newobj", "text": "amxd~ SSL4KGStrip.amxd", "numinlets": 3, "numoutlets": 4,
               "outlettype": ["signal", "signal", "", ""], "patching_rect": [20, 150, DEVICE_W + 12, 190],
               "bgmode": 0, "border": 0, "clickthrough": 0, "enablehscroll": 0, "enablevscroll": 0,
               "lockeddragscroll": 0, "offset": [0.0, 0.0], "viewvisibility": 1,
               "saved_object_attributes": {"parameter_enable": 1, "patchername": "SSL4KGStrip.amxd",
                                           "patchername_fallback": "SSL4KGStrip.amxd"},
               "varname": "ssl4kgstrip"})
tbox("t-gain", {"maxclass": "live.gain~", "numinlets": 2, "numoutlets": 5,
                "outlettype": ["signal", "signal", "", "float", "list"], "parameter_enable": 1,
                "patching_rect": [20, 360, 60, 140], "orientation": 1,
                "saved_attribute_attributes": {"valueof": {"parameter_longname": "monitor", "parameter_shortname": "monitor",
                                                           "parameter_type": 0, "parameter_mmin": -70.0, "parameter_mmax": 6.0,
                                                           "parameter_initial": [-6.0], "parameter_initial_enable": 1,
                                                           "parameter_unitstyle": 4}}})
tbox("t-dac", {"maxclass": "ezdac~", "numinlets": 2, "numoutlets": 0, "patching_rect": [20, 520, 45, 45]})
for o in (0, 1):
    tlink("t-pl", o, "t-dev", o)
    tlink("t-in", o, "t-dev", o)
    tlink("t-dev", o, "t-gain", o)
    tlink("t-gain", o, "t-dac", o)
test = {"patcher": {"fileversion": 1,
                    "appversion": {"major": 9, "minor": 0, "revision": 0, "architecture": "x64", "modernui": 1},
                    "classnamespace": "box", "rect": [100, 100, DEVICE_W + 80, 620], "bglocked": 0,
                    "openinpresentation": 0, "default_fontsize": 12.0, "default_fontface": 0,
                    "default_fontname": "Arial", "gridonopen": 1, "gridsize": [15.0, 15.0],
                    "boxes": tb, "lines": tl}}
with open(os.path.join(ROOT, "patchers", "SSL4KGStrip_test.maxpat"), "w") as f:
    json.dump(test, f, indent=1)

print("boxes:", len(boxes), "lines:", len(lines), "mapped params:", len(SPEC))
