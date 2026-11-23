{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 0,
   "revision": 0,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   80,
   80,
   1500,
   900
  ],
  "openrect": [
   0.0,
   0.0,
   245.0,
   169.0
  ],
  "bglocked": 0,
  "openinpresentation": 1,
  "default_fontsize": 10.0,
  "default_fontface": 0,
  "default_fontname": "Arial Bold",
  "gridonopen": 1,
  "gridsize": [
   8.0,
   8.0
  ],
  "gridsnaponopen": 1,
  "toolbarvisible": 1,
  "lefttoolbarpinned": 0,
  "toptoolbarpinned": 0,
  "righttoolbarpinned": 0,
  "bottomtoolbarpinned": 0,
  "toolbars_unpinned_last_save": 0,
  "tallnewobj": 0,
  "boxanimatetime": 200,
  "enablehscroll": 1,
  "enablevscroll": 1,
  "devicewidth": 245.0,
  "description": "ClassicStrip-style panel for Slate Digital's Virtual Tube Collection (VM New York, London and Hollywood, hosted by vst3host~), with a model selector",
  "digest": "",
  "tags": "",
  "style": "",
  "subpatcher_template": "",
  "assistshowspatchername": 0,
  "boxes": [
   {
    "box": {
     "maxclass": "newobj",
     "text": "plugin~",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      40,
      20,
      60,
      22
     ],
     "id": "obj-1"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "vst3host~ @grinterval 30",
     "numinlets": 4,
     "numoutlets": 4,
     "outlettype": [
      "signal",
      "signal",
      "float",
      ""
     ],
     "patching_rect": [
      40,
      80,
      260,
      22
     ],
     "varname": "vtchost",
     "id": "obj-2"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "plugout~",
     "numinlets": 2,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      40,
      200,
      60,
      22
     ],
     "id": "obj-3"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pattr vtcstate @bindto vtchost",
     "varname": "vtcstate",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      320,
      80,
      190,
      22
     ],
     "parameter_enable": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "VTC State",
       "parameter_shortname": "VTC State",
       "parameter_type": 3,
       "parameter_invisible": 1
      }
     },
     "id": "obj-4"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "js vtc_map.js",
     "numinlets": 4,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      40,
      140,
      120,
      22
     ],
     "id": "obj-5"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "live.thisdevice",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "bang",
      "int",
      "int"
     ],
     "patching_rect": [
      320,
      120,
      100,
      22
     ],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "init",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      320,
      150,
      50,
      22
     ],
     "id": "obj-7"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r pmc_cmd",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      380,
      150,
      70,
      22
     ],
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      0,
      600,
      245,
      169
     ],
     "presentation": 1,
     "presentation_rect": [
      0,
      0,
      245,
      169
     ],
     "bgcolor": [
      0.08235294117647059,
      0.12549019607843137,
      0.19215686274509805,
      1.0
     ],
     "rounded": 0,
     "mode": 0,
     "ignoreclick": 1,
     "id": "obj-9",
     "varname": "vtcBg"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      3,
      624,
      205,
      142
     ],
     "presentation": 1,
     "presentation_rect": [
      3,
      24,
      205,
      142
     ],
     "bgcolor": [
      0.10980392156862745,
      0.16470588235294117,
      0.25098039215686274,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.18823529411764706,
      0.25882352941176473,
      0.37254901960784315,
      1.0
     ],
     "id": "obj-10",
     "varname": "vtcSection0"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "TUBE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      3,
      625,
      205,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      3,
      25,
      205,
      12
     ],
     "fontsize": 8.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9137254901960784,
      0.8470588235294118,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-11",
     "varname": "vtcText0"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      211,
      624,
      31,
      142
     ],
     "presentation": 1,
     "presentation_rect": [
      211,
      24,
      31,
      142
     ],
     "bgcolor": [
      0.10980392156862745,
      0.16470588235294117,
      0.25098039215686274,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.18823529411764706,
      0.25882352941176473,
      0.37254901960784315,
      1.0
     ],
     "id": "obj-12",
     "varname": "vtcSection1"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "LEVEL",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      211,
      625,
      31,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      211,
      25,
      31,
      12
     ],
     "fontsize": 8.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9137254901960784,
      0.8470588235294118,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-13",
     "varname": "vtcText1"
    }
   },
   {
    "box": {
     "maxclass": "live.tab",
     "varname": "Model",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "float"
     ],
     "parameter_enable": 1,
     "num_lines_patching": 1,
     "num_lines_presentation": 1,
     "patching_rect": [
      20,
      400,
      239,
      17
     ],
     "presentation": 1,
     "presentation_rect": [
      3,
      4,
      239,
      17
     ],
     "fontname": "Arial Bold",
     "fontsize": 8.0,
     "bgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "bgoncolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "activebgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "activebgoncolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "bordercolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "focusbordercolor": [
      0.5411764705882353,
      0.5647058823529412,
      0.6,
      1.0
     ],
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textoncolor": [
      0.06666666666666667,
      0.06666666666666667,
      0.06666666666666667,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Tube Model",
       "parameter_shortname": "Model",
       "parameter_type": 2,
       "parameter_mmax": 2,
       "parameter_enum": [
        "New York",
        "London",
        "Hollywood"
       ],
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SATURATION",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      3,
      637,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      3,
      37,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9137254901960784,
      0.8470588235294118,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-15",
     "varname": "vtcText2"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "Sat",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      11,
      448,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      11,
      48,
      40,
      40
     ],
     "appearance": 3,
     "fontsize": 40.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.7686274509803922,
      0.16470588235294117,
      0.16470588235294117,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      0.9686274509803922,
      0.9686274509803922,
      0.9490196078431372,
      1.0
     ],
     "activeneedlecolor": [
      0.07058823529411765,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "tricolor": [
      0.9411764705882353,
      0.9137254901960784,
      0.8470588235294118,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Saturation",
       "parameter_shortname": "Saturation",
       "parameter_type": 0,
       "parameter_mmin": 1.0,
       "parameter_mmax": 10.0,
       "parameter_initial": [
        1.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 1,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "HP FREQ",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      51,
      637,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      51,
      37,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.7254901960784313,
      0.7529411764705882,
      0.8,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-17",
     "varname": "vtcText3"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "HPF",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      59,
      448,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      59,
      48,
      40,
      40
     ],
     "appearance": 3,
     "fontsize": 40.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.1803921568627451,
      0.5411764705882353,
      0.27058823529411763,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      0.9686274509803922,
      0.9686274509803922,
      0.9490196078431372,
      1.0
     ],
     "activeneedlecolor": [
      0.07058823529411765,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "tricolor": [
      0.9411764705882353,
      0.9137254901960784,
      0.8470588235294118,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "HP Freq",
       "parameter_shortname": "HP Freq",
       "parameter_type": 0,
       "parameter_mmin": 10.0,
       "parameter_mmax": 250.0,
       "parameter_initial": [
        10.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 3,
       "parameter_exponent": 1.41
      }
     },
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OUTPUT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      99,
      637,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      99,
      37,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9137254901960784,
      0.8470588235294118,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-19",
     "varname": "vtcText4"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "Output",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      107,
      448,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      107,
      48,
      40,
      40
     ],
     "appearance": 3,
     "fontsize": 40.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.17254901960784313,
      0.37254901960784315,
      0.6901960784313725,
      1.0
     ],
     "dialcolor": [
      0.12156862745098039,
      0.30980392156862746,
      0.6196078431372549,
      1.0
     ],
     "needlecolor": [
      0.9686274509803922,
      0.9686274509803922,
      0.9490196078431372,
      1.0
     ],
     "activeneedlecolor": [
      0.07058823529411765,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "tricolor": [
      0.9411764705882353,
      0.9137254901960784,
      0.8470588235294118,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Output",
       "parameter_shortname": "Output",
       "parameter_type": 0,
       "parameter_mmin": -10.0,
       "parameter_mmax": 10.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MIX",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      147,
      637,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      147,
      37,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.7254901960784313,
      0.7529411764705882,
      0.8,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-21",
     "varname": "vtcText5"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "Mix",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      155,
      448,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      155,
      48,
      40,
      40
     ],
     "appearance": 3,
     "fontsize": 40.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.7843137254901961,
      0.4627450980392157,
      0.16470588235294117,
      1.0
     ],
     "dialcolor": [
      0.13333333333333333,
      0.47843137254901963,
      0.21568627450980393,
      1.0
     ],
     "needlecolor": [
      0.9686274509803922,
      0.9686274509803922,
      0.9490196078431372,
      1.0
     ],
     "activeneedlecolor": [
      0.07058823529411765,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "tricolor": [
      0.9411764705882353,
      0.9137254901960784,
      0.8470588235294118,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Mix",
       "parameter_shortname": "Mix",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        100.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 9,
       "parameter_exponent": 1.0,
       "parameter_units": "%0.0f %%"
      }
     },
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "IN dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      3,
      692,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      3,
      92,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.7254901960784313,
      0.7529411764705882,
      0.8,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-23",
     "varname": "vtcText6"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "InGain",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      11,
      503,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      11,
      103,
      40,
      40
     ],
     "appearance": 3,
     "fontsize": 40.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.6039215686274509,
      0.611764705882353,
      0.6196078431372549,
      1.0
     ],
     "dialcolor": [
      0.7019607843137254,
      0.37254901960784315,
      0.0784313725490196,
      1.0
     ],
     "needlecolor": [
      0.9686274509803922,
      0.9686274509803922,
      0.9490196078431372,
      1.0
     ],
     "activeneedlecolor": [
      0.07058823529411765,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "tricolor": [
      0.9411764705882353,
      0.9137254901960784,
      0.8470588235294118,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Input Gain",
       "parameter_shortname": "In Gain",
       "parameter_type": 0,
       "parameter_mmin": -24.0,
       "parameter_mmax": 24.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OUT dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      51,
      692,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      51,
      92,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.7254901960784313,
      0.7529411764705882,
      0.8,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-25",
     "varname": "vtcText7"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "OutGain",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      59,
      503,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      59,
      103,
      40,
      40
     ],
     "appearance": 3,
     "fontsize": 40.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.6039215686274509,
      0.611764705882353,
      0.6196078431372549,
      1.0
     ],
     "dialcolor": [
      0.12156862745098039,
      0.30980392156862746,
      0.6196078431372549,
      1.0
     ],
     "needlecolor": [
      0.9686274509803922,
      0.9686274509803922,
      0.9490196078431372,
      1.0
     ],
     "activeneedlecolor": [
      0.07058823529411765,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "tricolor": [
      0.9411764705882353,
      0.9137254901960784,
      0.8470588235294118,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Output Gain",
       "parameter_shortname": "Out Gain",
       "parameter_type": 0,
       "parameter_mmin": -24.0,
       "parameter_mmax": 24.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "Preamp",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      107,
      494,
      92,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      107,
      94,
      92,
      15
     ],
     "text": "CONSOLE",
     "texton": "PREAMP",
     "fontname": "Arial Bold",
     "fontsize": 8.0,
     "bgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "bgoncolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "activebgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "activebgoncolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "bordercolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "focusbordercolor": [
      0.5411764705882353,
      0.5647058823529412,
      0.6,
      1.0
     ],
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textoncolor": [
      0.06666666666666667,
      0.06666666666666667,
      0.06666666666666667,
      1.0
     ],
     "activetextcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "activetextoncolor": [
      0.06666666666666667,
      0.06666666666666667,
      0.06666666666666667,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Preamp Mode",
       "parameter_shortname": "Preamp Mode",
       "parameter_type": 2,
       "parameter_mmax": 1,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "Push",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      107,
      512,
      92,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      107,
      112,
      92,
      15
     ],
     "text": "NORMAL",
     "texton": "PUSH",
     "fontname": "Arial Bold",
     "fontsize": 8.0,
     "bgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "bgoncolor": [
      0.8784313725490196,
      0.21176470588235294,
      0.17254901960784313,
      1.0
     ],
     "activebgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "activebgoncolor": [
      0.8784313725490196,
      0.21176470588235294,
      0.17254901960784313,
      1.0
     ],
     "bordercolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "focusbordercolor": [
      0.5411764705882353,
      0.5647058823529412,
      0.6,
      1.0
     ],
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textoncolor": [
      0.06666666666666667,
      0.06666666666666667,
      0.06666666666666667,
      1.0
     ],
     "activetextcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "activetextoncolor": [
      0.06666666666666667,
      0.06666666666666667,
      0.06666666666666667,
      1.0
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Push",
       "parameter_shortname": "Push",
       "parameter_type": 2,
       "parameter_mmax": 1,
       "parameter_enum": [
        "off",
        "on"
       ],
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "Editor",
     "mode": 0,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 0,
     "patching_rect": [
      107,
      530,
      92,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      107,
      130,
      92,
      15
     ],
     "text": "EDIT",
     "texton": "EDIT",
     "fontname": "Arial Bold",
     "fontsize": 8.0,
     "bgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "bgoncolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "activebgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "activebgoncolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "bordercolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "focusbordercolor": [
      0.5411764705882353,
      0.5647058823529412,
      0.6,
      1.0
     ],
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textoncolor": [
      0.06666666666666667,
      0.06666666666666667,
      0.06666666666666667,
      1.0
     ],
     "activetextcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "activetextoncolor": [
      0.06666666666666667,
      0.06666666666666667,
      0.06666666666666667,
      1.0
     ],
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "New York",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      103,
      749,
      100,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      103,
      149,
      100,
      12
     ],
     "fontsize": 8.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9137254901960784,
      0.8470588235294118,
      1.0
     ],
     "textjustification": 1,
     "varname": "status",
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "live.meter~",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      400,
      520,
      8,
      100
     ],
     "presentation": 1,
     "presentation_rect": [
      219,
      40,
      8,
      106
     ],
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "live.meter~",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "float"
     ],
     "patching_rect": [
      420,
      520,
      8,
      100
     ],
     "presentation": 1,
     "presentation_rect": [
      229,
      40,
      8,
      106
     ],
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "L R",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      211,
      750,
      31,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      211,
      150,
      31,
      10
     ],
     "fontsize": 6.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.7254901960784313,
      0.7529411764705882,
      0.8,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-33",
     "varname": "vtcText9"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      1100,
      640,
      40,
      22
     ],
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "open",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1100,
      670,
      50,
      22
     ],
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Model",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1100,
      720,
      150,
      22
     ],
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Sat",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1270,
      720,
      150,
      22
     ],
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend HPF",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1440,
      720,
      150,
      22
     ],
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Output",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1610,
      720,
      150,
      22
     ],
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Mix",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1100,
      750,
      150,
      22
     ],
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend InGain",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1270,
      750,
      150,
      22
     ],
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend OutGain",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1440,
      750,
      150,
      22
     ],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Preamp",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1610,
      750,
      150,
      22
     ],
     "id": "obj-43"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Push",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1100,
      780,
      150,
      22
     ],
     "id": "obj-44"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-1",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-1",
      1
     ],
     "destination": [
      "obj-2",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      1
     ],
     "destination": [
      "obj-3",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      3
     ],
     "destination": [
      "obj-5",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      2
     ],
     "destination": [
      "obj-5",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      0
     ],
     "destination": [
      "obj-5",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      0
     ],
     "destination": [
      "obj-5",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      0
     ],
     "destination": [
      "obj-31",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-2",
      1
     ],
     "destination": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-29",
      0
     ],
     "destination": [
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-34",
      0
     ],
     "destination": [
      "obj-35",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-35",
      0
     ],
     "destination": [
      "obj-2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-14",
      0
     ],
     "destination": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-36",
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      0
     ],
     "destination": [
      "obj-37",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-37",
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-18",
      0
     ],
     "destination": [
      "obj-38",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-38",
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      0
     ],
     "destination": [
      "obj-39",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-39",
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-22",
      0
     ],
     "destination": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-40",
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-24",
      0
     ],
     "destination": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-41",
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-26",
      0
     ],
     "destination": [
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-42",
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      0
     ],
     "destination": [
      "obj-43",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-28",
      0
     ],
     "destination": [
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-44",
      0
     ],
     "destination": [
      "obj-5",
      0
     ]
    }
   }
  ],
  "dependency_cache": [
   {
    "name": "cs_knob.js",
    "bootpath": ".",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "cs_grmeter.js",
    "bootpath": ".",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "vtc_map.js",
    "bootpath": ".",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "vst3host~.mxo",
    "type": "iLaX"
   }
  ],
  "autosave": 0
 }
}