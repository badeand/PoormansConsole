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
   340.0,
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
  "devicewidth": 340.0,
  "description": "Panel for Solid State Logic's SSL Native Bus Compressor 2 VST3 (hosted by vst3host~), with an analog gain-reduction meter",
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
     "text": "vst3host~ \"SSL Native Bus Compressor 2\" @grinterval 30",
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
      330,
      22
     ],
     "varname": "sslbc2host",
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
     "text": "pattr sslbc2state @bindto sslbc2host",
     "varname": "sslbc2state",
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
       "parameter_longname": "Bus Comp State",
       "parameter_shortname": "Bus Comp State",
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
     "text": "js sslbc2_map.js",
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
      340,
      169
     ],
     "presentation": 1,
     "presentation_rect": [
      0,
      0,
      340,
      169
     ],
     "bgcolor": [
      0.10196078431372549,
      0.10196078431372549,
      0.10196078431372549,
      1.0
     ],
     "rounded": 0,
     "mode": 0,
     "ignoreclick": 1,
     "id": "obj-9"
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
      603,
      190,
      163
     ],
     "presentation": 1,
     "presentation_rect": [
      3,
      3,
      190,
      163
     ],
     "bgcolor": [
      0.24705882352941178,
      0.23921568627450981,
      0.23921568627450981,
      1.0
     ],
     "rounded": 4,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.32941176470588235,
      0.30980392156862746,
      0.3058823529411765,
      1.0
     ],
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THRESHOLD",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2,
      614,
      54,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      2,
      14,
      54,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "Thresh",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      10,
      427,
      38,
      38
     ],
     "presentation": 1,
     "presentation_rect": [
      10,
      27,
      38,
      38
     ],
     "appearance": 3,
     "fontsize": 38.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.0,
      0.3333333333333333,
      0.5411764705882353,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "tricolor": [
      0.8470588235294118,
      0.8392156862745098,
      0.8156862745098039,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Threshold",
       "parameter_shortname": "Thresh",
       "parameter_type": 0,
       "parameter_mmin": -20.0,
       "parameter_mmax": 20.0,
       "parameter_initial": [
        20.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MAKEUP",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      48,
      614,
      54,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      48,
      14,
      54,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "Makeup",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      56,
      427,
      38,
      38
     ],
     "presentation": 1,
     "presentation_rect": [
      56,
      27,
      38,
      38
     ],
     "appearance": 3,
     "fontsize": 38.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.0,
      0.3333333333333333,
      0.5411764705882353,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "tricolor": [
      0.8470588235294118,
      0.8392156862745098,
      0.8156862745098039,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Makeup",
       "parameter_shortname": "Makeup",
       "parameter_type": 0,
       "parameter_mmin": -5.0,
       "parameter_mmax": 15.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "ATTACK",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      94,
      614,
      54,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      94,
      14,
      54,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "Attack",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      102,
      427,
      38,
      38
     ],
     "presentation": 1,
     "presentation_rect": [
      102,
      27,
      38,
      38
     ],
     "appearance": 3,
     "fontsize": 38.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.0,
      0.3333333333333333,
      0.5411764705882353,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "tricolor": [
      0.8470588235294118,
      0.8392156862745098,
      0.8156862745098039,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Attack",
       "parameter_shortname": "Attack",
       "parameter_type": 2,
       "parameter_mmin": 0,
       "parameter_mmax": 6,
       "parameter_initial": [
        4
       ],
       "parameter_initial_enable": 1,
       "parameter_exponent": 1.0,
       "parameter_enum": [
        "0.1 ms",
        "0.3 ms",
        "1 ms",
        "3 ms",
        "10 ms",
        "20 ms",
        "30 ms"
       ]
      }
     },
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RELEASE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      140,
      614,
      54,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      140,
      14,
      54,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "Release",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      148,
      427,
      38,
      38
     ],
     "presentation": 1,
     "presentation_rect": [
      148,
      27,
      38,
      38
     ],
     "appearance": 3,
     "fontsize": 38.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.0,
      0.3333333333333333,
      0.5411764705882353,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "tricolor": [
      0.8470588235294118,
      0.8392156862745098,
      0.8156862745098039,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Release",
       "parameter_shortname": "Release",
       "parameter_type": 2,
       "parameter_mmin": 0,
       "parameter_mmax": 6,
       "parameter_initial": [
        6
       ],
       "parameter_initial_enable": 1,
       "parameter_exponent": 1.0,
       "parameter_enum": [
        "0.1 s",
        "0.3 s",
        "0.4 s",
        "0.6 s",
        "0.8 s",
        "1.2 s",
        "AUTO"
       ]
      }
     },
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RATIO",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2,
      692,
      54,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      2,
      92,
      54,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "Ratio",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      10,
      505,
      38,
      38
     ],
     "presentation": 1,
     "presentation_rect": [
      10,
      105,
      38,
      38
     ],
     "appearance": 3,
     "fontsize": 38.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.0,
      0.3333333333333333,
      0.5411764705882353,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "tricolor": [
      0.8470588235294118,
      0.8392156862745098,
      0.8156862745098039,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Ratio",
       "parameter_shortname": "Ratio",
       "parameter_type": 2,
       "parameter_mmin": 0,
       "parameter_mmax": 6,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_exponent": 1.0,
       "parameter_enum": [
        "1.5:1",
        "2:1",
        "3:1",
        "4:1",
        "10:1",
        "20:1",
        "X"
       ]
      }
     },
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "S/C HPF",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      48,
      692,
      54,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      48,
      92,
      54,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "ScHpf",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      56,
      505,
      38,
      38
     ],
     "presentation": 1,
     "presentation_rect": [
      56,
      105,
      38,
      38
     ],
     "appearance": 3,
     "fontsize": 38.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.0,
      0.3333333333333333,
      0.5411764705882353,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "tricolor": [
      0.8470588235294118,
      0.8392156862745098,
      0.8156862745098039,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Bus SC HPF",
       "parameter_shortname": "SC HPF",
       "parameter_type": 0,
       "parameter_mmin": 20.0,
       "parameter_mmax": 185.0,
       "parameter_initial": [
        20.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 3,
       "parameter_exponent": 0.99
      }
     },
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MIX",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      94,
      692,
      54,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      94,
      92,
      54,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-23"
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
      102,
      505,
      38,
      38
     ],
     "presentation": 1,
     "presentation_rect": [
      102,
      105,
      38,
      38
     ],
     "appearance": 3,
     "fontsize": 38.0,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.0,
      0.3333333333333333,
      0.5411764705882353,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "tricolor": [
      0.8470588235294118,
      0.8392156862745098,
      0.8156862745098039,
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
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "CompIn",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      146,
      513,
      42,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      146,
      113,
      42,
      22
     ],
     "text": "IN",
     "texton": "IN",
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
       "parameter_longname": "Bus Comp In",
       "parameter_shortname": "Bus Comp In",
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
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "cs_needlemeter.js",
     "numinlets": 2,
     "numoutlets": 0,
     "parameter_enable": 0,
     "border": 0,
     "patching_rect": [
      640,
      430,
      30,
      140
     ],
     "presentation": 1,
     "presentation_rect": [
      199,
      6,
      138,
      84
     ],
     "id": "obj-26"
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
      201,
      500,
      50,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      201,
      100,
      50,
      16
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
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "BUS COMP 2",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      197,
      721,
      112,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      197,
      121,
      112,
      11
     ],
     "fontsize": 8.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 0,
     "varname": "status",
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "wrapper",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      197,
      732,
      112,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      197,
      132,
      112,
      10
     ],
     "fontsize": 6.5,
     "fontname": "Arial",
     "textcolor": [
      0.7686274509803922,
      0.7607843137254902,
      0.7411764705882353,
      1.0
     ],
     "textjustification": 0,
     "id": "obj-29"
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
      316,
      96,
      8,
      56
     ],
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
      420,
      520,
      8,
      100
     ],
     "presentation": 1,
     "presentation_rect": [
      327,
      96,
      8,
      56
     ],
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "L R",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      307,
      753,
      34,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      307,
      153,
      34,
      10
     ],
     "fontsize": 6.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.7686274509803922,
      0.7607843137254902,
      0.7411764705882353,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-32"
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
     "id": "obj-33"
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
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "bang"
     ],
     "patching_rect": [
      1200,
      640,
      60,
      22
     ],
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "label COMPRESSION",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1200,
      670,
      119,
      22
     ],
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Thresh",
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
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Makeup",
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
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Attack",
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
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Release",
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
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Ratio",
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
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend ScHpf",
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
     "id": "obj-42"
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
      1440,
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
     "text": "prepend CompIn",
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
      2
     ],
     "destination": [
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      1
     ],
     "destination": [
      "obj-26",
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
      "obj-30",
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
      "obj-31",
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
      "obj-33",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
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
      "obj-2",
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
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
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
      "obj-14",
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
      "obj-16",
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
      "obj-18",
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
      "obj-20",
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
      "obj-22",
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
      "obj-24",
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
      "obj-25",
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
    "name": "cs_needlemeter.js",
    "bootpath": ".",
    "type": "TEXT",
    "implicit": 1
   },
   {
    "name": "sslbc2_map.js",
    "bootpath": ".",
    "type": "TEXT",
    "implicit": 1
   }
  ],
  "autosave": 0
 }
}