#!/usr/bin/env python3
"""
Builds SSL4KB.amxd (Max for Live audio effect) + patchers/SSL4KB.maxpat

A ClassicStrip-style panel on top of the real SSL 4K B VST3, hosted by the vst3host~ external:

  plugin~ -> vst3host~ "SSL 4K B" -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_grmeter.js LED meter
                 |  info outlet (param / loaded ...) -> ssl4kb_map.js -> panel (set, no feedback)
  panel live.dial/live.text -> [prepend <varname>] -> ssl4kb_map.js -> "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

The layout follows SSL4KGE. The 4K B's compressor ratio and both releases are switches with a
few positions, so they are stepped dials (plugin_enum) here. The generic strip builder is
../../shared/strip.py. Each parameter's taper comes from other/ssl4kb_params.json
(tools/build_dump.sh).

Usage: python3 other/build_device.py
  writes dist/PoormansConsole/SSL4KB.amxd (frozen), code/ssl4kb_map.js,
  patchers/SSL4KB.maxpat and patchers/SSL4KB_test.maxpat
"""
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(ROOT)), "shared"))
import json  # noqa: E402
from strip import Strip, profile_roles, load_params, raw_table, simplify, norm_to_phys, rgba  # noqa: E402

# SSL 4K B faceplate: near black. The palette lives in the console profile, so
# PoormansConsole draws this device's block in the same colours.
PROFILE = os.path.join(os.path.dirname(os.path.dirname(ROOT)), "PoormansConsole", "profiles", "ssl4kb.json")
COLORS = json.load(open(PROFILE, encoding="utf-8"))["colors"]
BG = rgba(COLORS["bg"])
SECTION = rgba(COLORS["section"])
SECTION_BORDER = rgba(COLORS["border"])
TEXT = rgba(COLORS["text"])
TEXT_DIM = rgba(COLORS["dim"])
TICK = rgba(COLORS["tick"], 0.85)

PLUGIN_NAME = "SSL 4K B"
PARAMS = load_params(os.path.join(HERE, "ssl4kb_params.json"))

# Parameter indices (tools/build_dump.sh); the build stops if an SSL update moves one
P = {"Input Trim": 2, "Pre IN": 3, "Mic": 4, "Polarity": 5, "Output Trim": 7,
     "High Pass Filter": 10, "Low Pass Filter": 11, "EQ In": 14,
     "LF Frequency": 16, "LF Gain": 17, "LF Type": 18, "LMF Frequency": 19, "LMF Gain": 20, "LMF Q": 21,
     "HMF Frequency": 22, "HMF Gain": 23, "HMF Q": 24, "HF Frequency": 25, "HF Gain": 26, "HF Type": 27,
     "Dynamics In": 28, "Dynamics Pre-EQ": 29, "Compressor Ratio": 30, "Compressor Threshold": 31,
     "Compressor Release": 32, "Compressor Mix": 33, "Gate Range": 34, "Gate Threshold": 35,
     "Gate Release": 36, "Gate Expander": 37, "Analogue VCA": 43, "Filters In": 44,
     "Compressor Auto Make-up": 47}
for title, i in P.items():
    if PARAMS[i]["title"] != title:
        sys.exit("ssl4kb_params.json: parameter %d is %r, expected %r (plug-in update? fix the indices)"
                 % (i, PARAMS[i]["title"], title))

DEVICE_W, DEVICE_H = 668, 169

# knob rings and needles as in the console profile, plus the gate, which the console leaves out
ROLES = dict(profile_roles("ssl4kb"), **{"Gate Threshold": {"needle": "threshold"},
                                         "Gate Range": {"needle": "ratio"},
                                         "Gate Release Step": {"needle": "release"}})
s = Strip(PARAMS, text_dim=TEXT_DIM, tick=TICK, roles=ROLES)
panel, comment, dial = s.panel, s.comment, s.dial
ssl_dial, ssl_button, ssl_enum = s.plugin_dial, s.plugin_button, s.plugin_enum

# =============================================================== DSP (patching view)
host, mapper = s.host(PLUGIN_NAME, "ssl4kbhost", "ssl4kbstate", "SSL 4K B State", "ssl4kb_map.js")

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
ssl_dial("INPUT", 17, R1_LBL, R1_KNOB, K, "Input", P["Input Trim"], "Input Trim", "Input", "db", "grey")
ssl_dial("MIC", 17, R2_LBL, R2_KNOB, K, "Mic", P["Mic"], "Mic Gain", "Mic", "db", "red")
ssl_button("Polarity", P["Polarity"], "Polarity", [8, B1, 52, 15], "Ø", "Ø", "amber")
ssl_button("Pre", P["Pre IN"], "Pre In", [8, B2, 52, 15], "PRE", "PRE", "red")

# ---- FILTERS (dial fully left / right = OUT, like the plug-in)
ssl_dial("HPF", 79, R1_LBL, R1_KNOB, K, "HPF", P["High Pass Filter"], "HPF", "HPF", "hz", "grey", out="low")
ssl_dial("LPF", 79, R2_LBL, R2_KNOB, K, "LPF", P["Low Pass Filter"], "LPF", "LPF", "hz", "grey", scale=1000.,
         rng=(3000., 22000.), out="high")
ssl_button("FiltersIn", P["Filters In"], "Filters In", [72, B1, 48, 15], "FLT IN", "FLT IN", "green")

# ---- EQ (LF | LMF | HMF | HF): blue gains, grey frequencies, as on the 4K B
EQX = {"LF": 133, "LMF": 177, "HMF": 259, "HF": 339}
ssl_dial("LF", EQX["LF"] + 4, R1_LBL, R1_KNOB, K, "LF_Gain", P["LF Gain"], "LF Gain", "LF", "db", "navy",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["LF"] + 4, R2_LBL, R2_KNOB, K, "LF_Freq", P["LF Frequency"], "LF Freq", "LF Hz", "hz", "grey")
ssl_dial("LMF", EQX["LMF"] + 19, R1_LBL, R1_KNOB, K, "LMF_Gain", P["LMF Gain"], "LMF Gain", "LMF", "db", "navy",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["LMF"], R2_LBL, R2_KNOB, K, "LMF_Freq", P["LMF Frequency"], "LMF Freq", "LMF Hz", "hz", "grey",
         scale=1000.)
ssl_dial("Q", EQX["LMF"] + 38, R2_LBL, R2_KNOB, K, "LMF_Q", P["LMF Q"], "LMF Q", "LMF Q", "float", "grey")
ssl_dial("HMF", EQX["HMF"] + 19, R1_LBL, R1_KNOB, K, "HMF_Gain", P["HMF Gain"], "HMF Gain", "HMF", "db", "navy",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["HMF"], R2_LBL, R2_KNOB, K, "HMF_Freq", P["HMF Frequency"], "HMF Freq", "HMF Hz", "hz", "grey",
         scale=1000.)
ssl_dial("Q", EQX["HMF"] + 38, R2_LBL, R2_KNOB, K, "HMF_Q", P["HMF Q"], "HMF Q", "HMF Q", "float", "grey")
ssl_dial("HF", EQX["HF"] + 6, R1_LBL, R1_KNOB, K, "HF_Gain", P["HF Gain"], "HF Gain", "HF", "db", "navy",
         lblcol=TEXT, bold=True)
ssl_dial("FREQ", EQX["HF"] + 6, R2_LBL, R2_KNOB, K, "HF_Freq", P["HF Frequency"], "HF Freq", "HF Hz", "hz", "grey",
         scale=1000.)
ssl_button("LF_Bell", P["LF Type"], "LF Bell", [EQX["LF"], B1, 42, 15], "BELL", "BELL", "amber")
ssl_button("HF_Bell", P["HF Type"], "HF Bell", [EQX["HF"] + 3, B1, 40, 15], "BELL", "BELL", "amber")
ssl_button("EQIn", P["EQ In"], "EQ In", [EQX["LF"], B2, 56, 15], "EQ IN", "EQ IN", "green")
ssl_button("DynPre", P["Dynamics Pre-EQ"], "Dyn Pre EQ", [EQX["LF"] + 61, B2, 56, 15], "DYN PRE", "DYN PRE", "amber")

# ---- DYNAMICS
DX = [376, 416, 456, 496]
ssl_enum("RATIO", DX[0], R1_LBL, R1_KNOB, K, "Ratio", P["Compressor Ratio"], "Comp Ratio Step", "Ratio Step",
         "grey")
# Threshold runs +10 dB (left) -> -20 dB (right) as on the console. live.dial can't have min > max,
# so it is an enum of 0.5 dB steps (index 0..60); ssl4kb_map.js converts index <-> dB.
_thr = P["Compressor Threshold"]
_thr_t = simplify(raw_table(PARAMS, _thr))
s.spec_for("CompThresh", _thr, _thr_t, enumStart=10.0, enumStep=-0.5, enumMax=60)
comment("THRESH", [DX[1] - 8, R1_LBL, K + 16, 11], size=7.5, color=TEXT_DIM, bold=False)
_thr_id = dial("CompThresh", "Comp Threshold", "C Thresh", [DX[1], R1_KNOB, K, K], 0, 60, 0)
s.make_enum(_thr_id, ["%+.1f dB" % (10 - 0.5 * i) for i in range(61)],
            int(round((10 - norm_to_phys(_thr_t, s.default_norm(_thr))) / 0.5)))
ssl_enum("RELEASE", DX[2], R1_LBL, R1_KNOB, K, "CompRel", P["Compressor Release"], "Comp Release Step",
         "C Rel Step", "grey")
ssl_dial("MIX", DX[3], R1_LBL, R1_KNOB, K, "CompMix", P["Compressor Mix"], "Comp Mix", "Mix", "custom", "grey",
         units="%0.0f %%")
GLBL = rgba("#8fd3a0")
ssl_dial("RANGE", DX[0], R2_LBL, R2_KNOB, K, "GateRange", P["Gate Range"], "Gate Range", "Range", "db", "gate",
         lblcol=GLBL)
ssl_dial("THRESH", DX[1], R2_LBL, R2_KNOB, K, "GateThresh", P["Gate Threshold"], "Gate Threshold", "G Thresh", "db",
         "gate", lblcol=GLBL)
ssl_enum("RELEASE", DX[2], R2_LBL, R2_KNOB, K, "GateRel", P["Gate Release"], "Gate Release Step", "G Rel Step",
         "gate", lblcol=GLBL)
comment("GATE /", [DX[3] - 6, R2_KNOB + 8, 46, 11], size=7.0, color=rgba("#7fcf92"))
comment("EXP", [DX[3] - 6, R2_KNOB + 19, 46, 11], size=7.0, color=rgba("#7fcf92"))
ssl_button("DynIn", P["Dynamics In"], "Dynamics In", [DX[0] - 2, B1, 38, 15], "DYN IN", "DYN IN", "red")
ssl_button("AutoMakeup", P["Compressor Auto Make-up"], "Auto Makeup", [DX[1] - 2, B1, 38, 15], "AUTO", "AUTO",
           "amber")
ssl_button("GateExp", P["Gate Expander"], "Gate Exp", [DX[0] - 2, B2, 38, 15], "EXP", "EXP", "amber")

grm = s.gr_meter(host, mapper, [536, 16, 34, 148])   # bottom LED: DYN IN

# ---- OUTPUT
ssl_dial("OUTPUT", 584, R1_LBL, R1_KNOB, K, "Output", P["Output Trim"], "Output Trim", "Output", "db", "grey")
s.output_meters(host, [624, 634], 18, 144)
comment("L R", [618, 162 - 12, 30, 10], size=6.5, color=TEXT_DIM)
ssl_button("Analog", P["Analogue VCA"], "Analogue VCA", [581, B1 - 40, 38, 15], "ANALOG", "ANALOG", "red")
ed = s.editor_button([581, B1 - 22, 38, 15])
comment("SSL 4K B", [579, 108, 44, 10], size=7.0, color=TEXT, varname="status")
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
s.write(ROOT, "SSL4KB", os.path.join(HERE, "ssl4kb_map_template.js"), "ssl4kb_map.js", DEVICE_W, DEVICE_H,
        "ClassicStrip-style panel for the SSL 4K B VST3 (hosted by vst3host~), with gain-reduction meter")

print("boxes:", len(s.boxes), "lines:", len(s.lines), "mapped params:", len(s.spec))
