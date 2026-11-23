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
   299.0,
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
  "devicewidth": 299.0,
  "description": "ClassicStrip-style panel for Slate Digital's VM FG-401 VST3 (hosted by vst3host~), with gain-reduction meter",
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
     "text": "vst3host~ \"/Library/Audio/Plug-Ins/VST3/Slate Digital/VM FG-401.vst3\" @grinterval 30",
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
     "varname": "fg401host",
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
     "text": "pattr fg401state @bindto fg401host",
     "varname": "fg401state",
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
       "parameter_longname": "FG-401 State",
       "parameter_shortname": "FG-401 State",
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
     "text": "js fg401_map.js",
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
      299,
      169
     ],
     "presentation": 1,
     "presentation_rect": [
      0,
      0,
      299,
      169
     ],
     "bgcolor": [
      0.8156862745098039,
      0.11764705882352941,
      0.11764705882352941,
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
      0.7372549019607844,
      0.10196078431372549,
      0.10196078431372549,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.5568627450980392,
      0.07058823529411765,
      0.07058823529411765,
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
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
      0.7372549019607844,
      0.10196078431372549,
      0.10196078431372549,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.5568627450980392,
      0.07058823529411765,
      0.07058823529411765,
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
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
      119,
      165
     ],
     "presentation": 1,
     "presentation_rect": [
      177,
      2,
      119,
      165
     ],
     "bgcolor": [
      0.7372549019607844,
      0.10196078431372549,
      0.10196078431372549,
      1.0
     ],
     "rounded": 6,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.5568627450980392,
      0.07058823529411765,
      0.07058823529411765,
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
      177,
      603,
      119,
      12
     ],
     "presentation": 1,
     "presentation_rect": [
      177,
      3,
      119,
      12
     ],
     "fontsize": 8.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-16"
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Threshold",
       "parameter_shortname": "Thresh",
       "parameter_type": 0,
       "parameter_mmin": -60.0,
       "parameter_mmax": 0.0,
       "parameter_initial": [
        0.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4,
       "parameter_exponent": 1.0
      }
     },
     "id": "obj-17"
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
      0.9490196078431372,
      0.796078431372549,
      0.7137254901960784,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-18"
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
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
     "id": "obj-19"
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-20"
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Attack",
       "parameter_shortname": "Attack",
       "parameter_type": 2,
       "parameter_mmin": 0,
       "parameter_mmax": 5,
       "parameter_initial": [
        4
       ],
       "parameter_initial_enable": 1,
       "parameter_exponent": 1.0,
       "parameter_enum": [
        "1",
        "2",
        "3",
        "4",
        "5",
        "6"
       ]
      }
     },
     "id": "obj-21"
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-22"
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Release",
       "parameter_shortname": "Release",
       "parameter_type": 2,
       "parameter_mmin": 0,
       "parameter_mmax": 5,
       "parameter_initial": [
        1
       ],
       "parameter_initial_enable": 1,
       "parameter_exponent": 1.0,
       "parameter_enum": [
        "1",
        "2",
        "3",
        "4",
        "5",
        "6"
       ]
      }
     },
     "id": "obj-23"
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
      0.9490196078431372,
      0.796078431372549,
      0.7137254901960784,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-24"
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Ratio",
       "parameter_shortname": "Ratio",
       "parameter_type": 2,
       "parameter_mmin": 0,
       "parameter_mmax": 10,
       "parameter_initial": [
        2
       ],
       "parameter_initial_enable": 1,
       "parameter_exponent": 1.0,
       "parameter_enum": [
        "1:1",
        "1.5:1",
        "2:1",
        "2.5:1",
        "3:1",
        "3.5:1",
        "4:1",
        "5:1",
        "6:1",
        "8:1",
        "10:1"
       ]
      }
     },
     "id": "obj-25"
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
      0.9490196078431372,
      0.796078431372549,
      0.7137254901960784,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-26"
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
      0.11372549019607843,
      0.11372549019607843,
      0.12156862745098039,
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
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
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "Xfmr",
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
     "text": "XFMR",
     "texton": "XFMR",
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
       "parameter_longname": "Transformer",
       "parameter_shortname": "Transformer",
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
     "id": "obj-28"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "varname": "Circuit",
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
     "text": "CIRC 1",
     "texton": "CIRC 2",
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
       "parameter_longname": "Circuit",
       "parameter_shortname": "Circuit",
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
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "MAKEUP",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      177,
      615,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      177,
      15,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-30"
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
      185,
      426,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      185,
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
      0.85
     ],
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "Make-Up Gain",
       "parameter_shortname": "Makeup",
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
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "OUT dB",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      177,
      672,
      56,
      11
     ],
     "presentation": 1,
     "presentation_rect": [
      177,
      72,
      56,
      11
     ],
     "fontsize": 7.5,
     "fontname": "Arial",
     "textcolor": [
      0.9490196078431372,
      0.796078431372549,
      0.7137254901960784,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-32"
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
      185,
      483,
      40,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      185,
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
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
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
     "id": "obj-33"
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
      231,
      16,
      34,
      148
     ],
     "id": "obj-34"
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
      273,
      18,
      8,
      144
     ],
     "id": "obj-35"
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
      283,
      18,
      8,
      144
     ],
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "L R",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      267,
      750,
      30,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      267,
      150,
      30,
      10
     ],
     "fontsize": 6.5,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9490196078431372,
      0.796078431372549,
      0.7137254901960784,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-37"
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
      183,
      530,
      44,
      15
     ],
     "presentation": 1,
     "presentation_rect": [
      183,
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
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "FG-401",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      179,
      748,
      52,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      179,
      148,
      52,
      10
     ],
     "fontsize": 7.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9647058823529412,
      0.9176470588235294,
      0.8235294117647058,
      1.0
     ],
     "textjustification": 1,
     "varname": "status",
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "wrapper",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      179,
      757,
      52,
      10
     ],
     "presentation": 1,
     "presentation_rect": [
      179,
      157,
      52,
      10
     ],
     "fontsize": 6.5,
     "fontname": "Arial",
     "textcolor": [
      0.9490196078431372,
      0.796078431372549,
      0.7137254901960784,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-40"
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
     "id": "obj-41"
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
     "id": "obj-42"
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
     "id": "obj-43"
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
     "id": "obj-44"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "ink 0.9647 0.9176 0.8235",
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
     "id": "obj-45"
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
     "id": "obj-46"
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
     "id": "obj-47"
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
     "id": "obj-48"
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
     "id": "obj-49"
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
     "id": "obj-50"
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
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Xfmr",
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
     "id": "obj-52"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend Circuit",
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
     "id": "obj-53"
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
      1100,
      780,
      150,
      22
     ],
     "id": "obj-54"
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
      1270,
      780,
      150,
      22
     ],
     "id": "obj-55"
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
      "obj-34",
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
      "obj-34",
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
      "obj-35",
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
      "obj-36",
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
      "obj-2",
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
      "obj-34",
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
      "obj-45",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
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
      "obj-17",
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
      "obj-28",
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
      "obj-29",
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
      "obj-31",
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
      "obj-33",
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
    "name": "fg401_map.js",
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