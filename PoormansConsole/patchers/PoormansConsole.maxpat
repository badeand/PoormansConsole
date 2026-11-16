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
   1200,
   800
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
  "description": "Console window for all channel strips in the Live Set (SSL4KGStrip, ...)",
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
     "text": "plugout~",
     "numinlets": 2,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      40,
      80,
      60,
      22
     ],
     "id": "obj-2"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p PoormansConsole",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      240,
      260,
      130,
      22
     ],
     "varname": "consolewin",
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
       120,
       120,
       720,
       520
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
      "toolbarvisible": 0,
      "lefttoolbarpinned": 0,
      "toptoolbarpinned": 0,
      "righttoolbarpinned": 0,
      "bottomtoolbarpinned": 0,
      "toolbars_unpinned_last_save": 0,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "assistshowspatchername": 0,
      "boxes": [
       {
        "box": {
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          20,
          720,
          30,
          30
         ],
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r pmc_meter",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          80,
          720,
          80,
          22
         ],
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "jsui",
         "filename": "pmc_console.js",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "parameter_enable": 0,
         "border": 0,
         "varname": "console",
         "patching_rect": [
          0,
          0,
          600,
          400
         ],
         "presentation": 1,
         "presentation_rect": [
          0,
          0,
          600,
          400
         ],
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          780,
          30,
          30
         ],
         "id": "obj-4"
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
          "obj-3",
          0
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
          "obj-3",
          0
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       }
      ],
      "bgcolor": [
       0.11764705882352941,
       0.12549019607843137,
       0.13725490196078433,
       1.0
      ],
      "editing_bgcolor": [
       0.11764705882352941,
       0.12549019607843137,
       0.13725490196078433,
       1.0
      ]
     },
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "tags": ""
     },
     "id": "obj-3"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pcontrol",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      240,
      220,
      70,
      22
     ],
     "id": "obj-4"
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
      400,
      140,
      100,
      22
     ],
     "id": "obj-5"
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
      400,
      180,
      50,
      22
     ],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      600,
      400,
      170,
      169
     ],
     "presentation": 1,
     "presentation_rect": [
      0,
      0,
      170,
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
     "id": "obj-7"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "patching_rect": [
      604,
      404,
      162,
      161
     ],
     "presentation": 1,
     "presentation_rect": [
      4,
      4,
      162,
      161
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
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "POORMANS",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      604,
      614,
      162,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      4,
      14,
      162,
      16
     ],
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-9"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "CONSOLE",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      604,
      630,
      162,
      16
     ],
     "presentation": 1,
     "presentation_rect": [
      4,
      30,
      162,
      16
     ],
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 0,
     "parameter_enable": 0,
     "varname": "open console",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      40,
      300,
      130,
      26
     ],
     "presentation": 1,
     "presentation_rect": [
      20,
      62,
      130,
      26
     ],
     "text": "OPEN CONSOLE",
     "texton": "OPEN CONSOLE",
     "fontname": "Arial Bold",
     "fontsize": 9.0,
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
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textoncolor": [
      0.06666666666666667,
      0.06666666666666667,
      0.06666666666666667,
      1.0
     ],
     "activetextcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "activetextoncolor": [
      0.06666666666666667,
      0.06666666666666667,
      0.06666666666666667,
      1.0
     ],
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "live.text",
     "mode": 0,
     "parameter_enable": 0,
     "varname": "rescan",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      40,
      340,
      80,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      45,
      98,
      80,
      18
     ],
     "text": "RESCAN",
     "texton": "RESCAN",
     "fontname": "Arial Bold",
     "fontsize": 9.0,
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
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textoncolor": [
      0.06666666666666667,
      0.06666666666666667,
      0.06666666666666667,
      1.0
     ],
     "activetextcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "activetextoncolor": [
      0.06666666666666667,
      0.06666666666666667,
      0.06666666666666667,
      1.0
     ],
     "id": "obj-12"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "-",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      604,
      730,
      162,
      14
     ],
     "presentation": 1,
     "presentation_rect": [
      4,
      130,
      162,
      14
     ],
     "fontsize": 9.0,
     "fontname": "Arial",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "varname": "status",
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      40,
      380,
      50,
      22
     ],
     "id": "obj-14"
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
      40,
      420,
      50,
      22
     ],
     "id": "obj-15"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "fit",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      100,
      420,
      50,
      22
     ],
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "deferlow",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      100,
      450,
      60,
      22
     ],
     "id": "obj-17"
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
      160,
      380,
      40,
      22
     ],
     "id": "obj-18"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "scan",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      160,
      420,
      50,
      22
     ],
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "mira.frame",
     "patching_rect": [
      1300,
      40,
      1024,
      768
     ],
     "presentation": 1,
     "presentation_rect": [
      210,
      0,
      1024,
      768
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "tabname": "Poormans Console",
     "taborder": 0,
     "draw_tab_name": 1,
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1300,
      40,
      1024,
      768
     ],
     "presentation": 1,
     "presentation_rect": [
      210,
      0,
      1024,
      768
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.11764705882352941,
      0.12549019607843137,
      0.13725490196078433,
      1.0
     ],
     "rounded": 0,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-21"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1316,
      48,
      640,
      30
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      8,
      640,
      30
     ],
     "varname": "mr_title",
     "text": "Poormans Console",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 22.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 0,
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1316,
      80,
      640,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      40,
      640,
      22
     ],
     "varname": "mr_dev",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 14.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 0,
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1316,
      112,
      216,
      152
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      72,
      216,
      152
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-24"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1316,
      118,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      78,
      108,
      20
     ],
     "varname": "mr_kl0",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1330,
      140,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      240,
      100,
      80,
      80
     ],
     "varname": "mr_kd0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1330,
      224,
      110,
      22
     ],
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1316,
      228,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      188,
      108,
      20
     ],
     "varname": "mr_kv0",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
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
     "maxclass": "comment",
     "patching_rect": [
      1424,
      118,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      334,
      78,
      108,
      20
     ],
     "varname": "mr_kl1",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1438,
      140,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      348,
      100,
      80,
      80
     ],
     "varname": "mr_kd1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1438,
      224,
      110,
      22
     ],
     "id": "obj-31"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1424,
      228,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      334,
      188,
      108,
      20
     ],
     "varname": "mr_kv1",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1316,
      272,
      216,
      152
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      232,
      216,
      152
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1316,
      278,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      238,
      108,
      20
     ],
     "varname": "mr_kl2",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1330,
      300,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      240,
      260,
      80,
      80
     ],
     "varname": "mr_kd2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1330,
      384,
      110,
      22
     ],
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1316,
      388,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      348,
      108,
      20
     ],
     "varname": "mr_kv2",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-37"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1424,
      278,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      334,
      238,
      108,
      20
     ],
     "varname": "mr_kl3",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1438,
      300,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      348,
      260,
      80,
      80
     ],
     "varname": "mr_kd3",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 3",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1438,
      384,
      110,
      22
     ],
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1424,
      388,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      334,
      348,
      108,
      20
     ],
     "varname": "mr_kv3",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1316,
      432,
      216,
      152
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      392,
      216,
      152
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1316,
      438,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      398,
      108,
      20
     ],
     "varname": "mr_kl4",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-43"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1330,
      460,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      240,
      420,
      80,
      80
     ],
     "varname": "mr_kd4",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-44"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 4",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1330,
      544,
      110,
      22
     ],
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1316,
      548,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      508,
      108,
      20
     ],
     "varname": "mr_kv4",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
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
     "maxclass": "comment",
     "patching_rect": [
      1424,
      438,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      334,
      398,
      108,
      20
     ],
     "varname": "mr_kl5",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-47"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1438,
      460,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      348,
      420,
      80,
      80
     ],
     "varname": "mr_kd5",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 5",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1438,
      544,
      110,
      22
     ],
     "id": "obj-49"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1424,
      548,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      334,
      508,
      108,
      20
     ],
     "varname": "mr_kv5",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1544,
      112,
      216,
      152
     ],
     "presentation": 1,
     "presentation_rect": [
      454,
      72,
      216,
      152
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1544,
      118,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      454,
      78,
      108,
      20
     ],
     "varname": "mr_kl6",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-52"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1558,
      140,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      468,
      100,
      80,
      80
     ],
     "varname": "mr_kd6",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-53"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 6",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1558,
      224,
      110,
      22
     ],
     "id": "obj-54"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1544,
      228,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      454,
      188,
      108,
      20
     ],
     "varname": "mr_kv6",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1652,
      118,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      562,
      78,
      108,
      20
     ],
     "varname": "mr_kl7",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1666,
      140,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      576,
      100,
      80,
      80
     ],
     "varname": "mr_kd7",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-57"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 7",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1666,
      224,
      110,
      22
     ],
     "id": "obj-58"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1652,
      228,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      562,
      188,
      108,
      20
     ],
     "varname": "mr_kv7",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-59"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1544,
      272,
      216,
      152
     ],
     "presentation": 1,
     "presentation_rect": [
      454,
      232,
      216,
      152
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-60"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1544,
      278,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      454,
      238,
      108,
      20
     ],
     "varname": "mr_kl8",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-61"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1558,
      300,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      468,
      260,
      80,
      80
     ],
     "varname": "mr_kd8",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-62"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 8",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1558,
      384,
      110,
      22
     ],
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1544,
      388,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      454,
      348,
      108,
      20
     ],
     "varname": "mr_kv8",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-64"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1652,
      278,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      562,
      238,
      108,
      20
     ],
     "varname": "mr_kl9",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-65"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1666,
      300,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      576,
      260,
      80,
      80
     ],
     "varname": "mr_kd9",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-66"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 9",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1666,
      384,
      110,
      22
     ],
     "id": "obj-67"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1652,
      388,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      562,
      348,
      108,
      20
     ],
     "varname": "mr_kv9",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1544,
      432,
      216,
      152
     ],
     "presentation": 1,
     "presentation_rect": [
      454,
      392,
      216,
      152
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-69"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1544,
      438,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      454,
      398,
      108,
      20
     ],
     "varname": "mr_kl10",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-70"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1558,
      460,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      468,
      420,
      80,
      80
     ],
     "varname": "mr_kd10",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 10",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1558,
      544,
      110,
      22
     ],
     "id": "obj-72"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1544,
      548,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      454,
      508,
      108,
      20
     ],
     "varname": "mr_kv10",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-73"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1652,
      438,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      562,
      398,
      108,
      20
     ],
     "varname": "mr_kl11",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-74"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1666,
      460,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      576,
      420,
      80,
      80
     ],
     "varname": "mr_kd11",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-75"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 11",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1666,
      544,
      110,
      22
     ],
     "id": "obj-76"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1652,
      548,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      562,
      508,
      108,
      20
     ],
     "varname": "mr_kv11",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-77"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1772,
      112,
      216,
      152
     ],
     "presentation": 1,
     "presentation_rect": [
      682,
      72,
      216,
      152
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-78"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1772,
      118,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      682,
      78,
      108,
      20
     ],
     "varname": "mr_kl12",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-79"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1786,
      140,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      696,
      100,
      80,
      80
     ],
     "varname": "mr_kd12",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-80"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 12",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1786,
      224,
      110,
      22
     ],
     "id": "obj-81"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1772,
      228,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      682,
      188,
      108,
      20
     ],
     "varname": "mr_kv12",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-82"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1880,
      118,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      790,
      78,
      108,
      20
     ],
     "varname": "mr_kl13",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-83"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1894,
      140,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      804,
      100,
      80,
      80
     ],
     "varname": "mr_kd13",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-84"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 13",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1894,
      224,
      110,
      22
     ],
     "id": "obj-85"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1880,
      228,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      790,
      188,
      108,
      20
     ],
     "varname": "mr_kv13",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-86"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1772,
      272,
      216,
      152
     ],
     "presentation": 1,
     "presentation_rect": [
      682,
      232,
      216,
      152
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-87"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1772,
      278,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      682,
      238,
      108,
      20
     ],
     "varname": "mr_kl14",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-88"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1786,
      300,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      696,
      260,
      80,
      80
     ],
     "varname": "mr_kd14",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-89"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 14",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1786,
      384,
      110,
      22
     ],
     "id": "obj-90"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1772,
      388,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      682,
      348,
      108,
      20
     ],
     "varname": "mr_kv14",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-91"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1880,
      278,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      790,
      238,
      108,
      20
     ],
     "varname": "mr_kl15",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-92"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1894,
      300,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      804,
      260,
      80,
      80
     ],
     "varname": "mr_kd15",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-93"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 15",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1894,
      384,
      110,
      22
     ],
     "id": "obj-94"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1880,
      388,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      790,
      348,
      108,
      20
     ],
     "varname": "mr_kv15",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-95"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1772,
      432,
      216,
      152
     ],
     "presentation": 1,
     "presentation_rect": [
      682,
      392,
      216,
      152
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-96"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1772,
      438,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      682,
      398,
      108,
      20
     ],
     "varname": "mr_kl16",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-97"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1786,
      460,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      696,
      420,
      80,
      80
     ],
     "varname": "mr_kd16",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-98"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 16",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1786,
      544,
      110,
      22
     ],
     "id": "obj-99"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1772,
      548,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      682,
      508,
      108,
      20
     ],
     "varname": "mr_kv16",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-100"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1880,
      438,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      790,
      398,
      108,
      20
     ],
     "varname": "mr_kl17",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-101"
    }
   },
   {
    "box": {
     "maxclass": "dial",
     "patching_rect": [
      1894,
      460,
      80,
      80
     ],
     "presentation": 1,
     "presentation_rect": [
      804,
      420,
      80,
      80
     ],
     "varname": "mr_kd17",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "needlecolor": [
      0.9411764705882353,
      0.9333333333333333,
      0.9019607843137255,
      1.0
     ],
     "outlinecolor": [
      0.35294117647058826,
      0.37254901960784315,
      0.4,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "vtracking": 1,
     "id": "obj-102"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote k 17",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1894,
      544,
      110,
      22
     ],
     "id": "obj-103"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1880,
      548,
      108,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      790,
      508,
      108,
      20
     ],
     "varname": "mr_kv17",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-104"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      1316,
      608,
      672,
      96
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      568,
      672,
      96
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-105"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "patching_rect": [
      1336,
      620,
      44,
      44
     ],
     "presentation": 1,
     "presentation_rect": [
      246,
      580,
      44,
      44
     ],
     "varname": "mr_bt0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "checkedcolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "uncheckedcolor": [
      0.22745098039215686,
      0.23921568627450981,
      0.2549019607843137,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "id": "obj-106"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote b 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1336,
      668,
      110,
      22
     ],
     "id": "obj-107"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1316,
      670,
      84,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      630,
      84,
      20
     ],
     "varname": "mr_bl0",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-108"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "patching_rect": [
      1420,
      620,
      44,
      44
     ],
     "presentation": 1,
     "presentation_rect": [
      330,
      580,
      44,
      44
     ],
     "varname": "mr_bt1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "checkedcolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "uncheckedcolor": [
      0.22745098039215686,
      0.23921568627450981,
      0.2549019607843137,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "id": "obj-109"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote b 1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1420,
      668,
      110,
      22
     ],
     "id": "obj-110"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1400,
      670,
      84,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      310,
      630,
      84,
      20
     ],
     "varname": "mr_bl1",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-111"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "patching_rect": [
      1504,
      620,
      44,
      44
     ],
     "presentation": 1,
     "presentation_rect": [
      414,
      580,
      44,
      44
     ],
     "varname": "mr_bt2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "checkedcolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "uncheckedcolor": [
      0.22745098039215686,
      0.23921568627450981,
      0.2549019607843137,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "id": "obj-112"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote b 2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1504,
      668,
      110,
      22
     ],
     "id": "obj-113"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1484,
      670,
      84,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      394,
      630,
      84,
      20
     ],
     "varname": "mr_bl2",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-114"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "patching_rect": [
      1588,
      620,
      44,
      44
     ],
     "presentation": 1,
     "presentation_rect": [
      498,
      580,
      44,
      44
     ],
     "varname": "mr_bt3",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "checkedcolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "uncheckedcolor": [
      0.22745098039215686,
      0.23921568627450981,
      0.2549019607843137,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "id": "obj-115"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote b 3",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1588,
      668,
      110,
      22
     ],
     "id": "obj-116"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1568,
      670,
      84,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      478,
      630,
      84,
      20
     ],
     "varname": "mr_bl3",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-117"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "patching_rect": [
      1672,
      620,
      44,
      44
     ],
     "presentation": 1,
     "presentation_rect": [
      582,
      580,
      44,
      44
     ],
     "varname": "mr_bt4",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "checkedcolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "uncheckedcolor": [
      0.22745098039215686,
      0.23921568627450981,
      0.2549019607843137,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "id": "obj-118"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote b 4",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1672,
      668,
      110,
      22
     ],
     "id": "obj-119"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1652,
      670,
      84,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      562,
      630,
      84,
      20
     ],
     "varname": "mr_bl4",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-120"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "patching_rect": [
      1756,
      620,
      44,
      44
     ],
     "presentation": 1,
     "presentation_rect": [
      666,
      580,
      44,
      44
     ],
     "varname": "mr_bt5",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "checkedcolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "uncheckedcolor": [
      0.22745098039215686,
      0.23921568627450981,
      0.2549019607843137,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "id": "obj-121"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote b 5",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1756,
      668,
      110,
      22
     ],
     "id": "obj-122"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1736,
      670,
      84,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      646,
      630,
      84,
      20
     ],
     "varname": "mr_bl5",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-123"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "patching_rect": [
      1840,
      620,
      44,
      44
     ],
     "presentation": 1,
     "presentation_rect": [
      750,
      580,
      44,
      44
     ],
     "varname": "mr_bt6",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "checkedcolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "uncheckedcolor": [
      0.22745098039215686,
      0.23921568627450981,
      0.2549019607843137,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "id": "obj-124"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote b 6",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1840,
      668,
      110,
      22
     ],
     "id": "obj-125"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1820,
      670,
      84,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      730,
      630,
      84,
      20
     ],
     "varname": "mr_bl6",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-126"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "patching_rect": [
      1924,
      620,
      44,
      44
     ],
     "presentation": 1,
     "presentation_rect": [
      834,
      580,
      44,
      44
     ],
     "varname": "mr_bt7",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "checkedcolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "uncheckedcolor": [
      0.22745098039215686,
      0.23921568627450981,
      0.2549019607843137,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "id": "obj-127"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote b 7",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1924,
      668,
      110,
      22
     ],
     "id": "obj-128"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      1904,
      670,
      84,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      814,
      630,
      84,
      20
     ],
     "varname": "mr_bl7",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-129"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "patching_rect": [
      2012,
      112,
      296,
      592
     ],
     "presentation": 1,
     "presentation_rect": [
      922,
      72,
      296,
      592
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "background": 1,
     "bgcolor": [
      0.20784313725490197,
      0.2235294117647059,
      0.23921568627450981,
      1.0
     ],
     "rounded": 8,
     "mode": 0,
     "ignoreclick": 1,
     "border": 1,
     "bordercolor": [
      0.2901960784313726,
      0.30980392156862746,
      0.3333333333333333,
      1.0
     ],
     "id": "obj-130"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      2020,
      118,
      40,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      930,
      78,
      40,
      20
     ],
     "varname": "mr_grl",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 0,
     "id": "obj-131"
    }
   },
   {
    "box": {
     "maxclass": "slider",
     "patching_rect": [
      2020,
      142,
      280,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      930,
      102,
      280,
      20
     ],
     "varname": "mr_gr",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "size": 1001.0,
     "ignoreclick": 1,
     "parameter_enable": 0,
     "knobcolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "elementcolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "bgcolor": [
      0.050980392156862744,
      0.054901960784313725,
      0.058823529411764705,
      1.0
     ],
     "id": "obj-132"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      2060,
      118,
      240,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      970,
      78,
      240,
      20
     ],
     "varname": "mr_grv",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 2,
     "id": "obj-133"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      2020,
      176,
      280,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      930,
      136,
      280,
      20
     ],
     "varname": "mr_mix",
     "text": "MIX",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 13.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-134"
    }
   },
   {
    "box": {
     "maxclass": "slider",
     "patching_rect": [
      2024,
      204,
      12,
      460
     ],
     "presentation": 1,
     "presentation_rect": [
      934,
      164,
      12,
      460
     ],
     "varname": "mr_vu0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "size": 1001.0,
     "ignoreclick": 1,
     "parameter_enable": 0,
     "knobcolor": [
      0.23529411764705882,
      0.8117647058823529,
      0.37254901960784315,
      1.0
     ],
     "elementcolor": [
      0.23529411764705882,
      0.8117647058823529,
      0.37254901960784315,
      1.0
     ],
     "bgcolor": [
      0.050980392156862744,
      0.054901960784313725,
      0.058823529411764705,
      1.0
     ],
     "id": "obj-135"
    }
   },
   {
    "box": {
     "maxclass": "slider",
     "patching_rect": [
      2040,
      204,
      12,
      460
     ],
     "presentation": 1,
     "presentation_rect": [
      950,
      164,
      12,
      460
     ],
     "varname": "mr_vu1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "size": 1001.0,
     "ignoreclick": 1,
     "parameter_enable": 0,
     "knobcolor": [
      0.23529411764705882,
      0.8117647058823529,
      0.37254901960784315,
      1.0
     ],
     "elementcolor": [
      0.23529411764705882,
      0.8117647058823529,
      0.37254901960784315,
      1.0
     ],
     "bgcolor": [
      0.050980392156862744,
      0.054901960784313725,
      0.058823529411764705,
      1.0
     ],
     "id": "obj-136"
    }
   },
   {
    "box": {
     "maxclass": "slider",
     "patching_rect": [
      2068,
      204,
      56,
      460
     ],
     "presentation": 1,
     "presentation_rect": [
      978,
      164,
      56,
      460
     ],
     "varname": "mr_vol",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "parameter_enable": 0,
     "size": 1001.0,
     "knobcolor": [
      0.8509803921568627,
      0.8431372549019608,
      0.8117647058823529,
      1.0
     ],
     "bgcolor": [
      0.023529411764705882,
      0.023529411764705882,
      0.027450980392156862,
      1.0
     ],
     "id": "obj-137"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote vol 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2068,
      668,
      110,
      22
     ],
     "id": "obj-138"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      2048,
      672,
      96,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      958,
      632,
      96,
      20
     ],
     "varname": "mr_volv",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.6627450980392157,
      0.6588235294117647,
      0.6352941176470588,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-139"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "patching_rect": [
      2236,
      204,
      56,
      56
     ],
     "presentation": 1,
     "presentation_rect": [
      1146,
      164,
      56,
      56
     ],
     "varname": "mr_solo",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "checkedcolor": [
      0.9098039215686274,
      0.6588235294117647,
      0.11764705882352941,
      1.0
     ],
     "uncheckedcolor": [
      0.22745098039215686,
      0.23921568627450981,
      0.2549019607843137,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "id": "obj-140"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote solo 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2236,
      264,
      110,
      22
     ],
     "id": "obj-141"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      2224,
      264,
      80,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      1134,
      224,
      80,
      20
     ],
     "varname": "mr_solol",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-142"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "patching_rect": [
      2236,
      304,
      56,
      56
     ],
     "presentation": 1,
     "presentation_rect": [
      1146,
      264,
      56,
      56
     ],
     "varname": "mr_mute",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "checkedcolor": [
      0.8784313725490196,
      0.21176470588235294,
      0.17254901960784313,
      1.0
     ],
     "uncheckedcolor": [
      0.22745098039215686,
      0.23921568627450981,
      0.2549019607843137,
      1.0
     ],
     "bgcolor": [
      0.06666666666666667,
      0.07058823529411765,
      0.0784313725490196,
      1.0
     ],
     "id": "obj-143"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend remote mute 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2236,
      364,
      110,
      22
     ],
     "id": "obj-144"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "patching_rect": [
      2224,
      364,
      80,
      20
     ],
     "presentation": 1,
     "presentation_rect": [
      1134,
      324,
      80,
      20
     ],
     "varname": "mr_mutel",
     "text": " ",
     "numinlets": 1,
     "numoutlets": 0,
     "fontsize": 12.0,
     "fontname": "Arial Bold",
     "textcolor": [
      0.9098039215686274,
      0.9019607843137255,
      0.8745098039215686,
      1.0
     ],
     "textjustification": 1,
     "id": "obj-145"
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
      "obj-4",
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
      "obj-5",
      0
     ],
     "destination": [
      "obj-6",
      0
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
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      0
     ],
     "destination": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-14",
      1
     ],
     "destination": [
      "obj-15",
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
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      0
     ],
     "destination": [
      "obj-4",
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
      "obj-17",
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
      "obj-3",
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
      "obj-18",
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
      "obj-19",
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
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      0
     ],
     "destination": [
      "obj-13",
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
      "obj-27",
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
      "obj-3",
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
      "obj-31",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      0
     ],
     "destination": [
      "obj-67",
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
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-71",
      0
     ],
     "destination": [
      "obj-72",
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
      "obj-3",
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
      "obj-76",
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
      "obj-3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-80",
      0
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
      "obj-81",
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
      "obj-84",
      0
     ],
     "destination": [
      "obj-85",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-85",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-3",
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
      "obj-128",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-128",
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
      "obj-137",
      0
     ],
     "destination": [
      "obj-138",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-138",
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
      "obj-140",
      0
     ],
     "destination": [
      "obj-141",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-141",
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
      "obj-143",
      0
     ],
     "destination": [
      "obj-144",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-144",
      0
     ],
     "destination": [
      "obj-3",
      0
     ]
    }
   }
  ],
  "openrect": [
   0.0,
   0.0,
   170.0,
   169.0
  ],
  "devicewidth": 170.0,
  "dependency_cache": [
   {
    "name": "pmc_console.js",
    "bootpath": ".",
    "type": "TEXT",
    "implicit": 1
   }
  ],
  "autosave": 0
 }
}