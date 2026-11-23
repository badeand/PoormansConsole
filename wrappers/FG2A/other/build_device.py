#!/usr/bin/env python3
"""
Builds FG2A.amxd (Max for Live audio effect) + patchers/FG2A.maxpat

A ClassicStrip-style panel on top of Slate Digital's VM FG-2A VST3 (an LA-2A-style optical
leveler), hosted by the vst3host~ external:

  plugin~ -> vst3host~ ".../VM FG-2A.vst3" -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_grmeter.js LED meter
                 |  info outlet (param / loaded ...) -> fg2a_map.js -> panel (set, no feedback)
  panel live.dial/live.text -> [prepend <varname>] -> fg2a_map.js -> "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

The generic strip builder (tapers, control factories, host wiring, .amxd writing) is
../../shared/strip.py. Each parameter's taper comes from other/fg2a_params.json
(tools/build_dump.sh).

Usage: python3 other/build_device.py
  writes dist/PoormansConsole/FG2A.amxd (frozen), code/fg2a_map.js,
  patchers/FG2A.maxpat and patchers/FG2A_test.maxpat
"""
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(ROOT)), "shared"))
import json  # noqa: E402
from strip import Strip, profile_roles, load_params, rgba  # noqa: E402

# FG-2A faceplate: light grey-green with dark ink (issue #21). The palette lives in the console
# profile, so PoormansConsole draws this device's block in the same colours.
PROFILE = os.path.join(os.path.dirname(os.path.dirname(ROOT)), "PoormansConsole", "profiles", "fg2a.json")
COLORS = json.load(open(PROFILE, encoding="utf-8"))["colors"]
BG = rgba(COLORS["bg"])
SECTION = rgba(COLORS["section"])
SECTION_BORDER = rgba(COLORS["border"])
TEXT = rgba(COLORS["text"])
TEXT_DIM = rgba(COLORS["dim"])
TICK = rgba(COLORS["tick"], 0.85)

# The bundle sits in a vendor subfolder, so vst3host~ gets the full path.
PLUGIN_NAME = "/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-2A.vst3"
PARAMS = load_params(os.path.join(HERE, "fg2a_params.json"))

# VM FG-2A parameter indices (other/fg2a_params.json)
P_BYPASS, P_PEAK, P_GAIN, P_MIX, P_MODE, P_HF, P_LINK = 0, 1, 2, 3, 4, 5, 6
P_IN_GAIN, P_OUT_GAIN = 8, 9
EXPECT = {P_BYPASS: "Bypass", P_PEAK: "Peak Reduction", P_GAIN: "Gain", P_MIX: "Mix", P_MODE: "Mode",
          P_HF: "High Frequency Filter", P_LINK: "Stereo Link",
          P_IN_GAIN: "Main Input Gain", P_OUT_GAIN: "Main Output Gain"}
for i, title in EXPECT.items():
    if PARAMS[i]["title"] != title:
        sys.exit("fg2a_params.json: parameter %d is %r, expected %r (plug-in update? fix the indices)"
                 % (i, PARAMS[i]["title"], title))

DEVICE_W, DEVICE_H = 299, 169

s = Strip(PARAMS, text_dim=TEXT_DIM, tick=TICK, meter_ink=TEXT, roles=profile_roles("fg2a"))
comment = s.comment

# =============================================================== DSP (patching view)
host, mapper = s.host(PLUGIN_NAME, "fg2ahost", "fg2astate", "FG-2A State", "fg2a_map.js", host_w=460)

# =============================================================== Presentation / UI
s.panel([0, 0, DEVICE_W, DEVICE_H], BG)
SECTIONS = [("INPUT", 3, 64), ("LEVELER", 70, 104), ("OUTPUT", 177, 119)]
for name, sx, sw in SECTIONS:
    s.panel([sx, 2, sw, DEVICE_H - 4], SECTION, SECTION_BORDER, rounded=6)
    comment(name, [sx, 3, sw, 12], size=8.5, color=TEXT)

R1_LBL, R1_KNOB, R2_LBL, R2_KNOB = 15, 26, 72, 83
HUNDRED = 0.01  # the 0..110 knobs show 2 decimals below 10, 1 below 100, none above: ignore that rounding
B1 = 130
K = 40

# ---- INPUT
s.plugin_dial("IN dB", 15, R1_LBL, R1_KNOB, K, "InGain", P_IN_GAIN, "Input Gain", "In Gain", "db", "grey")

# ---- LEVELER
CX = [78, 126]
s.plugin_dial("PEAK RED", CX[0], R1_LBL, R1_KNOB, K, "PeakRed", P_PEAK, "Peak Reduction", "Peak Red",
              "float", "black", lblcol=TEXT, bold=True, tol=HUNDRED)
s.plugin_dial("GAIN", CX[1], R1_LBL, R1_KNOB, K, "Gain", P_GAIN, "Gain", "Gain", "float", "black",
              lblcol=TEXT, bold=True, tol=HUNDRED)
s.plugin_dial("HF", CX[0], R2_LBL, R2_KNOB, K, "HF", P_HF, "High Frequency Filter", "HF", "custom", "grey",
              units="%0.0f %%")
s.plugin_dial("MIX", CX[1], R2_LBL, R2_KNOB, K, "Mix", P_MIX, "Mix", "Mix", "custom", "grey",
              units="%0.0f %%")
s.plugin_button("Mode", P_MODE, "Mode", [74, B1, 46, 15], "COMP", "LIMIT", "amber")
s.plugin_button("Link", P_LINK, "Stereo Link", [124, B1, 46, 15], "LINK", "LINK", "amber")

# ---- OUTPUT
s.plugin_dial("OUT dB", 185, R1_LBL, R1_KNOB, K, "OutGain", P_OUT_GAIN, "Output Gain", "Out Gain", "db", "grey")
grm = s.gr_meter(host, mapper, [231, 16, 34, 148])     # bottom LED: IN (not bypassed)
s.output_meters(host, [273, 283], 18, 144)
comment("L R", [267, 150, 30, 10], size=6.5, color=TEXT_DIM)
ed = s.editor_button([183, B1, 44, 15])
comment("FG-2A", [179, 148, 52, 10], size=7.0, color=TEXT, varname="status")
comment("wrapper", [179, 157, 52, 10], size=6.5, color=TEXT_DIM, bold=False)

s.finish(host, mapper, ed, grm, "IN")

# =============================================================== write
s.write(ROOT, "FG2A", os.path.join(HERE, "fg2a_map_template.js"), "fg2a_map.js",
        DEVICE_W, DEVICE_H,
        "ClassicStrip-style panel for Slate Digital's VM FG-2A VST3 (hosted by vst3host~), "
        "with gain-reduction meter")

print("boxes:", len(s.boxes), "lines:", len(s.lines), "mapped params:", len(s.spec))
