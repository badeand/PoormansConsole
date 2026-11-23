#!/usr/bin/env python3
"""
Builds FGDyn.amxd (Max for Live audio effect) + patchers/FGDyn.maxpat

A ClassicStrip-style panel on top of Slate Digital's VM FG-Dynamics VST3 (a 4K-style
compressor and gate/expander), hosted by the vst3host~ external:

  plugin~ -> vst3host~ ".../VM FG-Dynamics.vst3" -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_grmeter.js LED meter
                 |  info outlet (param / loaded ...) -> fgdyn_map.js -> panel (set, no feedback)
  panel live.dial/live.text -> [prepend <varname>] -> fgdyn_map.js -> "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

The generic strip builder (tapers, control factories, host wiring, .amxd writing) is
../../shared/strip.py. Each parameter's taper comes from other/fgdyn_params.json
(tools/build_dump.sh).

Usage: python3 other/build_device.py
  writes dist/PoormansConsole/FGDyn.amxd (frozen), code/fgdyn_map.js,
  patchers/FGDyn.maxpat and patchers/FGDyn_test.maxpat
"""
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(ROOT)), "shared"))
import json  # noqa: E402
from strip import Strip, profile_roles, load_params, raw_table, simplify, norm_to_phys, rgba  # noqa: E402

# FG-Dynamics faceplate: near-black (#262624, sampled from the background tile in issue #16)
# with white ink. The palette lives in the console profile, so PoormansConsole draws this
# device's block in the same colours.
PROFILE = os.path.join(os.path.dirname(os.path.dirname(ROOT)), "PoormansConsole", "profiles", "fgdyn.json")
COLORS = json.load(open(PROFILE, encoding="utf-8"))["colors"]
BG = rgba(COLORS["bg"])
SECTION = rgba(COLORS["section"])
SECTION_BORDER = rgba(COLORS["border"])
TEXT = rgba(COLORS["text"])
TEXT_DIM = rgba(COLORS["dim"])
TICK = rgba(COLORS["tick"], 0.85)

# The bundle sits in a vendor subfolder, so vst3host~ gets the full path.
PLUGIN_NAME = "/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-Dynamics.vst3"
PARAMS = load_params(os.path.join(HERE, "fgdyn_params.json"))

# VM FG-Dynamics parameter indices (other/fgdyn_params.json)
P_BYPASS, P_KNEE, P_RATIO, P_C_THRESH, P_LIN_REL, P_C_FAST, P_C_REL = 0, 1, 2, 3, 4, 5, 6
P_RANGE, P_G_THRESH, P_EXP, P_G_FAST, P_G_REL, P_MIX, P_LINK, P_OUT = 7, 8, 9, 10, 11, 12, 13, 14
EXPECT = {P_BYPASS: "Bypass", P_KNEE: "Comp Knee", P_RATIO: "Comp Ratio", P_C_THRESH: "Comp Threshold",
          P_LIN_REL: "Comp Linear Release", P_C_FAST: "Comp Fast Attack", P_C_REL: "Comp Release",
          P_RANGE: "Gate Range", P_G_THRESH: "Gate Threshold", P_EXP: "Expander",
          P_G_FAST: "Gate Fast Attack", P_G_REL: "Gate Release", P_MIX: "Mix", P_LINK: "Stereo Link",
          P_OUT: "Output Gain"}
for i, title in EXPECT.items():
    if PARAMS[i]["title"] != title:
        sys.exit("fgdyn_params.json: parameter %d is %r, expected %r (plug-in update? fix the indices)"
                 % (i, PARAMS[i]["title"], title))

DEVICE_W, DEVICE_H = 407, 169

s = Strip(PARAMS, text_dim=TEXT_DIM, tick=TICK, meter_ink=TEXT, roles=profile_roles("fgdyn"))
comment = s.comment

# =============================================================== DSP (patching view)
host, mapper = s.host(PLUGIN_NAME, "fgdynhost", "fgdynstate", "FG-Dynamics State", "fgdyn_map.js",
                      host_w=480)

# =============================================================== Presentation / UI
s.panel([0, 0, DEVICE_W, DEVICE_H], BG)
CX, GX, OX = 3, 117, 231            # section x: COMP, GATE, OUTPUT
SECTIONS = [("COMP", CX, 111), ("GATE", GX, 111), ("OUTPUT", OX, 173)]
for name, sx, sw in SECTIONS:
    s.panel([sx, 2, sw, DEVICE_H - 4], SECTION, SECTION_BORDER, rounded=6)
    comment(name, [sx, 3, sw, 12], size=8.5, color=TEXT)

R1_LBL, R1_KNOB, R2_LBL, R2_KNOB = 15, 26, 72, 83
K = 40
BTN_Y = [86, 106, 126]


def threshold_enum(label, x, key, index, longname, short, cap, start, step, count):
    """A dial whose range runs high -> low (live.dial can't have min > max): an enum of `step`
    dB steps from `start`; fgdyn_map.js converts index <-> dB. The display strings lose a digit
    below -10 dB, so the taper is simplified to 0.15 dB (well inside one 0.5 dB step)."""
    t = simplify(raw_table(PARAMS, index), 0.005)
    s.spec_for(key, index, t, enumStart=start, enumStep=step, enumMax=count - 1)
    comment(label, [x - 8, R1_LBL, K + 16, 11], size=7.5, color=TEXT, bold=True)
    bid = s.dial(key, longname, short, [x, R1_KNOB, K, K], 0, count - 1, 0, cap=cap)
    s.make_enum(bid, ["%+.1f dB" % (start + step * i) for i in range(count)],
                int(round((norm_to_phys(t, s.default_norm(index)) - start) / step)))


# ---- COMP (threshold +4 dB at the left -> -26 dB at the right, as on the plug-in)
threshold_enum("THRESH", CX + 9, "CompThresh", P_C_THRESH, "Comp Threshold", "C Thresh", "white",
               4.0, -0.5, 61)
s.plugin_dial("RATIO", CX + 59, R1_LBL, R1_KNOB, K, "CompRatio", P_RATIO, "Comp Ratio", "Ratio",
              "custom", "white", inf=100., units="%0.1f:1", lblcol=TEXT, bold=True)
s.plugin_dial("RELEASE", CX + 9, R2_LBL, R2_KNOB, K, "CompRel", P_C_REL, "Comp Release", "C Rel",
              "custom", "white", units="%0.2f s")
s.plugin_button("CompKnee", P_KNEE, "Comp Knee", [CX + 56, BTN_Y[0], 48, 15], "HARD", "HARD", "red")
s.plugin_button("CompLin", P_LIN_REL, "Comp Linear Release", [CX + 56, BTN_Y[1], 48, 15], "LIN", "LIN", "red")
s.plugin_button("CompFast", P_C_FAST, "Comp Fast Attack", [CX + 56, BTN_Y[2], 48, 15], "F.ATK", "F.ATK", "red")

# ---- GATE
s.plugin_dial("THRESH", GX + 9, R1_LBL, R1_KNOB, K, "GateThresh", P_G_THRESH, "Gate Threshold", "G Thresh",
              "db", "green", lblcol=TEXT, bold=True)
s.plugin_dial("RANGE", GX + 59, R1_LBL, R1_KNOB, K, "GateRange", P_RANGE, "Gate Range", "Range",
              "db", "green", lblcol=TEXT, bold=True)
s.plugin_dial("RELEASE", GX + 9, R2_LBL, R2_KNOB, K, "GateRel", P_G_REL, "Gate Release", "G Rel",
              "custom", "green", units="%0.2f s")
s.plugin_button("GateExp", P_EXP, "Expander", [GX + 56, BTN_Y[0], 48, 15], "GATE", "EXP", "red")
s.plugin_button("GateFast", P_G_FAST, "Gate Fast Attack", [GX + 56, BTN_Y[1], 48, 15], "F.ATK", "F.ATK", "red")

# ---- OUTPUT
s.plugin_dial("MIX", OX + 9, R1_LBL, R1_KNOB, K, "Mix", P_MIX, "Mix", "Mix", "custom", "brown",
              units="%0.0f %%", lblcol=TEXT, bold=True)
s.plugin_dial("OUT", OX + 9, R2_LBL, R2_KNOB, K, "OutGain", P_OUT, "Output Gain", "Out Gain", "db", "brown",
              lblcol=TEXT, bold=True)
s.plugin_button("Link", P_LINK, "Stereo Link", [OX + 57, R1_KNOB + 4, 44, 15], "LINK", "LINK", "red")
comment("STEREO", [OX + 53, R1_KNOB + 20, 52, 10], size=6.5, color=TEXT_DIM, bold=False)
ed = s.editor_button([OX + 57, BTN_Y[2], 44, 15])
comment("FG-DYN", [OX + 53, 148, 52, 10], size=7.0, color=TEXT, varname="status")
comment("wrapper", [OX + 53, 157, 52, 10], size=6.5, color=TEXT_DIM, bold=False)
grm = s.gr_meter(host, mapper, [OX + 106, 16, 34, 148])     # bottom LED: IN (not bypassed)
s.output_meters(host, [OX + 148, OX + 158], 18, 144)
comment("L R", [OX + 142, 150, 30, 10], size=6.5, color=TEXT_DIM)

s.finish(host, mapper, ed, grm, "IN")

# =============================================================== write
s.write(ROOT, "FGDyn", os.path.join(HERE, "fgdyn_map_template.js"), "fgdyn_map.js",
        DEVICE_W, DEVICE_H,
        "ClassicStrip-style panel for Slate Digital's VM FG-Dynamics VST3 (hosted by vst3host~), "
        "with gain-reduction meter")

print("boxes:", len(s.boxes), "lines:", len(s.lines), "mapped params:", len(s.spec))
