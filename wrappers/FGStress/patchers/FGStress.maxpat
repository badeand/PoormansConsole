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
   366.0,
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
  "devicewidth": 366.0,
  "description": "ClassicStrip-style panel for Slate Digital's VM FG-Stress VST3 (hosted by vst3host~), with gain-reduction meter",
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
     "text": "vst3host~ \"/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-Stress.vst3\" @grinterval 30",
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
      460,
      22
     ],
     "varname": "fghost",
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
     "text": "pattr fgstate @bindto fghost",
     "varname": "fgstate",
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
       "parameter_longname": "FG State",
       "parameter_shortname": "FG State",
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
     "text": "js fgstress_map.js",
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
      366,
      169
     ],
     "presentation": 1,
     "presentation_rect": [
      0,
      0,
      366,
      169
     ],
     "bgcolor": [
      0.16862745098039217,
      0.1803921568627451,
      0.19215686274509805,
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
      64,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      3,
      2,
      64,
      165
     ],
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-10"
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
      64,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      3,
      3,
      64,
      12
     ],
     "fontsize": 8.5,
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
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      70,
      602,
      104,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      70,
      2,
      104,
      165
     ],
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "COMPRESSOR",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      70,
      603,
      104,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      70,
      3,
      104,
      12
     ],
     "fontsize": 8.5,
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
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      177,
      602,
      64,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      177,
      2,
      64,
      165
     ],
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "AUDIO",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      177,
      603,
      64,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      177,
      3,
      64,
      12
     ],
     "fontsize": 8.5,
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
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      244,
      602,
      119,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      244,
      2,
      119,
      165
     ],
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OUTPUT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      244,
      603,
      119,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      244,
      3,
      119,
      12
     ],
     "fontsize": 8.5,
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
     "maxclass": "comment",
     "text": "INPUT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      7,
      615,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      7,
      15,
      56,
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
     "id": "obj-18"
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
      15,
      426,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      15,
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
      0.11372549019607843,
      0.11372549019607843,
      0.12156862745098039,
      1.0
     ],
     "dialcolor": [
      0.7019607843137254,
      0.37254901960784315,
      0.0784313725490196,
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
       "parameter_longname": "Input",
       "parameter_shortname": "Input",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 10.5,
       "parameter_initial": [
        5.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 1,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "IN dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      7,
      672,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      7,
      72,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-20"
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
      15,
      483,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      15,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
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
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "ATTACK",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      70,
      615,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      70,
      15,
      56,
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
     "id": "obj-22"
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
      78,
      426,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      78,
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
      0.5568627450980392,
      0.8784313725490196,
      0.3607843137254902,
      1.0
     ],
     "activeneedlecolor": [
      0.12156862745098039,
      0.35294117647058826,
      0.0392156862745098,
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
       "parameter_longname": "Attack",
       "parameter_shortname": "Attack",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 10.5,
       "parameter_initial": [
        5.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 1,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-23"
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
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-24"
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
       "parameter_longname": "Release",
       "parameter_shortname": "Release",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 10.5,
       "parameter_initial": [
        5.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 1,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RATIO",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      70,
      672,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      70,
      72,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-26"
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
      78,
      483,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      78,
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
       "parameter_longname": "Ratio",
       "parameter_shortname": "Ratio",
       "parameter_type": 2,
       "parameter_mmin": 0,
       "parameter_mmax": 7,
       "parameter_initial": [
        4
       ],
       "parameter_initial_enable": 1,
       "parameter_exponent": 1.0,
       "parameter_enum": [
        "1:1",
        "2:1",
        "3:1",
        "4:1",
        "6:1",
        "10:1 Opto",
        "20:1",
        "Nuke"
       ]
      }
     },
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MIX",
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
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-28"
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
      0.6039215686274509,
      0.611764705882353,
      0.6196078431372549,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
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
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "DetHP",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      74,
      530,
      46,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      74,
      130,
      46,
      15
     ],
     "text": "DET HP",
     "texton": "DET HP",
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
       "parameter_longname": "Detector HP",
       "parameter_shortname": "Detector HP",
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
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "DetPeak",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      124,
      530,
      46,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      124,
      130,
      46,
      15
     ],
     "text": "PEAK",
     "texton": "PEAK",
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
       "parameter_longname": "Detector Peak",
       "parameter_shortname": "Detector Peak",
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
     "varname": "DetLink",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      74,
      548,
      46,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      74,
      148,
      46,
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
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "DIST",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      181,
      615,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      181,
      15,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "live.dial",
     "varname": "Dist",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "float"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      189,
      426,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      189,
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
       "parameter_longname": "Distortion",
       "parameter_shortname": "Dist",
       "parameter_type": 2,
       "parameter_mmin": 0,
       "parameter_mmax": 2,
       "parameter_initial": [
        0
       ],
       "parameter_initial_enable": 1,
       "parameter_exponent": 1.0,
       "parameter_enum": [
        "Off",
        "Dist 2",
        "Dist 3"
       ]
      }
     },
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "AudioHP",
     "mode": 1,
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 1,
     "patching_rect": [
      181,
      530,
      56,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      181,
      130,
      56,
      15
     ],
     "text": "AUDIO HP",
     "texton": "AUDIO HP",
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
       "parameter_longname": "Audio HP",
       "parameter_shortname": "Audio HP",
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
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OUTPUT",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      244,
      615,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      244,
      15,
      56,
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
     "id": "obj-36"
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
      252,
      426,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      252,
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
      0.11372549019607843,
      0.11372549019607843,
      0.12156862745098039,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Output",
       "parameter_shortname": "Output",
       "parameter_type": 0,
       "parameter_mmin": 0.0,
       "parameter_mmax": 10.5,
       "parameter_initial": [
        6.5
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 1,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OUT dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      244,
      672,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      244,
      72,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-38"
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
      252,
      483,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      252,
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
      0.8784313725490196,
      0.8784313725490196,
      0.8588235294117647,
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
     "id": "obj-39"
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
      298,
      16,
      34,
      148
     ],
     "id": "obj-40"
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
      340,
      18,
      8,
      144
     ],
     "id": "obj-41"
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
      350,
      18,
      8,
      144
     ],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "L R",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      334,
      750,
      30,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      334,
      150,
      30,
      10
     ],
     "fontsize": 6.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-43"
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
      250,
      530,
      44,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      250,
      130,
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
     "id": "obj-44"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FG-Stress",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      246,
      748,
      52,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      246,
      148,
      52,
      10
     ],
     "fontsize": 7.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "varname": "status",
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "wrapper",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      246,
      757,
      52,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      246,
      157,
      52,
      10
     ],
     "fontsize": 6.5,
     "fontname": "Arial",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-46"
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
     "id": "obj-47"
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
     "id": "obj-48"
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
     "id": "obj-49"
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
     "id": "obj-50"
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
     "id": "obj-51"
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
     "id": "obj-53"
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
     "id": "obj-54"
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
     "id": "obj-55"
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
     "text": "prepend DetHP",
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
     "text": "prepend DetPeak",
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
     "text": "prepend DetLink",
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
     "text": "prepend Dist",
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
     "text": "prepend AudioHP",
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
     "text": "prepend Output",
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
      "obj-40",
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
      "obj-40",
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
      "obj-41",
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
      "obj-42",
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
      "obj-48",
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
      "obj-2",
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
      "obj-40",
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
      "obj-21",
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
      "obj-23",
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
      "obj-25",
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
      "obj-27",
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
      "obj-29",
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
      "obj-30",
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
      "obj-31",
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
      "obj-32",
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
      "obj-34",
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
      "obj-35",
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
      "obj-37",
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
      "obj-39",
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
    "name": "fgstress_map.js",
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