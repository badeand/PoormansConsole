#!/usr/bin/env python3
"""
Builds SSLBC2.amxd (Max for Live audio effect) + patchers/SSLBC2.maxpat

A panel on top of Solid State Logic's SSL Native Bus Compressor 2 VST3, hosted by the
vst3host~ external:

  plugin~ -> vst3host~ "SSL Native Bus Compressor 2" -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_needlemeter.js
                 |  info outlet (param / loaded ...) -> sslbc2_map.js -> panel (set, no feedback)
  panel live.dial/live.text -> [prepend <varname>] -> sslbc2_map.js -> "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

The generic strip builder (tapers, control factories, host wiring, .amxd writing) is
../../shared/strip.py. Each parameter's taper comes from other/sslbc2_params.json
(tools/build_dump.sh).

Usage: python3 other/build_device.py
  writes dist/PoormansConsole/SSLBC2.amxd (frozen), code/sslbc2_map.js,
  patchers/SSLBC2.maxpat and patchers/SSLBC2_test.maxpat
"""
import json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(ROOT)), "shared"))
from strip import Strip, load_params, rgba  # noqa: E402

# Editor colours (sampled from its screenshot, issue #20). The palette lives in the console
# profile, so PoormansConsole draws this device's block in the same colours.
PROFILE = os.path.join(os.path.dirname(os.path.dirname(ROOT)), "PoormansConsole", "profiles", "sslbc2.json")
COLORS = json.load(open(PROFILE, encoding="utf-8"))["colors"]
BG = rgba(COLORS["bg"])
SECTION = rgba(COLORS["section"])
SECTION_BORDER = rgba(COLORS["border"])
TEXT = rgba(COLORS["text"])
TEXT_DIM = rgba(COLORS["dim"])
TICK = rgba(COLORS["tick"], 0.85)

PLUGIN_NAME = "SSL Native Bus Compressor 2"
PARAMS = load_params(os.path.join(HERE, "sslbc2_params.json"))

# Parameter indices (other/sslbc2_params.json)
P_THRESH, P_MAKEUP, P_ATTACK, P_RELEASE, P_RATIO, P_HPF, P_MIX, P_BYPASS = 2, 3, 4, 5, 6, 7, 8, 10
EXPECT = {P_THRESH: "Threshold", P_MAKEUP: "Makeup Gain", P_ATTACK: "Attack", P_RELEASE: "Release",
          P_RATIO: "Ratio", P_HPF: "Sidechain HPF", P_MIX: "Dry/Wet Mix", P_BYPASS: "Comp Bypass"}
for i, title in EXPECT.items():
    if PARAMS[i]["title"] != title:
        sys.exit("sslbc2_params.json: parameter %d is %r, expected %r (plug-in update? fix the indices)"
                 % (i, PARAMS[i]["title"], title))

DEVICE_W, DEVICE_H = 340, 169

s = Strip(PARAMS, text_dim=TEXT_DIM, tick=TICK, meter_script="cs_needlemeter.js")
comment = s.comment

# =============================================================== DSP (patching view)
host, mapper = s.host(PLUGIN_NAME, "sslbc2host", "sslbc2state", "Bus Comp State", "sslbc2_map.js", host_w=330)

# =============================================================== Presentation / UI
s.panel([0, 0, DEVICE_W, DEVICE_H], BG)
s.panel([3, 3, 190, DEVICE_H - 6], SECTION, SECTION_BORDER, rounded=4)

CX = [10, 56, 102, 148]
R1_LBL, R1_KNOB, R2_LBL, R2_KNOB = 14, 27, 92, 105
K = 38
CAP = "navy"

s.plugin_dial("THRESHOLD", CX[0], R1_LBL, R1_KNOB, K, "Thresh", P_THRESH, "Threshold", "Thresh", "db", CAP,
              lblcol=TEXT, bold=True)
s.plugin_dial("MAKEUP", CX[1], R1_LBL, R1_KNOB, K, "Makeup", P_MAKEUP, "Makeup", "Makeup", "db", CAP,
              lblcol=TEXT, bold=True)
s.plugin_enum("ATTACK", CX[2], R1_LBL, R1_KNOB, K, "Attack", P_ATTACK, "Attack", "Attack", CAP,
              labels=[d + " ms" for _, d in PARAMS[P_ATTACK]["display"]], lblcol=TEXT, bold=True)
s.plugin_enum("RELEASE", CX[3], R1_LBL, R1_KNOB, K, "Release", P_RELEASE, "Release", "Release", CAP,
              labels=[d if d == "AUTO" else d + " s" for _, d in PARAMS[P_RELEASE]["display"]],
              lblcol=TEXT, bold=True)
s.plugin_enum("RATIO", CX[0], R2_LBL, R2_KNOB, K, "Ratio", P_RATIO, "Ratio", "Ratio", CAP,
              lblcol=TEXT, bold=True)
# the dial's lowest value is the plug-in's OFF, just below its first frequency
s.plugin_dial("S/C HPF", CX[1], R2_LBL, R2_KNOB, K, "ScHpf", P_HPF, "Bus SC HPF", "SC HPF", "hz", CAP,
              rng=(20.0, 185.0), out="low", lblcol=TEXT, bold=True)
s.plugin_dial("MIX", CX[2], R2_LBL, R2_KNOB, K, "Mix", P_MIX, "Mix", "Mix", "custom", CAP,
              units="%0.0f %%", lblcol=TEXT, bold=True)

# IN is the plug-in's Comp Bypass inverted
s.spec_for("CompIn", P_BYPASS, invert=1)
s.button("CompIn", "Bus Comp In", [146, 113, 42, 22], "IN", "IN", init=1, led="amber")

grm = s.gr_meter(host, mapper, [199, 6, 138, 84])
ed = s.editor_button([201, 100, 50, 16])
comment("BUS COMP 2", [197, 121, 112, 11], size=8.0, color=TEXT, just=0, varname="status")
comment("wrapper", [197, 132, 112, 10], size=6.5, color=TEXT_DIM, bold=False, just=0)
s.output_meters(host, [316, 327], 96, 56)
comment("L R", [307, 153, 34, 10], size=6.5, color=TEXT_DIM)

s.finish(host, mapper, ed, grm, "COMPRESSION")

# =============================================================== write
s.write(ROOT, "SSLBC2", os.path.join(HERE, "sslbc2_map_template.js"), "sslbc2_map.js",
        DEVICE_W, DEVICE_H,
        "Panel for Solid State Logic's SSL Native Bus Compressor 2 VST3 (hosted by vst3host~), "
        "with an analog gain-reduction meter")

print("boxes:", len(s.boxes), "lines:", len(s.lines), "mapped params:", len(s.spec))
