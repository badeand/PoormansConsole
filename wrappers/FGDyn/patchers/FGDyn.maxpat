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
   407.0,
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
  "devicewidth": 407.0,
  "description": "ClassicStrip-style panel for Slate Digital's VM FG-Dynamics VST3 (hosted by vst3host~), with gain-reduction meter",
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
     "text": "vst3host~ \"/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-Dynamics.vst3\" @grinterval 30",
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
      480,
      22
     ],
     "varname": "fgdynhost",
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
     "text": "pattr fgdynstate @bindto fgdynhost",
     "varname": "fgdynstate",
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
       "parameter_longname": "FG-Dynamics State",
       "parameter_shortname": "FG-Dynamics State",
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
     "text": "js fgdyn_map.js",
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
      407,
      169
     ],
     "presentation": 1,
     "presentation_rect": [
      0,
      0,
      407,
      169
     ],
     "bgcolor": [
      0.14901960784313725,
      0.14901960784313725,
      0.1411764705882353,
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
      602,
      111,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      3,
      2,
      111,
      165
     ],
     "bgcolor": [
      0.1803921568627451,
      0.1803921568627451,
      0.17254901960784313,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.3333333333333333,
      0.3333333333333333,
      0.30980392156862746,
      1.0
     ],
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "COMP",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      3,
      603,
      111,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      3,
      3,
      111,
      12
     ],
     "fontsize": 8.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9254901960784314,
      0.9215686274509803,
      0.9019607843137255,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      117,
      602,
      111,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      117,
      2,
      111,
      165
     ],
     "bgcolor": [
      0.1803921568627451,
      0.1803921568627451,
      0.17254901960784313,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.3333333333333333,
      0.3333333333333333,
      0.30980392156862746,
      1.0
     ],
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "GATE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      117,
      603,
      111,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      117,
      3,
      111,
      12
     ],
     "fontsize": 8.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9254901960784314,
      0.9215686274509803,
      0.9019607843137255,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      231,
      602,
      173,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      231,
      2,
      173,
      165
     ],
     "bgcolor": [
      0.1803921568627451,
      0.1803921568627451,
      0.17254901960784313,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.3333333333333333,
      0.3333333333333333,
      0.30980392156862746,
      1.0
     ],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OUTPUT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      231,
      603,
      173,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      231,
      3,
      173,
      12
     ],
     "fontsize": 8.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9254901960784314,
      0.9215686274509803,
      0.9019607843137255,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THRESH",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      4,
      615,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      4,
      15,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9254901960784314,
      0.9215686274509803,
      0.9019607843137255,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "CompThresh",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      12,
      426,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      12,
      26,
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
      0.9019607843137255,
      0.8941176470588236,
      0.8627450980392157,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      1.0,
      0.5411764705882353,
      0.47843137254901963,
      1.0
     ],
     "activeneedlecolor": [
      0.5411764705882353,
      0.0784313725490196,
      0.03137254901960784,
      1.0
     ],
     "tricolor": [
      0.8627450980392157,
      0.8588235294117647,
      0.8392156862745098,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Comp Threshold",
       "parameter_shortname": "C Thresh",
       "parameter_type": 2,
       "parameter_mmin": 0,
       "parameter_mmax": 60,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_exponent": 1.0,
       "parameter_enum": [
        "+4.0 dB",
        "+3.5 dB",
        "+3.0 dB",
        "+2.5 dB",
        "+2.0 dB",
        "+1.5 dB",
        "+1.0 dB",
        "+0.5 dB",
        "+0.0 dB",
        "-0.5 dB",
        "-1.0 dB",
        "-1.5 dB",
        "-2.0 dB",
        "-2.5 dB",
        "-3.0 dB",
        "-3.5 dB",
        "-4.0 dB",
        "-4.5 dB",
        "-5.0 dB",
        "-5.5 dB",
        "-6.0 dB",
        "-6.5 dB",
        "-7.0 dB",
        "-7.5 dB",
        "-8.0 dB",
        "-8.5 dB",
        "-9.0 dB",
        "-9.5 dB",
        "-10.0 dB",
        "-10.5 dB",
        "-11.0 dB",
        "-11.5 dB",
        "-12.0 dB",
        "-12.5 dB",
        "-13.0 dB",
        "-13.5 dB",
        "-14.0 dB",
        "-14.5 dB",
        "-15.0 dB",
        "-15.5 dB",
        "-16.0 dB",
        "-16.5 dB",
        "-17.0 dB",
        "-17.5 dB",
        "-18.0 dB",
        "-18.5 dB",
        "-19.0 dB",
        "-19.5 dB",
        "-20.0 dB",
        "-20.5 dB",
        "-21.0 dB",
        "-21.5 dB",
        "-22.0 dB",
        "-22.5 dB",
        "-23.0 dB",
        "-23.5 dB",
        "-24.0 dB",
        "-24.5 dB",
        "-25.0 dB",
        "-25.5 dB",
        "-26.0 dB"
       ]
      }
     },
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RATIO",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      54,
      615,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      54,
      15,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9254901960784314,
      0.9215686274509803,
      0.9019607843137255,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "CompRatio",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      62,
      426,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      62,
      26,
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
      0.9019607843137255,
      0.8941176470588236,
      0.8627450980392157,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      0.4980392156862745,
      0.8156862745098039,
      1.0,
      1.0
     ],
     "activeneedlecolor": [
      0.0392156862745098,
      0.2901960784313726,
      0.4588235294117647,
      1.0
     ],
     "tricolor": [
      0.8627450980392157,
      0.8588235294117647,
      0.8392156862745098,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Comp Ratio",
       "parameter_shortname": "Ratio",
       "parameter_type": 0,
       "parameter_mmin": 1.0,
       "parameter_mmax": 100.0,
       "parameter_initial": [
        5.081
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 9,
       "parameter_exponent": 4.0,
       "parameter_units": "%0.1f:1"
      }
     },
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RELEASE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      4,
      672,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      4,
      72,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.7411764705882353,
      0.7372549019607844,
      0.7137254901960784,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "CompRel",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      12,
      483,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      12,
      83,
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
      0.9019607843137255,
      0.8941176470588236,
      0.8627450980392157,
      1.0
     ],
     "dialcolor": [
      0.12549019607843137,
      0.13333333333333333,
      0.1411764705882353,
      1.0
     ],
     "needlecolor": [
      1.0,
      0.9215686274509803,
      0.35294117647058826,
      1.0
     ],
     "activeneedlecolor": [
      0.35294117647058826,
      0.2901960784313726,
      0.0,
      1.0
     ],
     "tricolor": [
      0.8627450980392157,
      0.8588235294117647,
      0.8392156862745098,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Comp Release",
       "parameter_shortname": "C Rel",
       "parameter_type": 0,
       "parameter_mmin": 0.1,
       "parameter_mmax": 4.0,
       "parameter_initial": [
        0.503
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 9,
       "parameter_exponent": 3.31,
       "parameter_units": "%0.2f s"
      }
     },
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "CompKnee",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      59,
      486,
      48,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      59,
      86,
      48,
      15
     ],
     "text": "HARD",
     "texton": "HARD",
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
       "parameter_longname": "Comp Knee",
       "parameter_shortname": "Comp Knee",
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
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "CompLin",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      59,
      506,
      48,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      59,
      106,
      48,
      15
     ],
     "text": "LIN",
     "texton": "LIN",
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
       "parameter_longname": "Comp Linear Release",
       "parameter_shortname": "Comp Linear Release",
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
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "CompFast",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      59,
      526,
      48,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      59,
      126,
      48,
      15
     ],
     "text": "F.ATK",
     "texton": "F.ATK",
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
       "parameter_longname": "Comp Fast Attack",
       "parameter_shortname": "Comp Fast Attack",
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
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THRESH",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      118,
      615,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      118,
      15,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9254901960784314,
      0.9215686274509803,
      0.9019607843137255,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "GateThresh",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      126,
      426,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      126,
      26,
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
      1.0,
      0.5411764705882353,
      0.47843137254901963,
      1.0
     ],
     "activeneedlecolor": [
      0.5411764705882353,
      0.0784313725490196,
      0.03137254901960784,
      1.0
     ],
     "tricolor": [
      0.8627450980392157,
      0.8588235294117647,
      0.8392156862745098,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Gate Threshold",
       "parameter_shortname": "G Thresh",
       "parameter_type": 0,
       "parameter_mmin": -30.0,
       "parameter_mmax": 10.0,
       "parameter_initial": [
        -30.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 0.67
      }
     },
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RANGE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      168,
      615,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      168,
      15,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9254901960784314,
      0.9215686274509803,
      0.9019607843137255,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "GateRange",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      176,
      426,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      176,
      26,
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
      0.4980392156862745,
      0.8156862745098039,
      1.0,
      1.0
     ],
     "activeneedlecolor": [
      0.0392156862745098,
      0.2901960784313726,
      0.4588235294117647,
      1.0
     ],
     "tricolor": [
      0.8627450980392157,
      0.8588235294117647,
      0.8392156862745098,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Gate Range",
       "parameter_shortname": "Range",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 40.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RELEASE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      118,
      672,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      118,
      72,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.7411764705882353,
      0.7372549019607844,
      0.7137254901960784,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "GateRel",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      126,
      483,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      126,
      83,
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
      1.0,
      0.9215686274509803,
      0.35294117647058826,
      1.0
     ],
     "activeneedlecolor": [
      0.35294117647058826,
      0.2901960784313726,
      0.0,
      1.0
     ],
     "tricolor": [
      0.8627450980392157,
      0.8588235294117647,
      0.8392156862745098,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Gate Release",
       "parameter_shortname": "G Rel",
       "parameter_type": 0,
       "parameter_mmin": 0.1,
       "parameter_mmax": 4.0,
       "parameter_initial": [
        0.503
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 9,
       "parameter_exponent": 3.31,
       "parameter_units": "%0.2f s"
      }
     },
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "GateExp",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      173,
      486,
      48,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      173,
      86,
      48,
      15
     ],
     "text": "GATE",
     "texton": "EXP",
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
       "parameter_longname": "Expander",
       "parameter_shortname": "Expander",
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
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "GateFast",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      173,
      506,
      48,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      173,
      106,
      48,
      15
     ],
     "text": "F.ATK",
     "texton": "F.ATK",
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
       "parameter_longname": "Gate Fast Attack",
       "parameter_shortname": "Gate Fast Attack",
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
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MIX",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      232,
      615,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      232,
      15,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9254901960784314,
      0.9215686274509803,
      0.9019607843137255,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-33"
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
      240,
      426,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      240,
      26,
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
      0.4196078431372549,
      0.2901960784313726,
      0.19607843137254902,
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
      0.8627450980392157,
      0.8588235294117647,
      0.8392156862745098,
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
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OUT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      232,
      672,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      232,
      72,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9254901960784314,
      0.9215686274509803,
      0.9019607843137255,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-35"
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
      240,
      483,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      240,
      83,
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
      0.4196078431372549,
      0.2901960784313726,
      0.19607843137254902,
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
      0.8627450980392157,
      0.8588235294117647,
      0.8392156862745098,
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
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "Link",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      288,
      430,
      44,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      288,
      30,
      44,
      15
     ],
     "text": "LINK",
     "texton": "LINK",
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
       "parameter_longname": "Stereo Link",
       "parameter_shortname": "Stereo Link",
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
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "STEREO",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      284,
      646,
      52,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      284,
      46,
      52,
      10
     ],
     "fontsize": 6.5,
     "fontname": "Arial",
     "textcolor": [
      0.7411764705882353,
      0.7372549019607844,
      0.7137254901960784,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-38"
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
      288,
      526,
      44,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      288,
      126,
      44,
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
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FG-DYN",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      284,
      748,
      52,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      284,
      148,
      52,
      10
     ],
     "fontsize": 7.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9254901960784314,
      0.9215686274509803,
      0.9019607843137255,
      1.0
     ],
     "textjustification": 1,
     "varname": "status",
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "wrapper",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      284,
      757,
      52,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      284,
      157,
      52,
      10
     ],
     "fontsize": 6.5,
     "fontname": "Arial",
     "textcolor": [
      0.7411764705882353,
      0.7372549019607844,
      0.7137254901960784,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "jsui",
     "filename": "cs_grmeter.js",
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
      337,
      16,
      34,
      148
     ],
     "id": "obj-42"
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
      379,
      18,
      8,
      144
     ],
     "id": "obj-43"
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
      389,
      18,
      8,
      144
     ],
     "id": "obj-44"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "L R",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      373,
      750,
      30,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      373,
      150,
      30,
      10
     ],
     "fontsize": 6.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.7411764705882353,
      0.7372549019607844,
      0.7137254901960784,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-45"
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
     "id": "obj-46"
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
     "id": "obj-47"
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
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "label IN",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1200,
      670,
      56,
      22
     ],
     "id": "obj-49"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "ink 0.9255 0.9216 0.9020",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1300,
      670,
      168,
      22
     ],
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend CompThresh",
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
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend CompRatio",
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
     "id": "obj-52"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend CompRel",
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
     "id": "obj-53"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend CompKnee",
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
     "id": "obj-54"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend CompLin",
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
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend CompFast",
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
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend GateThresh",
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
     "id": "obj-57"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend GateRange",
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
     "id": "obj-58"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend GateRel",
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
     "id": "obj-59"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend GateExp",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1270,
      780,
      150,
      22
     ],
     "id": "obj-60"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend GateFast",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1440,
      780,
      150,
      22
     ],
     "id": "obj-61"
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
      1610,
      780,
      150,
      22
     ],
     "id": "obj-62"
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
      1100,
      810,
      150,
      22
     ],
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Link",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1270,
      810,
      150,
      22
     ],
     "id": "obj-64"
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
      "obj-42",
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
      "obj-42",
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
      "obj-43",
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
      "obj-44",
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
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-46",
      0
     ],
     "destination": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-47",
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
      "obj-48",
      0
     ],
     "destination": [
      "obj-49",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-49",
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
      "obj-48",
      0
     ],
     "destination": [
      "obj-50",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-50",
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
      "obj-17",
      0
     ],
     "destination": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-51",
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
      "obj-19",
      0
     ],
     "destination": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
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
      "obj-21",
      0
     ],
     "destination": [
      "obj-53",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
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
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-54",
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
      "obj-23",
      0
     ],
     "destination": [
      "obj-55",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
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
      "obj-56",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-56",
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
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-57",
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
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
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
      "obj-30",
      0
     ],
     "destination": [
      "obj-59",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-59",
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
      "obj-31",
      0
     ],
     "destination": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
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
      "obj-32",
      0
     ],
     "destination": [
      "obj-61",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-61",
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
      "obj-34",
      0
     ],
     "destination": [
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-62",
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
      "obj-36",
      0
     ],
     "destination": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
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
      "obj-37",
      0
     ],
     "destination": [
      "obj-64",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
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
    "name": "fgdyn_map.js",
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