#!/usr/bin/env python3
"""
Builds SSL4KG.amxd (Max for Live audio effect) + patchers/SSL4KG.maxpat

A ClassicStrip-style panel on top of the real SSL 4K G VST3, hosted by the vst3host~ external:

  plugin~ -> vst3host~ "SSL 4K G" -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_grmeter.js LED meter
                 |  info outlet (param / loaded ...) -> ssl_map.js -> panel (set, no feedback)
  panel live.dial/live.text -> [prepend <varname>] -> ssl_map.js -> "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

Layout, palette, knob painter and GR meter are taken from ~/dev/ClassicStrip. The generic
strip builder (tapers, control factories, host wiring, .amxd writing) is ../../shared/strip.py.
Each SSL parameter's taper comes from other/ssl4kg_params.json (tools/build_dump.sh).

Usage: python3 other/build_device.py
  writes dist/PoormansConsole/SSL4KG.amxd (frozen), code/ssl_map.js,
  patchers/SSL4KG.maxpat and patchers/SSL4KG_test.maxpat
"""
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(ROOT)), "shared"))
import json  # noqa: E402
from strip import Strip, profile_roles, load_params, raw_table, simplify, norm_to_phys, rgba  # noqa: E402

# SSL 4K G faceplate: mid grey (issue #22). The palette lives in the console profile, so
# PoormansConsole draws this device's block in the same colours.
PROFILE = os.path.join(os.path.dirname(os.path.dirname(ROOT)), "PoormansConsole", "profiles", "ssl4kg.json")
COLORS = json.load(open(PROFILE, encoding="utf-8"))["colors"]
BG = rgba(COLORS["bg"])
SECTION = rgba(COLORS["section"])
SECTION_BORDER = rgba(COLORS["border"])
TEXT = rgba(COLORS["text"])
TEXT_DIM = rgba(COLORS["dim"])
TICK = rgba(COLORS["tick"], 0.85)

PLUGIN_NAME = "SSL 4K G"
PARAMS = load_params(os.path.join(HERE, "ssl4kg_params.json"))

DEVICE_W, DEVICE_H = 668, 169

# knob rings and needles as in the console profile, plus the gate, which the console leaves out
ROLES = dict(profile_roles("ssl4kg"), **{"Gate Threshold": {"needle": "threshold"},
                                         "Gate Range": {"needle": "ratio"},
                                         "Gate Release": {"needle": "release"}})
s = Strip(PARAMS, text_dim=TEXT_DIM, tick=TICK, roles=ROLES)
panel, comment, dial = s.panel, s.comment, s.dial
ssl_dial, ssl_button = s.plugin_dial, s.plugin_button

# =============================================================== DSP (patching view)
host, mapper = s.host(PLUGIN_NAME, "sslhost", "sslstate", "SSL State", "ssl_map.js")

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
_thr_t = simplify(raw_table(PARAMS, 40))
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
comment("SSL 4K G", [579, 108, 44, 10], size=7.0, color=TEXT, varname="status")
comment("wrapper", [579, 120, 44, 10], size=6.5, color=TEXT_DIM, bold=False)

s.finish(host, mapper, ed, grm, "IN")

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

# =============================================================== write
s.write(ROOT, "SSL4KG", os.path.join(HERE, "ssl_map_template.js"), "ssl_map.js", DEVICE_W, DEVICE_H,
        "ClassicStrip-style panel for the SSL 4K G VST3 (hosted by vst3host~), with gain-reduction meter")

print("boxes:", len(s.boxes), "lines:", len(s.lines), "mapped params:", len(s.spec))
