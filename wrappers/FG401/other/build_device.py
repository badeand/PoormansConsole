#!/usr/bin/env python3
"""
Builds FG401.amxd (Max for Live audio effect) + patchers/FG401.maxpat

A ClassicStrip-style panel on top of Slate Digital's VM FG-401 VST3 (a VCA compressor),
hosted by the vst3host~ external:

  plugin~ -> vst3host~ ".../VM FG-401.vst3" -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_grmeter.js LED meter
                 |  info outlet (param / loaded ...) -> fg401_map.js -> panel (set, no feedback)
  panel live.dial/live.text -> [prepend <varname>] -> fg401_map.js -> "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

The generic strip builder (tapers, control factories, host wiring, .amxd writing) is
../../shared/strip.py. Each parameter's taper comes from other/fg401_params.json
(tools/build_dump.sh).

Usage: python3 other/build_device.py
  writes dist/PoormansConsole/FG401.amxd (frozen), code/fg401_map.js,
  patchers/FG401.maxpat and patchers/FG401_test.maxpat
"""
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(ROOT)), "shared"))
import json  # noqa: E402
from strip import Strip, profile_roles, load_params, rgba  # noqa: E402

# FG-401 faceplate: red with cream ink (sampled from the editor, issue #18). The palette lives
# in the console profile, so PoormansConsole draws this device's block in the same colours.
PROFILE = os.path.join(os.path.dirname(os.path.dirname(ROOT)), "PoormansConsole", "profiles", "fg401.json")
COLORS = json.load(open(PROFILE, encoding="utf-8"))["colors"]
BG = rgba(COLORS["bg"])
SECTION = rgba(COLORS["section"])
SECTION_BORDER = rgba(COLORS["border"])
TEXT = rgba(COLORS["text"])
TEXT_DIM = rgba(COLORS["dim"])
TICK = rgba(COLORS["tick"], 0.85)

# The bundle sits in a vendor subfolder, so vst3host~ gets the full path.
PLUGIN_NAME = "/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-401.vst3"
PARAMS = load_params(os.path.join(HERE, "fg401_params.json"))

# VM FG-401 parameter indices (other/fg401_params.json)
P_BYPASS, P_THRESH, P_RATIO, P_ATTACK, P_RELEASE, P_MAKEUP, P_MIX = 0, 1, 2, 3, 4, 5, 6
P_XFMR, P_CIRCUIT, P_IN_GAIN, P_OUT_GAIN = 7, 8, 10, 11
EXPECT = {P_BYPASS: "Bypass", P_THRESH: "Threshold", P_RATIO: "Ratio", P_ATTACK: "Attack",
          P_RELEASE: "Release", P_MAKEUP: "Make-Up Gain", P_MIX: "Mix", P_XFMR: "Transformer",
          P_CIRCUIT: "Circuit", P_IN_GAIN: "Main Input Gain", P_OUT_GAIN: "Main Output Gain"}
for i, title in EXPECT.items():
    if PARAMS[i]["title"] != title:
        sys.exit("fg401_params.json: parameter %d is %r, expected %r (plug-in update? fix the indices)"
                 % (i, PARAMS[i]["title"], title))

DEVICE_W, DEVICE_H = 299, 169

s = Strip(PARAMS, text_dim=TEXT_DIM, tick=TICK, meter_ink=TEXT, roles=profile_roles("fg401"))
comment = s.comment

# =============================================================== DSP (patching view)
host, mapper = s.host(PLUGIN_NAME, "fg401host", "fg401state", "FG-401 State", "fg401_map.js", host_w=460)

# =============================================================== Presentation / UI
s.panel([0, 0, DEVICE_W, DEVICE_H], BG)
SECTIONS = [("INPUT", 3, 64), ("COMPRESSOR", 70, 104), ("OUTPUT", 177, 119)]
for name, sx, sw in SECTIONS:
    s.panel([sx, 2, sw, DEVICE_H - 4], SECTION, SECTION_BORDER, rounded=6)
    comment(name, [sx, 3, sw, 12], size=8.5, color=TEXT)

R1_LBL, R1_KNOB, R2_LBL, R2_KNOB = 15, 26, 72, 83
B1 = 130
K = 40
STEPS6 = ["1", "2", "3", "4", "5", "6"]   # the editor marks these FAST .. SLOW

# ---- INPUT
s.plugin_dial("THRESH", 15, R1_LBL, R1_KNOB, K, "Thresh", P_THRESH, "Threshold", "Thresh", "db", "black",
              lblcol=TEXT, bold=True)
s.plugin_dial("IN dB", 15, R2_LBL, R2_KNOB, K, "InGain", P_IN_GAIN, "Input Gain", "In Gain", "db", "black")

# ---- COMPRESSOR
CX = [78, 126]
s.plugin_enum("ATTACK", CX[0], R1_LBL, R1_KNOB, K, "Attack", P_ATTACK, "Attack", "Attack", "black",
              labels=STEPS6, lblcol=TEXT, bold=True)
s.plugin_enum("RELEASE", CX[1], R1_LBL, R1_KNOB, K, "Release", P_RELEASE, "Release", "Release", "black",
              labels=STEPS6, lblcol=TEXT, bold=True)
s.plugin_enum("RATIO", CX[0], R2_LBL, R2_KNOB, K, "Ratio", P_RATIO, "Ratio", "Ratio", "black",
              labels=[d + ":1" for _, d in PARAMS[P_RATIO]["display"]])
s.plugin_dial("MIX", CX[1], R2_LBL, R2_KNOB, K, "Mix", P_MIX, "Mix", "Mix", "custom", "black",
              units="%0.0f %%")
s.plugin_button("Xfmr", P_XFMR, "Transformer", [74, B1, 46, 15], "XFMR", "XFMR", "amber")
s.plugin_button("Circuit", P_CIRCUIT, "Circuit", [124, B1, 46, 15], "CIRC 1", "CIRC 2", "white")

# ---- OUTPUT
s.plugin_dial("MAKEUP", 185, R1_LBL, R1_KNOB, K, "Makeup", P_MAKEUP, "Make-Up Gain", "Makeup", "db", "black",
              lblcol=TEXT, bold=True)
s.plugin_dial("OUT dB", 185, R2_LBL, R2_KNOB, K, "OutGain", P_OUT_GAIN, "Output Gain", "Out Gain", "db", "black")
grm = s.gr_meter(host, mapper, [231, 16, 34, 148])     # bottom LED: IN (not bypassed)
s.output_meters(host, [273, 283], 18, 144)
comment("L R", [267, 150, 30, 10], size=6.5, color=TEXT_DIM)
ed = s.editor_button([183, B1, 44, 15])
comment("FG-401", [179, 148, 52, 10], size=7.0, color=TEXT, varname="status")
comment("wrapper", [179, 157, 52, 10], size=6.5, color=TEXT_DIM, bold=False)

s.finish(host, mapper, ed, grm, "IN")

# =============================================================== write
s.write(ROOT, "FG401", os.path.join(HERE, "fg401_map_template.js"), "fg401_map.js",
        DEVICE_W, DEVICE_H,
        "ClassicStrip-style panel for Slate Digital's VM FG-401 VST3 (hosted by vst3host~), "
        "with gain-reduction meter")

print("boxes:", len(s.boxes), "lines:", len(s.lines), "mapped params:", len(s.spec))
