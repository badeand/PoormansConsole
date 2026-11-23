#!/usr/bin/env python3
"""
Builds SSL4KGE.amxd (Max for Live audio effect) + patchers/SSL4KGE.maxpat

A ClassicStrip-style panel on top of the real SSL 4K G or SSL 4K E VST3, hosted one at a time by
the vst3host~ external. The SSL Model selector swaps the plug-in behind the panel:

  plugin~ -> vst3host~ (starts empty) -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_grmeter.js LED meter
                 |  info outlet (param / loaded ...) -> ssl_map.js -> panel (set, no feedback)
  panel live.dial/live.text/live.tab -> [prepend <varname>] -> ssl_map.js
                 -> "plug <path>" / "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

Layout, palette, knob painter and GR meter are taken from ~/dev/ClassicStrip. The generic
strip builder (tapers, control factories, host wiring, .amxd writing) is ../../shared/strip.py.
The panel is laid out in 4K G units from other/ssl4kg_params.json (tools/build_dump.sh). The
4K E orders its parameters differently and has narrower EQ gains, so each SPEC entry also
carries, per model, the plug-in index and taper (matched by title in other/ssl4ke_params.json).
The model names, colours and knob caps live in the console profile (variants).

Usage: python3 other/build_device.py
  writes dist/PoormansConsole/SSL4KGE.amxd (frozen), code/ssl_map.js,
  patchers/SSL4KGE.maxpat and patchers/SSL4KGE_test.maxpat
"""
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(ROOT)), "shared"))
import json  # noqa: E402
from strip import CAP, Strip, profile_roles, load_params, raw_table, simplify, norm_to_phys, rgba  # noqa: E402

# The panel is saved in the first model's faceplate (4K G: mid grey, issue #22). The palettes
# live in the console profile, so PoormansConsole draws this device's block in the same colours.
PROFILE = os.path.join(os.path.dirname(os.path.dirname(ROOT)), "PoormansConsole", "profiles", "ssl4kge.json")
VARIANTS = json.load(open(PROFILE, encoding="utf-8"))["variants"]["items"]
COLORS = VARIANTS[0]["colors"]
BG = rgba(COLORS["bg"])
SECTION = rgba(COLORS["section"])
SECTION_BORDER = rgba(COLORS["border"])
TEXT = rgba(COLORS["text"])
TEXT_DIM = rgba(COLORS["dim"])
TICK = rgba(COLORS["tick"], 0.85)

PLUGIN_PATH = "/Library/Audio/Plug-Ins/VST3/%s.vst3"     # % variant label
PARAMS = load_params(os.path.join(HERE, "ssl4kg_params.json"))
# per model (variant order): that plug-in's parameter table
MODEL_PARAMS = {"SSL 4K G": PARAMS, "SSL 4K E": load_params(os.path.join(HERE, "ssl4ke_params.json"))}
if [v["label"] for v in VARIANTS] != list(MODEL_PARAMS):
    sys.exit("ssl4kge.json variants %s: expected %s" % ([v["label"] for v in VARIANTS], list(MODEL_PARAMS)))
# 4K G parameters the other model doesn't have in the same form. 4K E's EQ Colour has three
# settings (Brown, Black, Orange), so the two-state E/G-TYPE button is off on 4K E.
NOT_ON = {"SSL 4K E": {"EQ Colour"}}

DEVICE_W, DEVICE_H = 668, 169

# knob rings and needles as in the console profile, plus the gate, which the console leaves out
ROLES = dict(profile_roles("ssl4kge"), **{"Gate Threshold": {"needle": "threshold"},
                                         "Gate Range": {"needle": "ratio"},
                                         "Gate Release": {"needle": "release"}})
s = Strip(PARAMS, text_dim=TEXT_DIM, tick=TICK, roles=ROLES)
panel, comment, dial = s.panel, s.comment, s.dial
TAPER = {}    # varname -> (scale, inf): how its table is read from the display strings


def ssl_dial(label, x, ylbl, yk, size, key, index, *a, **kw):
    TAPER[key] = (kw.get("scale", 1.0), kw.get("inf"))
    return s.plugin_dial(label, x, ylbl, yk, size, key, index, *a, **kw)


ssl_button = s.plugin_button

# =============================================================== DSP (patching view)
# No plug-in argument: ssl_map.js loads the saved model once Live has restored the parameters.
host, mapper = s.host(None, "sslhost", "sslstate", "SSL State", "ssl_map.js")

# =============================================================== Presentation / UI
bg_panel = panel([0, 0, DEVICE_W, DEVICE_H], BG)
SECTIONS = [("INPUT", 3, 62), ("FILTERS", 68, 56), ("EQUALISER", 127, 256),
            ("DYNAMICS", 370, 204), ("OUTPUT", 577, 72)]
section_panels = []
for name, sx, sw in SECTIONS:
    section_panels.append(panel([sx, 2, sw, DEVICE_H - 4], SECTION, SECTION_BORDER, rounded=6))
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
_thr_t = simplify(raw_table(PARAMS, 40))
TAPER["CompThresh"] = (1.0, None)
s.spec_for("CompThresh", 40, _thr_t, enumStart=10.0, enumStep=-0.5, enumMax=60)
comment("THRESH", [DX[1] - 8, R1_LBL, K + 16, 11], size=7.5, color=TEXT_DIM, bold=False)
_thr_id = dial("CompThresh", "Comp Threshold", "C Thresh", [DX[1], R1_KNOB, K, K], 0, 60, 0)
s.make_enum(_thr_id, ["%+.1f dB" % (10 - 0.5 * i) for i in range(61)],
            int(round((10 - norm_to_phys(_thr_t, s.default_norm(40))) / 0.5)))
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

grm = s.gr_meter(host, mapper, [536, 16, 34, 148])   # bottom LED: DYN IN

# ---- OUTPUT
ssl_dial("OUTPUT", 584, R1_LBL, R1_KNOB, K, "Output", 14, "Output Trim", "Output", "db", "grey")
s.output_meters(host, [624, 634], 18, 144)
comment("L R", [618, 162 - 12, 30, 10], size=6.5, color=TEXT_DIM)
ssl_button("Analog", 13, "Analogue VCA", [581, B1 - 40, 38, 15], "ANALOG", "ANALOG", "red")
ed = s.editor_button([581, B1 - 22, 38, 15])
comment(VARIANTS[0]["label"], [579, 108, 44, 10], size=7.0, color=TEXT, varname="status")

# ---- model selector: one Live parameter, so it can be set from the console and Mira
GREY_DARK, LED_ON = rgba("#1f2124"), rgba("#e8a81e")
tab = s.add({
    "maxclass": "live.tab", "varname": "Model", "numinlets": 1, "numoutlets": 3,
    "outlettype": ["", "", "float"], "parameter_enable": 1,
    "num_lines_patching": len(VARIANTS), "num_lines_presentation": len(VARIANTS),
    "patching_rect": [20, 400, 44, 26], "presentation": 1, "presentation_rect": [579, 120, 42, 26],
    "fontname": "Arial Bold", "fontsize": 7.0,
    "bgcolor": GREY_DARK, "bgoncolor": LED_ON, "activebgcolor": GREY_DARK, "activebgoncolor": LED_ON,
    "bordercolor": rgba("#5a5f66"), "focusbordercolor": rgba("#8a9099"),
    "textcolor": rgba("#a9a8a2"), "textoncolor": rgba("#111111"),
    "saved_attribute_attributes": {"valueof": {
        "parameter_longname": "SSL Model", "parameter_shortname": "Model",
        "parameter_type": 2, "parameter_mmax": len(VARIANTS) - 1,
        "parameter_enum": [v["label"] for v in VARIANTS],
        "parameter_initial": [0], "parameter_initial_enable": 1}},
})
s.controls.append((tab, "Model"))

s.box(grm)["varname"] = "grmeter"
s.finish(host, mapper, ed, grm, "IN")


# =============================================================== per-model plug-in indices and tapers
def model_entry(spec, model):
    """{"index", "table"?} of `spec` in `model`'s plug-in, or None if that plug-in lacks it."""
    title = PARAMS[spec["index"]]["title"]
    if title in NOT_ON.get(model, ()):
        return None
    mp = MODEL_PARAMS[model]
    hits = [p for p in mp if p["title"] == title]
    if len(hits) != 1:
        sys.exit("%s: %d parameters titled %r (plug-in update? check NOT_ON)" % (model, len(hits), title))
    q = hits[0]
    if "table" not in spec:
        if q["steps"] != PARAMS[spec["index"]]["steps"]:
            sys.exit("%s: %r has %d steps, 4K G's has %d" % (model, title, q["steps"],
                                                             PARAMS[spec["index"]]["steps"]))
        return {"index": q["index"]}
    scale, inf = TAPER[spec["name"]]
    table = simplify(raw_table(mp, q["index"], scale, inf))
    return {"index": q["index"]} if table == spec["table"] else {"index": q["index"], "table": table}


for sp in s.spec:
    sp["models"] = [model_entry(sp, v["label"]) for v in VARIANTS]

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


for b in s.boxes:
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

# =============================================================== theme: what a model switch recolours
def boxes(maxclass):
    return [b["box"] for b in s.boxes if b["box"].get("maxclass") == maxclass]


def name_box(box, name):
    box.setdefault("varname", name)
    return box["varname"]


text_names, dim_names = [], []
for i, b in enumerate(boxes("comment")):
    if b["textcolor"] == TEXT:
        text_names.append(name_box(b, "sslText%d" % i))
    elif b["textcolor"] == TEXT_DIM:
        dim_names.append(name_box(b, "sslDim%d" % i))
dial_longnames = {b["varname"]: b["saved_attribute_attributes"]["valueof"]["parameter_longname"]
                  for b in boxes("live.dial")}
capped = set.intersection(*(set(v.get("caps", {})) for v in VARIANTS))   # caps that follow the model
theme = {"bg": name_box(s.box(bg_panel), "sslBg"),
         "sections": [name_box(s.box(b), "sslSection%d" % i) for i, b in enumerate(section_panels)],
         "text": text_names, "dim": dim_names, "dials": sorted(dial_longnames),
         "caps": sorted(k for k, ln in dial_longnames.items() if ln in capped)}
models = []
for v in VARIANTS:
    c = v["colors"]
    models.append({"label": v["label"], "path": PLUGIN_PATH % v["label"],
                   "bg": rgba(c["bg"]), "section": rgba(c["section"]), "border": rgba(c["border"]),
                   "text": rgba(c["text"]), "dim": rgba(c["dim"]), "tick": rgba(c["tick"], 0.85),
                   "caps": {k: CAP[v["caps"][dial_longnames[k]]] for k in theme["caps"]}})
EXTRA_JS = ("\nvar MODELS = " + json.dumps(models, separators=(",", ":")) + ";"
            "\nvar THEME = " + json.dumps(theme, separators=(",", ":")) + ";")

# =============================================================== write
s.write(ROOT, "SSL4KGE", os.path.join(HERE, "ssl_map_template.js"), "ssl_map.js", DEVICE_W, DEVICE_H,
        "ClassicStrip-style panel for the SSL 4K G and SSL 4K E VST3s (hosted by vst3host~), "
        "with a model selector and gain-reduction meter", extra_js=EXTRA_JS)

print("boxes:", len(s.boxes), "lines:", len(s.lines), "mapped params:", len(s.spec))
