#!/usr/bin/env python3
"""
Builds SSLCS2.amxd (Max for Live audio effect) + patchers/SSLCS2.maxpat

A ClassicStrip-style panel on top of the real SSL Native Channel Strip 2 VST3, hosted by the
vst3host~ external:

  plugin~ -> vst3host~ "SSL Native Channel Strip 2" -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_grmeter.js LED meter
                 |  info outlet (param / loaded ...) -> sslcs2_map.js -> panel (set, no feedback)
  panel live.dial/live.text -> [prepend <varname>] -> sslcs2_map.js -> "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

The layout follows SSL4KGE. Channel Strip 2 has no mic preamp or VCA switch, and adds a gate
hold, peak detection and gate fast attack. Its LPF is OUT at the top of its range (the 4K
strips have it at the bottom), so that SPEC entry carries outNorm 1. The generic strip builder
is ../../shared/strip.py. Each parameter's taper comes from other/sslcs2_params.json
(tools/build_dump.sh).

Usage: python3 other/build_device.py
  writes dist/PoormansConsole/SSLCS2.amxd (frozen), code/sslcs2_map.js,
  patchers/SSLCS2.maxpat and patchers/SSLCS2_test.maxpat
"""
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(ROOT)), "shared"))
import json  # noqa: E402
from strip import Strip, profile_roles, load_params, rgba  # noqa: E402

# Channel Strip 2 faceplate: mid grey. The palette lives in the console profile, so
# PoormansConsole draws this device's block in the same colours.
PROFILE = os.path.join(os.path.dirname(os.path.dirname(ROOT)), "PoormansConsole", "profiles", "sslcs2.json")
COLORS = json.load(open(PROFILE, encoding="utf-8"))["colors"]
BG = rgba(COLORS["bg"])
SECTION = rgba(COLORS["section"])
SECTION_BORDER = rgba(COLORS["border"])
TEXT = rgba(COLORS["text"])
TEXT_DIM = rgba(COLORS["dim"])
TICK = rgba(COLORS["tick"], 0.85)

PLUGIN_NAME = "SSL Native Channel Strip 2"
PARAMS = load_params(os.path.join(HERE, "sslcs2_params.json"))

# Parameter indices (tools/build_dump.sh); the build stops if an SSL update moves one
P = {"Input Trim": 2, "Polarity": 3, "Low Pass Filter": 4, "High Pass Filter": 5, "EQ In": 6, "EQ Type": 7,
     "LF Type": 8, "LF Frequency": 9, "LF Gain": 10, "LMF Frequency": 11, "LMF Gain": 12, "LMF Q": 13,
     "HMF Freq": 14, "HMF Gain": 15, "HMF Q": 16, "HF Type": 17, "HF Freq": 18, "HF Gain": 19,
     "Dynamics In": 20, "Compressor Peak": 21, "Compressor Fast Attack": 22, "Compressor Ratio": 23,
     "Compressor Threshold": 24, "Compressor Release": 25, "Compressor Mix": 26, "Gate Expander": 27,
     "Gate Attack": 28, "Gate Hold": 29, "Gate Threshold": 30, "Gate Range": 31, "Gate Release": 32,
     "Dynamics Pre-EQ": 34, "Output Trim": 39, "Filters In": 46, "Compressor Auto Make-up": 49}
for title, i in P.items():
    if PARAMS[i]["title"] != title:
        sys.exit("sslcs2_params.json: parameter %d is %r, expected %r (plug-in update? fix the indices)"
                 % (i, PARAMS[i]["title"], title))

DEVICE_W, DEVICE_H = 668, 169

# knob rings and needles as in the console profile, plus the gate, which the console leaves out
ROLES = dict(profile_roles("sslcs2"), **{"Gate Threshold": {"needle": "threshold"},
                                         "Gate Range": {"needle": "ratio"},
                                         "Gate Release": {"needle": "release"},
                                         "Gate Hold": {"needle": "release"}})
s = Strip(PARAMS, text_dim=TEXT_DIM, tick=TICK, roles=ROLES)
panel, comment = s.panel, s.comment
ssl_dial, ssl_button = s.plugin_dial, s.plugin_button

# =============================================================== DSP (patching view)
host, mapper = s.host(PLUGIN_NAME, "sslcs2host", "sslcs2state", "SSL CS2 State", "sslcs2_map.js")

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
ssl_dial("INPUT", 17, R1_LBL, R1_KNOB, K, "Input", P["Input Trim"], "Input Trim", "Input", "db", "black")
ssl_button("Polarity", P["Polarity"], "Polarity", [8, B1, 52, 15], "Ø", "Ø", "amber")

# ---- FILTERS (HPF fully left = OUT; LPF fully right = OUT, which is the parameter's top end)
ssl_dial("HPF", 79, R1_LBL, R1_KNOB, K, "HPF", P["High Pass Filter"], "HPF", "HPF", "hz", "white", out="low")
ssl_dial("LPF", 79, R2_LBL, R2_KNOB, K, "LPF", P["Low Pass Filter"], "LPF", "LPF", "hz", "white", scale=1000.,
         rng=(3000., 22000.), out="high")
s.spec[-1]["outNorm"] = 1
ssl_button("FiltersIn", P["Filters In"], "Filters In", [72, B1, 48, 15], "FLT IN", "FLT IN", "green")

# ---- EQ (LF | LMF | HMF | HF)
EQX = {"LF": 133, "LMF": 177, "HMF": 259, "HF": 339}
ssl_dial("LF", EQX["LF"] + 4, R1_LBL, R1_KNOB, K, "LF_Gain", P["LF Gain"], "LF Gain", "LF", "db", "black",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["LF"] + 4, R2_LBL, R2_KNOB, K, "LF_Freq", P["LF Frequency"], "LF Freq", "LF Hz", "hz", "black")
ssl_dial("LMF", EQX["LMF"] + 19, R1_LBL, R1_KNOB, K, "LMF_Gain", P["LMF Gain"], "LMF Gain", "LMF", "db", "blue",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["LMF"], R2_LBL, R2_KNOB, K, "LMF_Freq", P["LMF Frequency"], "LMF Freq", "LMF Hz", "hz", "blue",
         scale=1000.)
ssl_dial("Q", EQX["LMF"] + 38, R2_LBL, R2_KNOB, K, "LMF_Q", P["LMF Q"], "LMF Q", "LMF Q", "float", "blue")
ssl_dial("HMF", EQX["HMF"] + 19, R1_LBL, R1_KNOB, K, "HMF_Gain", P["HMF Gain"], "HMF Gain", "HMF", "db", "green",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["HMF"], R2_LBL, R2_KNOB, K, "HMF_Freq", P["HMF Freq"], "HMF Freq", "HMF Hz", "hz", "green",
         scale=1000.)
ssl_dial("Q", EQX["HMF"] + 38, R2_LBL, R2_KNOB, K, "HMF_Q", P["HMF Q"], "HMF Q", "HMF Q", "float", "green")
ssl_dial("HF", EQX["HF"] + 6, R1_LBL, R1_KNOB, K, "HF_Gain", P["HF Gain"], "HF Gain", "HF", "db", "red",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["HF"] + 6, R2_LBL, R2_KNOB, K, "HF_Freq", P["HF Freq"], "HF Freq", "HF Hz", "hz", "red",
         scale=1000.)
ssl_button("LF_Bell", P["LF Type"], "LF Bell", [EQX["LF"], B1, 42, 15], "BELL", "BELL", "amber")
ssl_button("HF_Bell", P["HF Type"], "HF Bell", [EQX["HF"] + 3, B1, 40, 15], "BELL", "BELL", "amber")
ssl_button("EQIn", P["EQ In"], "EQ In", [EQX["LF"], B2, 56, 15], "EQ IN", "EQ IN", "green")
ssl_button("EQType", P["EQ Type"], "EQ Type", [EQX["LF"] + 61, B2, 56, 15], "G-TYPE", "E-TYPE", "white")  # 1 = E
ssl_button("DynPre", P["Dynamics Pre-EQ"], "Dyn Pre EQ", [EQX["LF"] + 122, B2, 56, 15], "DYN PRE", "DYN PRE",
           "amber")

# ---- DYNAMICS
DX = [376, 416, 456, 496]
ssl_dial("RATIO", DX[0], R1_LBL, R1_KNOB, K, "Ratio", P["Compressor Ratio"], "Comp Ratio", "Ratio", "custom",
         "white", inf=100., units="%0.1f:1")
ssl_dial("THRESH", DX[1], R1_LBL, R1_KNOB, K, "CompThresh", P["Compressor Threshold"], "Comp Threshold",
         "C Thresh", "db", "white")
ssl_dial("RELEASE", DX[2], R1_LBL, R1_KNOB, K, "CompRel", P["Compressor Release"], "Comp Release", "C Rel",
         "custom", "white", units="%0.2f s")
ssl_dial("MIX", DX[3], R1_LBL, R1_KNOB, K, "CompMix", P["Compressor Mix"], "Comp Mix", "Mix", "custom", "white",
         units="%0.0f %%")
GLBL = rgba("#8fd3a0")
ssl_dial("RANGE", DX[0], R2_LBL, R2_KNOB, K, "GateRange", P["Gate Range"], "Gate Range", "Range", "db", "black",
         lblcol=GLBL)
ssl_dial("THRESH", DX[1], R2_LBL, R2_KNOB, K, "GateThresh", P["Gate Threshold"], "Gate Threshold", "G Thresh", "db",
         "black", lblcol=GLBL)
ssl_dial("RELEASE", DX[2], R2_LBL, R2_KNOB, K, "GateRel", P["Gate Release"], "Gate Release", "G Rel", "custom",
         "black", units="%0.2f s", lblcol=GLBL)
ssl_dial("HOLD", DX[3], R2_LBL, R2_KNOB, K, "GateHold", P["Gate Hold"], "Gate Hold", "G Hold", "custom",
         "black", units="%0.2f s", lblcol=GLBL)
ssl_button("DynIn", P["Dynamics In"], "Dynamics In", [DX[0] - 2, B1, 38, 15], "DYN IN", "DYN IN", "red")
ssl_button("CompFast", P["Compressor Fast Attack"], "Comp Fast", [DX[1] - 2, B1, 38, 15], "F.ATK", "F.ATK",
           "amber")
ssl_button("CompPeak", P["Compressor Peak"], "Comp Peak", [DX[2] - 2, B1, 38, 15], "PEAK", "PEAK", "amber")
ssl_button("AutoMakeup", P["Compressor Auto Make-up"], "Auto Makeup", [DX[3] - 2, B1, 38, 15], "AUTO", "AUTO",
           "amber")
ssl_button("GateExp", P["Gate Expander"], "Gate Exp", [DX[0] - 2, B2, 38, 15], "EXP", "EXP", "amber")
ssl_button("GateFast", P["Gate Attack"], "Gate Fast", [DX[1] - 2, B2, 38, 15], "F.ATK", "F.ATK", "amber")
comment("GATE / EXP", [DX[2] - 6, B2 + 2, 84, 11], size=7.0, color=rgba("#7fcf92"))

grm = s.gr_meter(host, mapper, [536, 16, 34, 148])   # bottom LED: DYN IN

# ---- OUTPUT
ssl_dial("OUTPUT", 584, R1_LBL, R1_KNOB, K, "Output", P["Output Trim"], "Output Trim", "Output", "db", "black")
s.output_meters(host, [624, 634], 18, 144)
comment("L R", [618, 162 - 12, 30, 10], size=6.5, color=TEXT_DIM)
ed = s.editor_button([581, B1 - 22, 38, 15])
comment("SSL CS 2", [579, 108, 44, 10], size=7.0, color=TEXT, varname="status")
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
s.write(ROOT, "SSLCS2", os.path.join(HERE, "sslcs2_map_template.js"), "sslcs2_map.js", DEVICE_W, DEVICE_H,
        "ClassicStrip-style panel for the SSL Native Channel Strip 2 VST3 (hosted by vst3host~), "
        "with gain-reduction meter")

print("boxes:", len(s.boxes), "lines:", len(s.lines), "mapped params:", len(s.spec))
