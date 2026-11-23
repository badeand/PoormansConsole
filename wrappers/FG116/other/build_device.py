#!/usr/bin/env python3
"""
Builds FG116.amxd (Max for Live audio effect) + patchers/FG116.maxpat

One panel for Slate Digital's FG-116 Blue Series FET compressors: VM FG-116 Vintage and
VM FG-116 Modern, hosted one at a time by the vst3host~ external. The two have identical
parameters, so one map serves both, and the FET Model selector swaps the plug-in behind it:

  plugin~ -> vst3host~ (starts empty) -> plugout~
                 |  GR outlet (dB, PreSonus IGainReductionInfo) -> cs_grmeter.js LED meter
                 |  info outlet (param / loaded ...) -> fg116_map.js -> panel (set, no feedback)
  panel live.dial/live.text/live.tab -> [prepend <varname>] -> fg116_map.js
                 -> "plug <path>" / "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

The model names, colours and knob caps live in the console profile (variants), so the panel
and its PoormansConsole column always agree.

Usage: python3 other/build_device.py
  writes dist/PoormansConsole/FG116.amxd (frozen), code/fg116_map.js,
  patchers/FG116.maxpat and patchers/FG116_test.maxpat
"""
import json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
REPO = os.path.dirname(os.path.dirname(ROOT))
sys.path.insert(0, os.path.join(REPO, "shared"))
from strip import CAP, Strip, profile_roles, load_params, rgba  # noqa: E402

PROFILE = os.path.join(REPO, "PoormansConsole", "profiles", "fg116.json")
VARIANTS = json.load(open(PROFILE, encoding="utf-8"))["variants"]["items"]
PLUGIN_PATH = "/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-116 %s.vst3"
PARAMS = load_params(os.path.join(HERE, "fg116_params.json"))

# Parameter indices, the same in both plug-ins (tools/build_dump.sh checks that)
(P_BYPASS, P_INPUT, P_OUTPUT, P_RATIO, P_ATTACK, P_RELEASE, P_COMP, P_CIRCUIT, P_SCHP, P_MIX,
 P_SC_IN, P_IN_GAIN, P_OUT_GAIN) = range(13)
EXPECT = {P_BYPASS: "Bypass", P_INPUT: "Input", P_OUTPUT: "Output", P_RATIO: "Ratio",
          P_ATTACK: "Attack", P_RELEASE: "Release", P_COMP: "Compression", P_CIRCUIT: "Circuit",
          P_SCHP: "Sidechain HP", P_MIX: "Mix", P_SC_IN: "Sidechain Input",
          P_IN_GAIN: "Main Input Gain", P_OUT_GAIN: "Main Output Gain"}
for i, title in EXPECT.items():
    if PARAMS[i]["title"] != title:
        sys.exit("fg116_params.json: parameter %d is %r, expected %r (plug-in update? fix the indices)"
                 % (i, PARAMS[i]["title"], title))

DEVICE_W, DEVICE_H = 286, 169
FIRST = VARIANTS[0]["colors"]            # the panel is saved in the first model's colours
BG, SECTION, SECTION_BORDER = rgba(FIRST["bg"]), rgba(FIRST["section"]), rgba(FIRST["border"])
TEXT, TEXT_DIM, TICK = rgba(FIRST["text"]), rgba(FIRST["dim"]), rgba(FIRST["tick"], 0.85)
FIRST_CAPS = VARIANTS[0]["caps"]

s = Strip(PARAMS, text_dim=TEXT_DIM, tick=TICK, meter_ink=TEXT, roles=profile_roles("fg116"))
comment = s.comment

# =============================================================== DSP (patching view)
# No plug-in argument: fg116_map.js loads the saved model once Live has restored the parameters.
host, mapper = s.host(None, "fg116host", "fg116state", "FG-116 State", "fg116_map.js")

# =============================================================== Presentation / UI
bg_panel = s.panel([0, 0, DEVICE_W, DEVICE_H], BG)
SECTIONS = [("COMPRESSOR", 3, 152), ("LEVEL", 158, 56), ("GR", 217, 66)]
section_panels = []
for name, sx, sw in SECTIONS:
    section_panels.append(s.panel([sx, 24, sw, DEVICE_H - 27], SECTION, SECTION_BORDER, rounded=6))
    comment(name, [sx, 25, sw, 12], size=8.5, color=TEXT)

# ---- model selector: one Live parameter, so it can be set from the console and Mira
GREY_DARK, LED_ON = rgba("#1f2124"), rgba("#e8a81e")
tab = s.add({
    "maxclass": "live.tab", "varname": "Model", "numinlets": 1, "numoutlets": 3,
    "outlettype": ["", "", "float"], "parameter_enable": 1,
    "num_lines_patching": 1, "num_lines_presentation": 1,
    "patching_rect": [20, 400, 120, 17], "presentation": 1, "presentation_rect": [3, 4, 120, 17],
    "fontname": "Arial Bold", "fontsize": 8.0,
    "bgcolor": GREY_DARK, "bgoncolor": LED_ON, "activebgcolor": GREY_DARK, "activebgoncolor": LED_ON,
    "bordercolor": rgba("#5a5f66"), "focusbordercolor": rgba("#8a9099"),
    "textcolor": rgba("#a9a8a2"), "textoncolor": rgba("#111111"),
    "saved_attribute_attributes": {"valueof": {
        "parameter_longname": "FET Model", "parameter_shortname": "Model",
        "parameter_type": 2, "parameter_mmax": len(VARIANTS) - 1,
        "parameter_enum": [v["label"] for v in VARIANTS],
        "parameter_initial": [0], "parameter_initial_enable": 1}},
})
s.controls.append((tab, "Model"))
comment("FG-116 " + VARIANTS[0]["label"], [128, 7, 155, 12], size=8.0, color=TEXT, just=0,
        varname="status")

R1_LBL, R1_KNOB, R2_LBL, R2_KNOB = 37, 48, 92, 103
B1 = 148
K = 40
KX = [11, 59, 107, 166]               # three COMPRESSOR columns, then LEVEL


def dial(label, column, lbl_y, knob_y, key, index, longname, short, unit, **kw):
    s.plugin_dial(label, KX[column], lbl_y, knob_y, K, key, index, longname, short, unit,
                  FIRST_CAPS[longname], **kw)


# ---- COMPRESSOR
dial("INPUT", 0, R1_LBL, R1_KNOB, "Input", P_INPUT, "Input", "Input", "db", lblcol=TEXT, bold=True)
dial("OUTPUT", 1, R1_LBL, R1_KNOB, "Output", P_OUTPUT, "Output", "Output", "db", lblcol=TEXT, bold=True)
s.plugin_enum("RATIO", KX[2], R1_LBL, R1_KNOB, K, "Ratio", P_RATIO, "Ratio", "Ratio",
              FIRST_CAPS["Ratio"], labels=[d + ":1" for _, d in PARAMS[P_RATIO]["display"]],
              lblcol=TEXT, bold=True)
dial("ATTACK", 0, R2_LBL, R2_KNOB, "Attack", P_ATTACK, "Attack", "Attack", "float")
dial("RELEASE", 1, R2_LBL, R2_KNOB, "Release", P_RELEASE, "Release", "Release", "float")
dial("MIX", 2, R2_LBL, R2_KNOB, "Mix", P_MIX, "Mix", "Mix", "custom", units="%0.0f %%")
s.plugin_button("Comp", P_COMP, "Compression", [7, B1, 46, 15], "COMP", "COMP", "amber")
s.plugin_button("Circuit", P_CIRCUIT, "Circuit", [55, B1, 46, 15], "CIRC 1", "CIRC 2", "white")
s.plugin_button("SCHP", P_SCHP, "Sidechain HP", [103, B1, 48, 15], "SC HP", "SC HP", "amber")

# ---- LEVEL
dial("IN dB", 3, R1_LBL, R1_KNOB, "InGain", P_IN_GAIN, "Input Gain", "In Gain", "db")
dial("OUT dB", 3, R2_LBL, R2_KNOB, "OutGain", P_OUT_GAIN, "Output Gain", "Out Gain", "db")
ed = s.editor_button([162, B1, 48, 15])

# ---- GR + output meters
grm = s.gr_meter(host, mapper, [221, 38, 34, 126])     # bottom LED: IN (not bypassed)
s.box(grm)["varname"] = "grmeter"
s.output_meters(host, [263, 273], 40, 106)
comment("L R", [257, 150, 26, 10], size=6.5, color=TEXT_DIM)

s.finish(host, mapper, ed, grm, "IN")


# =============================================================== theme: what a model switch recolours
def boxes(maxclass):
    return [b["box"] for b in s.boxes if b["box"].get("maxclass") == maxclass]


def name_box(box, name):
    box.setdefault("varname", name)
    return box["varname"]


text_names, dim_names = [], []
for i, b in enumerate(boxes("comment")):
    (text_names if b["textcolor"] == TEXT else dim_names).append(name_box(b, "fg116Text%d" % i))
dial_longnames = {b["varname"]: b["saved_attribute_attributes"]["valueof"]["parameter_longname"]
                  for b in boxes("live.dial")}
theme = {"bg": name_box(s.box(bg_panel), "fg116Bg"),
         "sections": [name_box(s.box(b), "fg116Section%d" % i) for i, b in enumerate(section_panels)],
         "text": text_names, "dim": dim_names, "dials": sorted(dial_longnames),
         "meter": "grmeter"}
models = []
for v in VARIANTS:
    c = v["colors"]
    models.append({"label": v["label"], "path": PLUGIN_PATH % v["label"],
                   "bg": rgba(c["bg"]), "section": rgba(c["section"]), "border": rgba(c["border"]),
                   "text": rgba(c["text"]), "dim": rgba(c["dim"]), "tick": rgba(c["tick"], 0.85),
                   "caps": {k: CAP[v["caps"][ln]] for k, ln in dial_longnames.items()}})
EXTRA_JS = ("\nvar MODELS = " + json.dumps(models, separators=(",", ":")) + ";"
            "\nvar THEME = " + json.dumps(theme, separators=(",", ":")) + ";")

# =============================================================== write
s.write(ROOT, "FG116", os.path.join(HERE, "fg116_map_template.js"), "fg116_map.js",
        DEVICE_W, DEVICE_H,
        "ClassicStrip-style panel for Slate Digital's FG-116 Blue Series (VM FG-116 Vintage and "
        "Modern, hosted by vst3host~), with a model selector and gain-reduction meter",
        extra_js=EXTRA_JS)

print("boxes:", len(s.boxes), "lines:", len(s.lines), "mapped params:", len(s.spec))
