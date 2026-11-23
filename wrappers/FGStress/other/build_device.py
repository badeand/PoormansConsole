#!/usr/bin/env python3
"""
Builds FGStress.amxd (Max for Live audio effect) + patchers/FGStress.maxpat

A ClassicStrip-style panel on top of Slate Digital's VM FG-Stress VST3 (a Distressor-style
compressor), hosted by the vst3host~ external:

  plugin~ -> vst3host~ ".../VM FG-Stress.vst3" -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_grmeter.js LED meter
                 |  info outlet (param / loaded ...) -> fgstress_map.js -> panel (set, no feedback)
  panel live.dial/live.text -> [prepend <varname>] -> fgstress_map.js -> "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

The generic strip builder (tapers, control factories, host wiring, .amxd writing) is
../../shared/strip.py. Each parameter's taper comes from other/fgstress_params.json
(tools/build_dump.sh).

Usage: python3 other/build_device.py
  writes dist/PoormansConsole/FGStress.amxd (frozen), code/fgstress_map.js,
  patchers/FGStress.maxpat and patchers/FGStress_test.maxpat
"""
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(ROOT)), "shared"))
from strip import Strip, profile_roles, load_params, BG, SECTION, SECTION_BORDER, TEXT, TEXT_DIM  # noqa: E402

# The bundle sits in a vendor subfolder, so vst3host~ gets the full path.
PLUGIN_NAME = "/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-Stress.vst3"
PARAMS = load_params(os.path.join(HERE, "fgstress_params.json"))

# VM FG-Stress parameter indices (other/fgstress_params.json)
P_BYPASS, P_INPUT, P_ATTACK, P_RELEASE, P_OUTPUT, P_RATIO = 0, 1, 2, 3, 4, 5
P_DET_HP, P_DET_PEAK, P_DET_LINK, P_AUDIO_HP, P_DIST, P_MIX = 6, 7, 8, 9, 10, 11
P_IN_GAIN, P_OUT_GAIN = 13, 14
EXPECT = {P_BYPASS: "Bypass", P_INPUT: "Input", P_ATTACK: "Attack", P_RELEASE: "Release",
          P_OUTPUT: "Output", P_RATIO: "Ratio", P_DET_HP: "Detector HP", P_DET_PEAK: "Detector Peak",
          P_DET_LINK: "Detector Link", P_AUDIO_HP: "Audio HP", P_DIST: "Distortion", P_MIX: "Mix",
          P_IN_GAIN: "Main Input Gain", P_OUT_GAIN: "Main Output Gain"}
for i, title in EXPECT.items():
    if PARAMS[i]["title"] != title:
        sys.exit("fgstress_params.json: parameter %d is %r, expected %r (plug-in update? fix the indices)"
                 % (i, PARAMS[i]["title"], title))

DEVICE_W, DEVICE_H = 366, 169

s = Strip(PARAMS, roles=profile_roles("fgstress"))
comment = s.comment

# =============================================================== DSP (patching view)
host, mapper = s.host(PLUGIN_NAME, "fghost", "fgstate", "FG State", "fgstress_map.js", host_w=460)

# =============================================================== Presentation / UI
s.panel([0, 0, DEVICE_W, DEVICE_H], BG)
SECTIONS = [("INPUT", 3, 64), ("COMPRESSOR", 70, 104), ("AUDIO", 177, 64), ("OUTPUT", 244, 119)]
for name, sx, sw in SECTIONS:
    s.panel([sx, 2, sw, DEVICE_H - 4], SECTION, SECTION_BORDER, rounded=6)
    comment(name, [sx, 3, sw, 12], size=8.5, color=TEXT)

R1_LBL, R1_KNOB, R2_LBL, R2_KNOB = 15, 26, 72, 83
TEN = 0.01      # the 0..10.5 knobs show 2 decimals below 10, 1 above: ignore that rounding
B1, B2 = 130, 148
K = 40

# ---- INPUT
s.plugin_dial("INPUT", 15, R1_LBL, R1_KNOB, K, "Input", P_INPUT, "Input", "Input", "float", "black",
              lblcol=TEXT, bold=True, tol=TEN)
s.plugin_dial("IN dB", 15, R2_LBL, R2_KNOB, K, "InGain", P_IN_GAIN, "Input Gain", "In Gain", "db", "grey")

# ---- COMPRESSOR
CX = [78, 126]
s.plugin_dial("ATTACK", CX[0], R1_LBL, R1_KNOB, K, "Attack", P_ATTACK, "Attack", "Attack", "float", "black",
              lblcol=TEXT, bold=True, tol=TEN)
s.plugin_dial("RELEASE", CX[1], R1_LBL, R1_KNOB, K, "Release", P_RELEASE, "Release", "Release", "float",
              "black", lblcol=TEXT, bold=True, tol=TEN)
s.plugin_enum("RATIO", CX[0], R2_LBL, R2_KNOB, K, "Ratio", P_RATIO, "Ratio", "Ratio", "grey",
              labels=["1:1", "2:1", "3:1", "4:1", "6:1", "10:1 Opto", "20:1", "Nuke"])
s.plugin_dial("MIX", CX[1], R2_LBL, R2_KNOB, K, "Mix", P_MIX, "Mix", "Mix", "custom", "grey",
              units="%0.0f %%")
s.plugin_button("DetHP", P_DET_HP, "Detector HP", [74, B1, 46, 15], "DET HP", "DET HP", "green")
s.plugin_button("DetPeak", P_DET_PEAK, "Detector Peak", [124, B1, 46, 15], "PEAK", "PEAK", "amber")
s.plugin_button("DetLink", P_DET_LINK, "Stereo Link", [74, B2, 46, 15], "LINK", "LINK", "amber")

# ---- AUDIO
s.plugin_enum("DIST", 189, R1_LBL, R1_KNOB, K, "Dist", P_DIST, "Distortion", "Dist", "grey",
              labels=["Off", "Dist 2", "Dist 3"])
s.plugin_button("AudioHP", P_AUDIO_HP, "Audio HP", [181, B1, 56, 15], "AUDIO HP", "AUDIO HP", "green")

# ---- OUTPUT
s.plugin_dial("OUTPUT", 252, R1_LBL, R1_KNOB, K, "Output", P_OUTPUT, "Output", "Output", "float", "black",
              lblcol=TEXT, bold=True, tol=TEN)
s.plugin_dial("OUT dB", 252, R2_LBL, R2_KNOB, K, "OutGain", P_OUT_GAIN, "Output Gain", "Out Gain", "db", "grey")
grm = s.gr_meter(host, mapper, [298, 16, 34, 148])     # bottom LED: IN (not bypassed)
s.output_meters(host, [340, 350], 18, 144)
comment("L R", [334, 150, 30, 10], size=6.5, color=TEXT_DIM)
ed = s.editor_button([250, B1, 44, 15])
comment("FG-Stress", [246, 148, 52, 10], size=7.0, color=TEXT, varname="status")
comment("wrapper", [246, 157, 52, 10], size=6.5, color=TEXT_DIM, bold=False)

s.finish(host, mapper, ed, grm, "IN")

# =============================================================== write
s.write(ROOT, "FGStress", os.path.join(HERE, "fgstress_map_template.js"), "fgstress_map.js",
        DEVICE_W, DEVICE_H,
        "ClassicStrip-style panel for Slate Digital's VM FG-Stress VST3 (hosted by vst3host~), "
        "with gain-reduction meter")

print("boxes:", len(s.boxes), "lines:", len(s.lines), "mapped params:", len(s.spec))
