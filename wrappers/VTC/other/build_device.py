#!/usr/bin/env python3
"""
Builds VTC.amxd (Max for Live audio effect) + patchers/VTC.maxpat

One panel for Slate Digital's Virtual Tube Collection: VM New York, VM London and VM Hollywood,
hosted one at a time by the vst3host~ external. The three have identical parameters, so one
map serves all of them, and the Tube Model selector swaps the plug-in behind it:

  plugin~ -> vst3host~ (starts empty) -> plugout~
                 |  info outlet (param / loaded ...) -> vtc_map.js -> panel (set, no feedback)
  panel live.dial/live.text/live.tab -> [prepend <varname>] -> vtc_map.js
                 -> "plug <path>" / "param <index> <0..1>" -> vst3host~
  pattr (Blob) bound to vst3host~ -> full plug-in state stored in the Live Set

The model names, colours and knob caps live in the console profile (variants), so the panel
and its PoormansConsole column always agree.

Usage: python3 other/build_device.py
  writes dist/PoormansConsole/VTC.amxd (frozen), code/vtc_map.js,
  patchers/VTC.maxpat and patchers/VTC_test.maxpat
"""
import json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
REPO = os.path.dirname(os.path.dirname(ROOT))
sys.path.insert(0, os.path.join(REPO, "shared"))
from strip import CAP, Strip, profile_roles, load_params, rgba  # noqa: E402

PROFILE = os.path.join(REPO, "PoormansConsole", "profiles", "vtc.json")
VARIANTS = json.load(open(PROFILE, encoding="utf-8"))["variants"]["items"]
PLUGIN_PATH = "/Library/Audio/Plug-Ins/VST3/Slate Digital/VM %s.vst3"
PARAMS = load_params(os.path.join(HERE, "vtc_params.json"))

# Parameter indices, the same in all three plug-ins (tools/build_dump.sh checks that)
P_BYPASS, P_MODE, P_COLOR, P_SAT, P_HPF, P_OUTPUT, P_MIX, P_IN_GAIN, P_OUT_GAIN = range(9)
EXPECT = {P_BYPASS: "Bypass", P_MODE: "Mode", P_COLOR: "Color", P_SAT: "Saturation",
          P_HPF: "High Pass Filter", P_OUTPUT: "Output", P_MIX: "Mix",
          P_IN_GAIN: "Main Input Gain", P_OUT_GAIN: "Main Output Gain"}
for i, title in EXPECT.items():
    if PARAMS[i]["title"] != title:
        sys.exit("vtc_params.json: parameter %d is %r, expected %r (plug-in update? fix the indices)"
                 % (i, PARAMS[i]["title"], title))

DEVICE_W, DEVICE_H = 245, 169
FIRST = VARIANTS[0]["colors"]            # the panel is saved in the first model's colours
BG, SECTION, SECTION_BORDER = rgba(FIRST["bg"]), rgba(FIRST["section"]), rgba(FIRST["border"])
TEXT, TEXT_DIM, TICK = rgba(FIRST["text"]), rgba(FIRST["dim"]), rgba(FIRST["tick"], 0.85)
FIRST_CAPS = VARIANTS[0]["caps"]

s = Strip(PARAMS, text_dim=TEXT_DIM, tick=TICK, roles=profile_roles("vtc"))
comment = s.comment

# =============================================================== DSP (patching view)
# No plug-in argument: vtc_map.js loads the saved model once Live has restored the parameters.
host, mapper = s.host(None, "vtchost", "vtcstate", "VTC State", "vtc_map.js")

# =============================================================== Presentation / UI
bg_panel = s.panel([0, 0, DEVICE_W, DEVICE_H], BG)
SECTIONS = [("TUBE", 3, 205), ("LEVEL", 211, 31)]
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
    "patching_rect": [20, 400, 239, 17], "presentation": 1, "presentation_rect": [3, 4, 239, 17],
    "fontname": "Arial Bold", "fontsize": 8.0,
    "bgcolor": GREY_DARK, "bgoncolor": LED_ON, "activebgcolor": GREY_DARK, "activebgoncolor": LED_ON,
    "bordercolor": rgba("#5a5f66"), "focusbordercolor": rgba("#8a9099"),
    "textcolor": rgba("#a9a8a2"), "textoncolor": rgba("#111111"),
    "saved_attribute_attributes": {"valueof": {
        "parameter_longname": "Tube Model", "parameter_shortname": "Model",
        "parameter_type": 2, "parameter_mmax": len(VARIANTS) - 1,
        "parameter_enum": [v["label"] for v in VARIANTS],
        "parameter_initial": [0], "parameter_initial_enable": 1}},
})
s.controls.append((tab, "Model"))

R1_LBL, R1_KNOB, R2_LBL, R2_KNOB = 37, 48, 92, 103
K = 40
KX = [11, 59, 107, 155]


def dial(label, column, lbl_y, knob_y, key, index, longname, short, unit, **kw):
    s.plugin_dial(label, KX[column], lbl_y, knob_y, K, key, index, longname, short, unit,
                  FIRST_CAPS[longname], **kw)


dial("SATURATION", 0, R1_LBL, R1_KNOB, "Sat", P_SAT, "Saturation", "Saturation", "float",
     lblcol=TEXT, bold=True)
dial("HP FREQ", 1, R1_LBL, R1_KNOB, "HPF", P_HPF, "HP Freq", "HP Freq", "hz")
dial("OUTPUT", 2, R1_LBL, R1_KNOB, "Output", P_OUTPUT, "Output", "Output", "db", lblcol=TEXT, bold=True)
dial("MIX", 3, R1_LBL, R1_KNOB, "Mix", P_MIX, "Mix", "Mix", "custom", units="%0.0f %%")
dial("IN dB", 0, R2_LBL, R2_KNOB, "InGain", P_IN_GAIN, "Input Gain", "In Gain", "db")
dial("OUT dB", 1, R2_LBL, R2_KNOB, "OutGain", P_OUT_GAIN, "Output Gain", "Out Gain", "db")

s.plugin_button("Preamp", P_MODE, "Preamp Mode", [107, 94, 92, 15], "CONSOLE", "PREAMP", "amber")
s.plugin_button("Push", P_COLOR, "Push", [107, 112, 92, 15], "NORMAL", "PUSH", "red")
ed = s.editor_button([107, 130, 92, 15])
comment(VARIANTS[0]["label"], [103, 149, 100, 12], size=8.0, color=TEXT, varname="status")

s.output_meters(host, [219, 229], 40, 106)
comment("L R", [211, 150, 31, 10], size=6.5, color=TEXT_DIM)

s.finish(host, mapper, ed, None, None)


# =============================================================== theme: what a model switch recolours
def boxes(maxclass):
    return [b["box"] for b in s.boxes if b["box"].get("maxclass") == maxclass]


def name_box(box, name):
    box.setdefault("varname", name)
    return box["varname"]


text_names, dim_names = [], []
for i, b in enumerate(boxes("comment")):
    (text_names if b["textcolor"] == TEXT else dim_names).append(name_box(b, "vtcText%d" % i))
dial_longnames = {b["varname"]: b["saved_attribute_attributes"]["valueof"]["parameter_longname"]
                  for b in boxes("live.dial")}
theme = {"bg": name_box(s.box(bg_panel), "vtcBg"),
         "sections": [name_box(s.box(b), "vtcSection%d" % i) for i, b in enumerate(section_panels)],
         "text": text_names, "dim": dim_names, "dials": sorted(dial_longnames)}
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
s.write(ROOT, "VTC", os.path.join(HERE, "vtc_map_template.js"), "vtc_map.js",
        DEVICE_W, DEVICE_H,
        "ClassicStrip-style panel for Slate Digital's Virtual Tube Collection (VM New York, "
        "London and Hollywood, hosted by vst3host~), with a model selector",
        extra_js=EXTRA_JS)

print("boxes:", len(s.boxes), "lines:", len(s.lines), "mapped params:", len(s.spec))
