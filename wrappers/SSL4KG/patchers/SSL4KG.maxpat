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
   802.0,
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
  "devicewidth": 802.0,
  "description": "ClassicStrip-style panel for the SSL 4K G and SSL 4K E VST3s (hosted by vst3host~), with a model selector and gain-reduction meter",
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
     "varname": "sslhost",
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
     "text": "pattr sslstate @bindto sslhost",
     "varname": "sslstate",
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
       "parameter_longname": "SSL State",
       "parameter_shortname": "SSL State",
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
     "text": "js ssl_map.js",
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
      668,
      169
     ],
     "presentation": 1,
     "presentation_rect": [
      0.0,
      0,
      801.6,
      169
     ],
     "bgcolor": [
      0.3411764705882353,
      0.3411764705882353,
      0.3411764705882353,
      1.0
     ],
     "rounded": 0,
     "mode": 0,
     "ignoreclick": 1,
     "id": "obj-9",
     "varname": "sslBg"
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
      62,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      3.6,
      2,
      74.4,
      165
     ],
     "bgcolor": [
      0.3843137254901961,
      0.3843137254901961,
      0.3843137254901961,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.47843137254901963,
      0.47843137254901963,
      0.47843137254901963,
      1.0
     ],
     "id": "obj-10",
     "varname": "sslSection0"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "INPUT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      3,
      603,
      62,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      3.6,
      3,
      74.4,
      12
     ],
     "fontsize": 8.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9098039215686274,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-11",
     "varname": "sslText0"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      68,
      602,
      56,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      81.6,
      2,
      67.2,
      165
     ],
     "bgcolor": [
      0.3843137254901961,
      0.3843137254901961,
      0.3843137254901961,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.47843137254901963,
      0.47843137254901963,
      0.47843137254901963,
      1.0
     ],
     "id": "obj-12",
     "varname": "sslSection1"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FILTERS",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      68,
      603,
      56,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      81.6,
      3,
      67.2,
      12
     ],
     "fontsize": 8.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9098039215686274,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-13",
     "varname": "sslText1"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      127,
      602,
      256,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      152.4,
      2,
      307.2,
      165
     ],
     "bgcolor": [
      0.3843137254901961,
      0.3843137254901961,
      0.3843137254901961,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.47843137254901963,
      0.47843137254901963,
      0.47843137254901963,
      1.0
     ],
     "id": "obj-14",
     "varname": "sslSection2"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "EQUALISER",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      127,
      603,
      256,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      152.4,
      3,
      307.2,
      12
     ],
     "fontsize": 8.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9098039215686274,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-15",
     "varname": "sslText2"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      370,
      602,
      204,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      463.2,
      2,
      244.8,
      165
     ],
     "bgcolor": [
      0.3843137254901961,
      0.3843137254901961,
      0.3843137254901961,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.47843137254901963,
      0.47843137254901963,
      0.47843137254901963,
      1.0
     ],
     "id": "obj-16",
     "varname": "sslSection3"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "DYNAMICS",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      370,
      603,
      204,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      463.2,
      3,
      244.8,
      12
     ],
     "fontsize": 8.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9098039215686274,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-17",
     "varname": "sslText3"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      577,
      602,
      72,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      711.6,
      2,
      86.4,
      165
     ],
     "bgcolor": [
      0.3843137254901961,
      0.3843137254901961,
      0.3843137254901961,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.47843137254901963,
      0.47843137254901963,
      0.47843137254901963,
      1.0
     ],
     "id": "obj-18",
     "varname": "sslSection4"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OUTPUT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      577,
      603,
      72,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      711.6,
      3,
      86.4,
      12
     ],
     "fontsize": 8.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9098039215686274,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-19",
     "varname": "sslText4"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "INPUT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      9,
      615,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      10.8,
      15,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-20",
     "varname": "sslDim5"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "Input",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      17,
      425,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      20.4,
      25.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.4980392156862745,
      0.2627450980392157,
      0.054901960784313725,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Input Trim",
       "parameter_shortname": "Input",
       "parameter_type": 0,
       "parameter_mmin": -20.0,
       "parameter_mmax": 20.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MIC",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      9,
      661,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      10.8,
      68,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-22",
     "varname": "sslDim6"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "Mic",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      17,
      471,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      20.4,
      78.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.4980392156862745,
      0.2627450980392157,
      0.054901960784313725,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Mic Gain",
       "parameter_shortname": "Mic",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 50.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "Polarity",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      8,
      510,
      52,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      9.6,
      124,
      62.4,
      15
     ],
     "text": "\u00d8",
     "texton": "\u00d8",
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
       "parameter_longname": "Polarity",
       "parameter_shortname": "Polarity",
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
     "maxclass": "live.text",
     "varname": "Pre",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      8,
      528,
      52,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      9.6,
      142,
      62.4,
      15
     ],
     "text": "PRE",
     "texton": "PRE",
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
       "parameter_longname": "Pre In",
       "parameter_shortname": "Pre In",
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
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "HPF",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      71,
      615,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      85.2,
      15,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-26",
     "varname": "sslDim7"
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
      79,
      425,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      94.8,
      25.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "HPF",
       "parameter_shortname": "HPF",
       "parameter_type": 0,
       "parameter_mmin": 10.1,
       "parameter_mmax": 350.0,
       "parameter_initial": [
        10.1
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 3,
       "parameter_exponent": 1.58
      }
     },
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "LPF",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      71,
      661,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      85.2,
      68,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-28",
     "varname": "sslDim8"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "LPF",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      79,
      471,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      94.8,
      78.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "LPF",
       "parameter_shortname": "LPF",
       "parameter_type": 0,
       "parameter_mmin": 3000.0,
       "parameter_mmax": 22000.0,
       "parameter_initial": [
        22000.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 3,
       "parameter_exponent": 3.34
      }
     },
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "FiltersIn",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      72,
      510,
      48,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      86.4,
      124,
      57.6,
      15
     ],
     "text": "FLT IN",
     "texton": "FLT IN",
     "fontname": "Arial Bold",
     "fontsize": 8.0,
     "bgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "bgoncolor": [
      0.20784313725490197,
      0.7607843137254902,
      0.35294117647058826,
      1.0
     ],
     "activebgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "activebgoncolor": [
      0.20784313725490197,
      0.7607843137254902,
      0.35294117647058826,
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
       "parameter_longname": "Filters In",
       "parameter_shortname": "Filters In",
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
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "LF",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      129,
      615,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      154.8,
      15,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9098039215686274,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-31",
     "varname": "sslText9"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "LF_Gain",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      137,
      425,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      164.4,
      25.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.11372549019607843,
      0.11372549019607843,
      0.12156862745098039,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "LF Gain",
       "parameter_shortname": "LF",
       "parameter_type": 0,
       "parameter_mmin": -18.0,
       "parameter_mmax": 18.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FREQ",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      129,
      661,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      154.8,
      68,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-33",
     "varname": "sslDim10"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "LF_Freq",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      137,
      471,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      164.4,
      78.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.11372549019607843,
      0.11372549019607843,
      0.12156862745098039,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "LF Freq",
       "parameter_shortname": "LF Hz",
       "parameter_type": 0,
       "parameter_mmin": 30.0,
       "parameter_mmax": 450.0,
       "parameter_initial": [
        200.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 3,
       "parameter_exponent": 1.42
      }
     },
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "LMF",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      188,
      615,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      225.6,
      15,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9098039215686274,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-35",
     "varname": "sslText11"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "LMF_Gain",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      196,
      425,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      235.2,
      25.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "LMF Gain",
       "parameter_shortname": "LMF",
       "parameter_type": 0,
       "parameter_mmin": -22.0,
       "parameter_mmax": 22.0,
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
     "maxclass": "comment",
     "text": "FREQ",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      169,
      661,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      202.8,
      68,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-37",
     "varname": "sslDim12"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "LMF_Freq",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      177,
      471,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      212.4,
      78.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "LMF Freq",
       "parameter_shortname": "LMF Hz",
       "parameter_type": 0,
       "parameter_mmin": 200.0,
       "parameter_mmax": 2500.0,
       "parameter_initial": [
        1000.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 3,
       "parameter_exponent": 1.42
      }
     },
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Q",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      207,
      661,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      248.4,
      68,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-39",
     "varname": "sslDim13"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "LMF_Q",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      215,
      471,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      258.0,
      78.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "LMF Q",
       "parameter_shortname": "LMF Q",
       "parameter_type": 0,
       "parameter_mmin": 0.5,
       "parameter_mmax": 3.0,
       "parameter_initial": [
        1.495
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 1,
       "parameter_exponent": 1.31
      }
     },
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "HMF",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      270,
      615,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      324.0,
      15,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9098039215686274,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-41",
     "varname": "sslText14"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "HMF_Gain",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      278,
      425,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      333.6,
      25.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "HMF Gain",
       "parameter_shortname": "HMF",
       "parameter_type": 0,
       "parameter_mmin": -22.0,
       "parameter_mmax": 22.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FREQ",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      251,
      661,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      301.2,
      68,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-43",
     "varname": "sslDim15"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "HMF_Freq",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      259,
      471,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      310.8,
      78.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "HMF Freq",
       "parameter_shortname": "HMF Hz",
       "parameter_type": 0,
       "parameter_mmin": 600.0,
       "parameter_mmax": 7000.0,
       "parameter_initial": [
        3000.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 3,
       "parameter_exponent": 1.56
      }
     },
     "id": "obj-44"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Q",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      289,
      661,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      346.8,
      68,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-45",
     "varname": "sslDim16"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "HMF_Q",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      297,
      471,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      356.4,
      78.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "HMF Q",
       "parameter_shortname": "HMF Q",
       "parameter_type": 0,
       "parameter_mmin": 0.5,
       "parameter_mmax": 3.0,
       "parameter_initial": [
        1.495
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 1,
       "parameter_exponent": 1.31
      }
     },
     "id": "obj-46"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "HF",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      337,
      615,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      404.4,
      15,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9098039215686274,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-47",
     "varname": "sslText17"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "HF_Gain",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      345,
      425,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      414.0,
      25.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "HF Gain",
       "parameter_shortname": "HF",
       "parameter_type": 0,
       "parameter_mmin": -20.0,
       "parameter_mmax": 20.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FREQ",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      337,
      661,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      404.4,
      68,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-49",
     "varname": "sslDim18"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "HF_Freq",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      345,
      471,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      414.0,
      78.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "HF Freq",
       "parameter_shortname": "HF Hz",
       "parameter_type": 0,
       "parameter_mmin": 1500.0,
       "parameter_mmax": 16000.0,
       "parameter_initial": [
        8000.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 3,
       "parameter_exponent": 1.3
      }
     },
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "LF_Bell",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      133,
      510,
      42,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      159.6,
      124,
      50.4,
      15
     ],
     "text": "BELL",
     "texton": "BELL",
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
       "parameter_longname": "LF Bell",
       "parameter_shortname": "LF Bell",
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
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "HF_Bell",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      342,
      510,
      40,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      410.4,
      124,
      48.0,
      15
     ],
     "text": "BELL",
     "texton": "BELL",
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
       "parameter_longname": "HF Bell",
       "parameter_shortname": "HF Bell",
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
     "id": "obj-52"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "EQIn",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      133,
      528,
      56,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      159.6,
      142,
      67.2,
      15
     ],
     "text": "EQ IN",
     "texton": "EQ IN",
     "fontname": "Arial Bold",
     "fontsize": 8.0,
     "bgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "bgoncolor": [
      0.20784313725490197,
      0.7607843137254902,
      0.35294117647058826,
      1.0
     ],
     "activebgcolor": [
      0.12156862745098039,
      0.12941176470588237,
      0.1411764705882353,
      1.0
     ],
     "activebgoncolor": [
      0.20784313725490197,
      0.7607843137254902,
      0.35294117647058826,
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
       "parameter_longname": "EQ In",
       "parameter_shortname": "EQ In",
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
     "id": "obj-53"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "EQType",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      194,
      528,
      56,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      232.8,
      142,
      67.2,
      15
     ],
     "text": "E-TYPE",
     "texton": "G-TYPE",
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
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "EQ Type",
       "parameter_shortname": "EQ Type",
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
     "id": "obj-54"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "DynPre",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      255,
      528,
      56,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      306.0,
      142,
      67.2,
      15
     ],
     "text": "DYN PRE",
     "texton": "DYN PRE",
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
       "parameter_longname": "Dyn Pre EQ",
       "parameter_shortname": "Dyn Pre EQ",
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
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RATIO",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      368,
      615,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      460.8,
      15,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-56",
     "varname": "sslDim19"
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
      376,
      425,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      470.4,
      25.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Comp Ratio",
       "parameter_shortname": "Ratio",
       "parameter_type": 0,
       "parameter_mmin": 1.0,
       "parameter_mmax": 40.0,
       "parameter_initial": [
        1.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 9,
       "parameter_exponent": 2.82,
       "parameter_units": "%0.1f:1"
      }
     },
     "id": "obj-57"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THRESH",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      408,
      615,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      508.8,
      15,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-58",
     "varname": "sslDim20"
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
      416,
      425,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      518.4,
      25.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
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
        "+10.0 dB",
        "+9.5 dB",
        "+9.0 dB",
        "+8.5 dB",
        "+8.0 dB",
        "+7.5 dB",
        "+7.0 dB",
        "+6.5 dB",
        "+6.0 dB",
        "+5.5 dB",
        "+5.0 dB",
        "+4.5 dB",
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
        "-20.0 dB"
       ]
      }
     },
     "id": "obj-59"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RELEASE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      448,
      615,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      556.8,
      15,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-60",
     "varname": "sslDim21"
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
      456,
      425,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      566.4,
      25.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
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
        0.4
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 9,
       "parameter_exponent": 3.08,
       "parameter_units": "%0.2f s"
      }
     },
     "id": "obj-61"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MIX",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      488,
      615,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      604.8,
      15,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-62",
     "varname": "sslDim22"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "CompMix",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      496,
      425,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      614.4,
      25.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.09411764705882353,
      0.3411764705882353,
      0.15294117647058825,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Comp Mix",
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
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RANGE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      368,
      661,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      460.8,
      68,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.5607843137254902,
      0.8274509803921568,
      0.6274509803921569,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-64"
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
      376,
      471,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      470.4,
      78.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.24705882352941178,
      0.49019607843137253,
      0.30980392156862746,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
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
       "parameter_exponent": 1.07
      }
     },
     "id": "obj-65"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "THRESH",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      408,
      661,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      508.8,
      68,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.5607843137254902,
      0.8274509803921568,
      0.6274509803921569,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-66"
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
      416,
      471,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      518.4,
      78.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.24705882352941178,
      0.49019607843137253,
      0.30980392156862746,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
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
       "parameter_exponent": 1.17
      }
     },
     "id": "obj-67"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RELEASE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      448,
      661,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      556.8,
      68,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.5607843137254902,
      0.8274509803921568,
      0.6274509803921569,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-68"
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
      456,
      471,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      566.4,
      78.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
     "showname": 0,
     "shownumber": 0,
     "valuepopup": 1,
     "valuepopuplabel": 3,
     "jspainterfile": "cs_knob.js",
     "activedialcolor": [
      0.24705882352941178,
      0.49019607843137253,
      0.30980392156862746,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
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
        0.4
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 9,
       "parameter_exponent": 3.08,
       "parameter_units": "%0.2f s"
      }
     },
     "id": "obj-69"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "GATE /",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      490,
      679,
      46,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      607.2,
      87.6,
      55.2,
      11
     ],
     "fontsize": 7.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.4980392156862745,
      0.8117647058823529,
      0.5725490196078431,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-70"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "EXP",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      490,
      690,
      46,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      607.2,
      100.8,
      55.2,
      11
     ],
     "fontsize": 7.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.4980392156862745,
      0.8117647058823529,
      0.5725490196078431,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "DynIn",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      374,
      510,
      38,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      468.0,
      124,
      45.6,
      15
     ],
     "text": "DYN IN",
     "texton": "DYN IN",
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
       "parameter_longname": "Dynamics In",
       "parameter_shortname": "Dynamics In",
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
     "id": "obj-72"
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
      414,
      510,
      38,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      516.0,
      124,
      45.6,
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
       "parameter_longname": "Comp Fast",
       "parameter_shortname": "Comp Fast",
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
     "id": "obj-73"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "AutoMakeup",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      454,
      510,
      38,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      564.0,
      124,
      45.6,
      15
     ],
     "text": "AUTO",
     "texton": "AUTO",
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
       "parameter_longname": "Auto Makeup",
       "parameter_shortname": "Auto Makeup",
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
     "id": "obj-74"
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
      374,
      528,
      38,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      468.0,
      142,
      45.6,
      15
     ],
     "text": "EXP",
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
       "parameter_longname": "Gate Exp",
       "parameter_shortname": "Gate Exp",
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
     "id": "obj-75"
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
      414,
      528,
      38,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      516.0,
      142,
      45.6,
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
       "parameter_longname": "Gate Fast",
       "parameter_shortname": "Gate Fast",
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
     "id": "obj-76"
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
      662.4,
      16,
      40.8,
      148
     ],
     "id": "obj-77",
     "varname": "grmeter"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OUTPUT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      576,
      615,
      50,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      710.4,
      15,
      60.0,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-78",
     "varname": "sslDim28"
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
      584,
      425,
      40.8,
      40.8
     ],
     "presentation": 1,
     "presentation_rect": [
      720.0,
      25.0,
      40.8,
      40.8
     ],
     "appearance": 3,
     "fontsize": 40.8,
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
      0.08627450980392157,
      0.2196078431372549,
      0.4392156862745098,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Output Trim",
       "parameter_shortname": "Output",
       "parameter_type": 0,
       "parameter_mmin": -20.0,
       "parameter_mmax": 20.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-79"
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
      768.0,
      18,
      9.6,
      144
     ],
     "id": "obj-80"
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
      780.0,
      18,
      9.6,
      144
     ],
     "id": "obj-81"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "L R",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      618,
      750,
      30,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      760.8,
      150,
      36.0,
      10
     ],
     "fontsize": 6.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.8156862745098039,
      0.807843137254902,
      0.7843137254901961,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-82",
     "varname": "sslDim29"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "Analog",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      581,
      470,
      38,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      716.4,
      76.8,
      45.6,
      15
     ],
     "text": "ANALOG",
     "texton": "ANALOG",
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
       "parameter_longname": "Analogue VCA",
       "parameter_shortname": "Analogue VCA",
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
     "id": "obj-83"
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
      581,
      488,
      38,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      716.4,
      98.4,
      45.6,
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
     "id": "obj-84"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "SSL 4K G",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      579,
      708,
      44,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      714.0,
      122,
      52.8,
      10
     ],
     "fontsize": 7.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9098039215686274,
      1.0
     ],
     "textjustification": 1,
     "varname": "status",
     "id": "obj-85"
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
     "num_lines_patching": 2,
     "num_lines_presentation": 2,
     "patching_rect": [
      20,
      400,
      44,
      26
     ],
     "presentation": 1,
     "presentation_rect": [
      714.0,
      134,
      50.4,
      26
     ],
     "fontname": "Arial Bold",
     "fontsize": 7.0,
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
       "parameter_longname": "SSL Model",
       "parameter_shortname": "Model",
       "parameter_type": 2,
       "parameter_mmax": 1,
       "parameter_enum": [
        "SSL 4K G",
        "SSL 4K E"
       ],
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1
      }
     },
     "id": "obj-86"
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
     "id": "obj-87"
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
     "id": "obj-88"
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
     "id": "obj-89"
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
     "id": "obj-90"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Input",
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
     "id": "obj-91"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Mic",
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
     "id": "obj-92"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Polarity",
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
     "id": "obj-93"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Pre",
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
     "id": "obj-94"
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
      1100,
      750,
      150,
      22
     ],
     "id": "obj-95"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend LPF",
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
     "id": "obj-96"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend FiltersIn",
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
     "id": "obj-97"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend LF_Gain",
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
     "id": "obj-98"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend LF_Freq",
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
     "id": "obj-99"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend LMF_Gain",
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
     "id": "obj-100"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend LMF_Freq",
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
     "id": "obj-101"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend LMF_Q",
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
     "id": "obj-102"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend HMF_Gain",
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
     "id": "obj-103"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend HMF_Freq",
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
     "id": "obj-104"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend HMF_Q",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1440,
      810,
      150,
      22
     ],
     "id": "obj-105"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend HF_Gain",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1610,
      810,
      150,
      22
     ],
     "id": "obj-106"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend HF_Freq",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1100,
      840,
      150,
      22
     ],
     "id": "obj-107"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend LF_Bell",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1270,
      840,
      150,
      22
     ],
     "id": "obj-108"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend HF_Bell",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1440,
      840,
      150,
      22
     ],
     "id": "obj-109"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend EQIn",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1610,
      840,
      150,
      22
     ],
     "id": "obj-110"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend EQType",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1100,
      870,
      150,
      22
     ],
     "id": "obj-111"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend DynPre",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1270,
      870,
      150,
      22
     ],
     "id": "obj-112"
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
      1440,
      870,
      150,
      22
     ],
     "id": "obj-113"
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
      1610,
      870,
      150,
      22
     ],
     "id": "obj-114"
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
      1100,
      900,
      150,
      22
     ],
     "id": "obj-115"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend CompMix",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1270,
      900,
      150,
      22
     ],
     "id": "obj-116"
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
      1440,
      900,
      150,
      22
     ],
     "id": "obj-117"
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
      1610,
      900,
      150,
      22
     ],
     "id": "obj-118"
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
      930,
      150,
      22
     ],
     "id": "obj-119"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend DynIn",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1270,
      930,
      150,
      22
     ],
     "id": "obj-120"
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
      1440,
      930,
      150,
      22
     ],
     "id": "obj-121"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend AutoMakeup",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1610,
      930,
      150,
      22
     ],
     "id": "obj-122"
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
      1100,
      960,
      150,
      22
     ],
     "id": "obj-123"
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
      1270,
      960,
      150,
      22
     ],
     "id": "obj-124"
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
      1440,
      960,
      150,
      22
     ],
     "id": "obj-125"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Analog",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1610,
      960,
      150,
      22
     ],
     "id": "obj-126"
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
      990,
      150,
      22
     ],
     "id": "obj-127"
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
      "obj-77",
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
      "obj-77",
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
      "obj-80",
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
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      0
     ],
     "destination": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-87",
      0
     ],
     "destination": [
      "obj-88",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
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
      "obj-89",
      0
     ],
     "destination": [
      "obj-90",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-90",
      0
     ],
     "destination": [
      "obj-77",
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
      "obj-91",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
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
      "obj-92",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-92",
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
      "obj-93",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-93",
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
      "obj-94",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-94",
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
      "obj-95",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-95",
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
      "obj-29",
      0
     ],
     "destination": [
      "obj-96",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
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
      "obj-97",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-97",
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
      "obj-98",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-98",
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
      "obj-99",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-99",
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
      "obj-100",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-100",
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
      "obj-38",
      0
     ],
     "destination": [
      "obj-101",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-101",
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
      "obj-40",
      0
     ],
     "destination": [
      "obj-102",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-102",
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
      "obj-42",
      0
     ],
     "destination": [
      "obj-103",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-103",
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
      "obj-44",
      0
     ],
     "destination": [
      "obj-104",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-104",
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
      "obj-46",
      0
     ],
     "destination": [
      "obj-105",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-105",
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
      "obj-48",
      0
     ],
     "destination": [
      "obj-106",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-106",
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
      "obj-50",
      0
     ],
     "destination": [
      "obj-107",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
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
      "obj-51",
      0
     ],
     "destination": [
      "obj-108",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-108",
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
      "obj-52",
      0
     ],
     "destination": [
      "obj-109",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-109",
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
      "obj-53",
      0
     ],
     "destination": [
      "obj-110",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-110",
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
      "obj-54",
      0
     ],
     "destination": [
      "obj-111",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-111",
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
      "obj-55",
      0
     ],
     "destination": [
      "obj-112",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-112",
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
      "obj-57",
      0
     ],
     "destination": [
      "obj-113",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-113",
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
      "obj-59",
      0
     ],
     "destination": [
      "obj-114",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-114",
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
      "obj-61",
      0
     ],
     "destination": [
      "obj-115",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-115",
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
      "obj-63",
      0
     ],
     "destination": [
      "obj-116",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-116",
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
      "obj-65",
      0
     ],
     "destination": [
      "obj-117",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-117",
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
      "obj-67",
      0
     ],
     "destination": [
      "obj-118",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-118",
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
      "obj-69",
      0
     ],
     "destination": [
      "obj-119",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-119",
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
      "obj-72",
      0
     ],
     "destination": [
      "obj-120",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-120",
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
      "obj-73",
      0
     ],
     "destination": [
      "obj-121",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-121",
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
      "obj-74",
      0
     ],
     "destination": [
      "obj-122",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-122",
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
      "obj-75",
      0
     ],
     "destination": [
      "obj-123",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-123",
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
      "obj-76",
      0
     ],
     "destination": [
      "obj-124",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-124",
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
      "obj-79",
      0
     ],
     "destination": [
      "obj-125",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-125",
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
      "obj-83",
      0
     ],
     "destination": [
      "obj-126",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-126",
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
      "obj-86",
      0
     ],
     "destination": [
      "obj-127",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-127",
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
    "name": "ssl_map.js",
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