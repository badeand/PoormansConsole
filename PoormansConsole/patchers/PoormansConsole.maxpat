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
  "description": "Console window for all channel strips in the Live Set (SSL4KG, ...)",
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
      62,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      20,
      98,
      62,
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
     "maxclass": "live.text",
     "mode": 0,
     "parameter_enable": 0,
     "varname": "mira",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      40,
      500,
      62,
      18
     ],
     "presentation": 1,
     "presentation_rect": [
      88,
      98,
      62,
      18
     ],
     "text": "MIRA",
     "texton": "MIRA",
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
     "id": "obj-13"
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
     "id": "obj-14"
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
     "id": "obj-15"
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
     "id": "obj-16"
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
     "id": "obj-17"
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
     "id": "obj-18"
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
     "id": "obj-19"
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
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p PoormansRemote",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      400,
      500,
      130,
      22
     ],
     "varname": "miraremote",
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
       140,
       100,
       1164,
       868
      ],
      "bglocked": 0,
      "openinpresentation": 0,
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
          820,
          30,
          30
         ],
         "id": "obj-1"
        }
       },
       {
        "box": {
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20,
          1000,
          30,
          30
         ],
         "id": "obj-2"
        }
       },
       {
        "box": {
         "maxclass": "mira.frame",
         "patching_rect": [
          0,
          0,
          1024,
          768
         ],
         "presentation": 1,
         "presentation_rect": [
          0,
          0,
          1024,
          768
         ],
         "numinlets": 0,
         "numoutlets": 0,
         "background": 1,
         "ignoreclick": 1,
         "tabname": "Poormans Console",
         "taborder": 0,
         "draw_tab_name": 1,
         "id": "obj-3"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          16,
          8,
          640,
          30
         ],
         "presentation": 1,
         "presentation_rect": [
          16,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 0,
         "id": "obj-4"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          16,
          40,
          640,
          22
         ],
         "presentation": 1,
         "presentation_rect": [
          16,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 0,
         "id": "obj-5"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2016,
          78,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2016,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-6"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2030,
          100,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2030,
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
         "hidden": 1,
         "id": "obj-7"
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
          80,
          808,
          110,
          22
         ],
         "id": "obj-8"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2016,
          188,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2016,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-9"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2124,
          78,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2124,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-10"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2138,
          100,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2138,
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
         "hidden": 1,
         "id": "obj-11"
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
          200,
          808,
          110,
          22
         ],
         "id": "obj-12"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2124,
          188,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2124,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-13"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2016,
          238,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2016,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-14"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2030,
          260,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2030,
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
         "hidden": 1,
         "id": "obj-15"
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
          320,
          808,
          110,
          22
         ],
         "id": "obj-16"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2016,
          348,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2016,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-17"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2124,
          238,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2124,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-18"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2138,
          260,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2138,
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
         "hidden": 1,
         "id": "obj-19"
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
          440,
          808,
          110,
          22
         ],
         "id": "obj-20"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2124,
          348,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2124,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-21"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2016,
          398,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2016,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-22"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2030,
          420,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2030,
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
         "hidden": 1,
         "id": "obj-23"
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
          560,
          808,
          110,
          22
         ],
         "id": "obj-24"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2016,
          508,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2016,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-25"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2124,
          398,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2124,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-26"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2138,
          420,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2138,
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
         "hidden": 1,
         "id": "obj-27"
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
          680,
          808,
          110,
          22
         ],
         "id": "obj-28"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2124,
          508,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2124,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-29"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2244,
          78,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2244,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-30"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2258,
          100,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2258,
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
         "hidden": 1,
         "id": "obj-31"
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
          800,
          808,
          110,
          22
         ],
         "id": "obj-32"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2244,
          188,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2244,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-33"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2352,
          78,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2352,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-34"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2366,
          100,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2366,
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
         "hidden": 1,
         "id": "obj-35"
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
          920,
          808,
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
          2352,
          188,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2352,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-37"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2244,
          238,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2244,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-38"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2258,
          260,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2258,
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
         "hidden": 1,
         "id": "obj-39"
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
          80,
          838,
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
          2244,
          348,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2244,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-41"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2352,
          238,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2352,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-42"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2366,
          260,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2366,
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
         "hidden": 1,
         "id": "obj-43"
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
          200,
          838,
          110,
          22
         ],
         "id": "obj-44"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2352,
          348,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2352,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-45"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2244,
          398,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2244,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-46"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2258,
          420,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2258,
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
         "hidden": 1,
         "id": "obj-47"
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
          320,
          838,
          110,
          22
         ],
         "id": "obj-48"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2244,
          508,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2244,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-49"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2352,
          398,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2352,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-50"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2366,
          420,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2366,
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
         "hidden": 1,
         "id": "obj-51"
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
          440,
          838,
          110,
          22
         ],
         "id": "obj-52"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2352,
          508,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2352,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-53"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2472,
          78,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2472,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-54"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2486,
          100,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2486,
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
         "hidden": 1,
         "id": "obj-55"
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
          560,
          838,
          110,
          22
         ],
         "id": "obj-56"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2472,
          188,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2472,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-57"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2580,
          78,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2580,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-58"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2594,
          100,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2594,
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
         "hidden": 1,
         "id": "obj-59"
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
          680,
          838,
          110,
          22
         ],
         "id": "obj-60"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2580,
          188,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2580,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-61"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2472,
          238,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2472,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-62"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2486,
          260,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2486,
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
         "hidden": 1,
         "id": "obj-63"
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
          800,
          838,
          110,
          22
         ],
         "id": "obj-64"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2472,
          348,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2472,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-65"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2580,
          238,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2580,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-66"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2594,
          260,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2594,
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
         "hidden": 1,
         "id": "obj-67"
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
          920,
          838,
          110,
          22
         ],
         "id": "obj-68"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2580,
          348,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2580,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-69"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2472,
          398,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2472,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-70"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2486,
          420,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2486,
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
         "hidden": 1,
         "id": "obj-71"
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
          80,
          868,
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
          2472,
          508,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2472,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-73"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2580,
          398,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2580,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-74"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2594,
          420,
          80,
          80
         ],
         "presentation": 1,
         "presentation_rect": [
          2594,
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
         "hidden": 1,
         "id": "obj-75"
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
          200,
          868,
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
          2580,
          508,
          108,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2580,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-77"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "patching_rect": [
          2036,
          580,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2036,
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
         "hidden": 1,
         "id": "obj-78"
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
          320,
          868,
          110,
          22
         ],
         "id": "obj-79"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2016,
          630,
          84,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2016,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-80"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "patching_rect": [
          2120,
          580,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2120,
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
         "hidden": 1,
         "id": "obj-81"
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
          440,
          868,
          110,
          22
         ],
         "id": "obj-82"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2100,
          630,
          84,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2100,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-83"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "patching_rect": [
          2204,
          580,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2204,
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
         "hidden": 1,
         "id": "obj-84"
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
          560,
          868,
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
          2184,
          630,
          84,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2184,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-86"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "patching_rect": [
          2288,
          580,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2288,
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
         "hidden": 1,
         "id": "obj-87"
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
          680,
          868,
          110,
          22
         ],
         "id": "obj-88"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2268,
          630,
          84,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2268,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-89"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "patching_rect": [
          2372,
          580,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2372,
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
         "hidden": 1,
         "id": "obj-90"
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
          800,
          868,
          110,
          22
         ],
         "id": "obj-91"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2352,
          630,
          84,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2352,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-92"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "patching_rect": [
          2456,
          580,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2456,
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
         "hidden": 1,
         "id": "obj-93"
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
          920,
          868,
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
          2436,
          630,
          84,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2436,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-95"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "patching_rect": [
          2540,
          580,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2540,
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
         "hidden": 1,
         "id": "obj-96"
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
          80,
          898,
          110,
          22
         ],
         "id": "obj-97"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2520,
          630,
          84,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2520,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-98"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "patching_rect": [
          2624,
          580,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2624,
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
         "hidden": 1,
         "id": "obj-99"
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
          200,
          898,
          110,
          22
         ],
         "id": "obj-100"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2604,
          630,
          84,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2604,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-101"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2016,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2016,
          660,
          56,
          18
         ],
         "varname": "mr_sl0",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-102"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2022,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2022,
          678,
          44,
          44
         ],
         "varname": "mr_sd0",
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
         "hidden": 1,
         "id": "obj-103"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 0",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          320,
          898,
          110,
          22
         ],
         "id": "obj-104"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2016,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2016,
          722,
          56,
          18
         ],
         "varname": "mr_sv0",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-105"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2072,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2072,
          660,
          56,
          18
         ],
         "varname": "mr_sl1",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-106"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2078,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2078,
          678,
          44,
          44
         ],
         "varname": "mr_sd1",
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
         "hidden": 1,
         "id": "obj-107"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 1",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          440,
          898,
          110,
          22
         ],
         "id": "obj-108"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2072,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2072,
          722,
          56,
          18
         ],
         "varname": "mr_sv1",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-109"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2128,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2128,
          660,
          56,
          18
         ],
         "varname": "mr_sl2",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-110"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2134,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2134,
          678,
          44,
          44
         ],
         "varname": "mr_sd2",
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
         "hidden": 1,
         "id": "obj-111"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 2",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          560,
          898,
          110,
          22
         ],
         "id": "obj-112"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2128,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2128,
          722,
          56,
          18
         ],
         "varname": "mr_sv2",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-113"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2184,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2184,
          660,
          56,
          18
         ],
         "varname": "mr_sl3",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-114"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2190,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2190,
          678,
          44,
          44
         ],
         "varname": "mr_sd3",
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
         "hidden": 1,
         "id": "obj-115"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 3",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          680,
          898,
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
          2184,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2184,
          722,
          56,
          18
         ],
         "varname": "mr_sv3",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-117"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2240,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2240,
          660,
          56,
          18
         ],
         "varname": "mr_sl4",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-118"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2246,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2246,
          678,
          44,
          44
         ],
         "varname": "mr_sd4",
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
         "hidden": 1,
         "id": "obj-119"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 4",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          800,
          898,
          110,
          22
         ],
         "id": "obj-120"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2240,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2240,
          722,
          56,
          18
         ],
         "varname": "mr_sv4",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-121"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2296,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2296,
          660,
          56,
          18
         ],
         "varname": "mr_sl5",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-122"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2302,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2302,
          678,
          44,
          44
         ],
         "varname": "mr_sd5",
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
         "hidden": 1,
         "id": "obj-123"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 5",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          920,
          898,
          110,
          22
         ],
         "id": "obj-124"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2296,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2296,
          722,
          56,
          18
         ],
         "varname": "mr_sv5",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-125"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2352,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2352,
          660,
          56,
          18
         ],
         "varname": "mr_sl6",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-126"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2358,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2358,
          678,
          44,
          44
         ],
         "varname": "mr_sd6",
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
         "hidden": 1,
         "id": "obj-127"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 6",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          80,
          928,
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
          2352,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2352,
          722,
          56,
          18
         ],
         "varname": "mr_sv6",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-129"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2408,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2408,
          660,
          56,
          18
         ],
         "varname": "mr_sl7",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-130"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2414,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2414,
          678,
          44,
          44
         ],
         "varname": "mr_sd7",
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
         "hidden": 1,
         "id": "obj-131"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 7",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          200,
          928,
          110,
          22
         ],
         "id": "obj-132"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2408,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2408,
          722,
          56,
          18
         ],
         "varname": "mr_sv7",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-133"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2464,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2464,
          660,
          56,
          18
         ],
         "varname": "mr_sl8",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-134"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2470,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2470,
          678,
          44,
          44
         ],
         "varname": "mr_sd8",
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
         "hidden": 1,
         "id": "obj-135"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 8",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          320,
          928,
          110,
          22
         ],
         "id": "obj-136"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2464,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2464,
          722,
          56,
          18
         ],
         "varname": "mr_sv8",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-137"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2520,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2520,
          660,
          56,
          18
         ],
         "varname": "mr_sl9",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-138"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2526,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2526,
          678,
          44,
          44
         ],
         "varname": "mr_sd9",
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
         "hidden": 1,
         "id": "obj-139"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 9",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          440,
          928,
          110,
          22
         ],
         "id": "obj-140"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2520,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2520,
          722,
          56,
          18
         ],
         "varname": "mr_sv9",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-141"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2576,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2576,
          660,
          56,
          18
         ],
         "varname": "mr_sl10",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-142"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2582,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2582,
          678,
          44,
          44
         ],
         "varname": "mr_sd10",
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
         "hidden": 1,
         "id": "obj-143"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 10",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          560,
          928,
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
          2576,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2576,
          722,
          56,
          18
         ],
         "varname": "mr_sv10",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-145"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2632,
          660,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2632,
          660,
          56,
          18
         ],
         "varname": "mr_sl11",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-146"
        }
       },
       {
        "box": {
         "maxclass": "dial",
         "patching_rect": [
          2638,
          678,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2638,
          678,
          44,
          44
         ],
         "varname": "mr_sd11",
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
         "hidden": 1,
         "id": "obj-147"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote send 11",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          680,
          928,
          110,
          22
         ],
         "id": "obj-148"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2632,
          722,
          56,
          18
         ],
         "presentation": 1,
         "presentation_rect": [
          2632,
          722,
          56,
          18
         ],
         "varname": "mr_sv11",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 10.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-149"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          720,
          78,
          40,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          720,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 0,
         "id": "obj-150"
        }
       },
       {
        "box": {
         "maxclass": "slider",
         "patching_rect": [
          720,
          102,
          280,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          720,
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
         "id": "obj-151"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          760,
          78,
          240,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          760,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 2,
         "id": "obj-152"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          720,
          136,
          280,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          720,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "id": "obj-153"
        }
       },
       {
        "box": {
         "maxclass": "slider",
         "patching_rect": [
          724,
          164,
          12,
          460
         ],
         "presentation": 1,
         "presentation_rect": [
          724,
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
         "id": "obj-154"
        }
       },
       {
        "box": {
         "maxclass": "slider",
         "patching_rect": [
          740,
          164,
          12,
          460
         ],
         "presentation": 1,
         "presentation_rect": [
          740,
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
         "id": "obj-155"
        }
       },
       {
        "box": {
         "maxclass": "slider",
         "patching_rect": [
          768,
          164,
          56,
          460
         ],
         "presentation": 1,
         "presentation_rect": [
          768,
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
         "id": "obj-156"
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
          800,
          928,
          110,
          22
         ],
         "id": "obj-157"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          748,
          632,
          96,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          748,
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
          0.2901960784313726,
          0.30980392156862746,
          0.3333333333333333,
          1.0
         ],
         "textjustification": 1,
         "id": "obj-158"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "patching_rect": [
          936,
          164,
          56,
          56
         ],
         "presentation": 1,
         "presentation_rect": [
          936,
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
         "id": "obj-159"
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
          920,
          928,
          110,
          22
         ],
         "id": "obj-160"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          924,
          224,
          80,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          924,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "id": "obj-161"
        }
       },
       {
        "box": {
         "maxclass": "toggle",
         "patching_rect": [
          936,
          264,
          56,
          56
         ],
         "presentation": 1,
         "presentation_rect": [
          936,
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
         "id": "obj-162"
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
          80,
          958,
          110,
          22
         ],
         "id": "obj-163"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          924,
          324,
          80,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          924,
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
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "id": "obj-164"
        }
       },
       {
        "box": {
         "maxclass": "button",
         "patching_rect": [
          2846,
          580,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2846,
          580,
          44,
          44
         ],
         "varname": "mr_prev",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "parameter_enable": 0,
         "bgcolor": [
          0.06666666666666667,
          0.07058823529411765,
          0.0784313725490196,
          1.0
         ],
         "outlinecolor": [
          0.22745098039215686,
          0.23921568627450981,
          0.2549019607843137,
          1.0
         ],
         "blinkcolor": [
          0.9098039215686274,
          0.6588235294117647,
          0.11764705882352941,
          1.0
         ],
         "hidden": 1,
         "id": "obj-165"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote prev 0",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          200,
          958,
          110,
          22
         ],
         "id": "obj-166"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2828,
          630,
          80,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2828,
          630,
          80,
          20
         ],
         "varname": "mr_prevl",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-167"
        }
       },
       {
        "box": {
         "maxclass": "button",
         "patching_rect": [
          2942,
          580,
          44,
          44
         ],
         "presentation": 1,
         "presentation_rect": [
          2942,
          580,
          44,
          44
         ],
         "varname": "mr_next",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "parameter_enable": 0,
         "bgcolor": [
          0.06666666666666667,
          0.07058823529411765,
          0.0784313725490196,
          1.0
         ],
         "outlinecolor": [
          0.22745098039215686,
          0.23921568627450981,
          0.2549019607843137,
          1.0
         ],
         "blinkcolor": [
          0.9098039215686274,
          0.6588235294117647,
          0.11764705882352941,
          1.0
         ],
         "hidden": 1,
         "id": "obj-168"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote next 0",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          320,
          958,
          110,
          22
         ],
         "id": "obj-169"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2924,
          630,
          80,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2924,
          630,
          80,
          20
         ],
         "varname": "mr_nextl",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-170"
        }
       },
       {
        "box": {
         "maxclass": "button",
         "patching_rect": [
          2848,
          8,
          40,
          40
         ],
         "presentation": 1,
         "presentation_rect": [
          2848,
          8,
          40,
          40
         ],
         "varname": "mr_tprev",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "parameter_enable": 0,
         "bgcolor": [
          0.06666666666666667,
          0.07058823529411765,
          0.0784313725490196,
          1.0
         ],
         "outlinecolor": [
          0.22745098039215686,
          0.23921568627450981,
          0.2549019607843137,
          1.0
         ],
         "blinkcolor": [
          0.9098039215686274,
          0.6588235294117647,
          0.11764705882352941,
          1.0
         ],
         "hidden": 1,
         "id": "obj-171"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote tprev 0",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          440,
          958,
          110,
          22
         ],
         "id": "obj-172"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2824,
          50,
          88,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2824,
          50,
          88,
          20
         ],
         "varname": "mr_tprevl",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-173"
        }
       },
       {
        "box": {
         "maxclass": "button",
         "patching_rect": [
          2944,
          8,
          40,
          40
         ],
         "presentation": 1,
         "presentation_rect": [
          2944,
          8,
          40,
          40
         ],
         "varname": "mr_tnext",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          "bang"
         ],
         "parameter_enable": 0,
         "bgcolor": [
          0.06666666666666667,
          0.07058823529411765,
          0.0784313725490196,
          1.0
         ],
         "outlinecolor": [
          0.22745098039215686,
          0.23921568627450981,
          0.2549019607843137,
          1.0
         ],
         "blinkcolor": [
          0.9098039215686274,
          0.6588235294117647,
          0.11764705882352941,
          1.0
         ],
         "hidden": 1,
         "id": "obj-174"
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "prepend remote tnext 0",
         "numinlets": 1,
         "numoutlets": 1,
         "outlettype": [
          ""
         ],
         "patching_rect": [
          560,
          958,
          110,
          22
         ],
         "id": "obj-175"
        }
       },
       {
        "box": {
         "maxclass": "comment",
         "patching_rect": [
          2920,
          50,
          88,
          20
         ],
         "presentation": 1,
         "presentation_rect": [
          2920,
          50,
          88,
          20
         ],
         "varname": "mr_tnextl",
         "text": " ",
         "numinlets": 1,
         "numoutlets": 0,
         "fontsize": 12.0,
         "fontname": "Arial Bold",
         "textcolor": [
          0.11764705882352941,
          0.12549019607843137,
          0.13725490196078433,
          1.0
         ],
         "textjustification": 1,
         "hidden": 1,
         "id": "obj-176"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-7",
          0
         ],
         "destination": [
          "obj-8",
          0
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
          "obj-2",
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
          "obj-12",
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
          "obj-2",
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
          "obj-16",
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
          "obj-2",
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
          "obj-20",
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
          "obj-2",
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
          "obj-24",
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
          "obj-2",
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
          "obj-28",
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
          "obj-2",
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
          "obj-32",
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
          "obj-2",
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
          "obj-2",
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
          "obj-51",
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
          "obj-2",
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
          "obj-2",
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
          "obj-2",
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
          "obj-2",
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
          "obj-68",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-68",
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
          "obj-2",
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
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-78",
          0
         ],
         "destination": [
          "obj-79",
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
          "obj-2",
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
          "obj-82",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-82",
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
          "obj-2",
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
          "obj-90",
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
          "obj-2",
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
          "obj-2",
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
          "obj-2",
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
          "obj-2",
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
          "obj-2",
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
          "obj-2",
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
          "obj-2",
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
          "obj-2",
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
          "obj-2",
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
          "obj-2",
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
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-131",
          0
         ],
         "destination": [
          "obj-132",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-132",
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
          "obj-135",
          0
         ],
         "destination": [
          "obj-136",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-136",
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
          "obj-139",
          0
         ],
         "destination": [
          "obj-140",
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
          "obj-2",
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
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-147",
          0
         ],
         "destination": [
          "obj-148",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-148",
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
          "obj-156",
          0
         ],
         "destination": [
          "obj-157",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-157",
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
          "obj-159",
          0
         ],
         "destination": [
          "obj-160",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-160",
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
          "obj-162",
          0
         ],
         "destination": [
          "obj-163",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-163",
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
          "obj-165",
          0
         ],
         "destination": [
          "obj-166",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-166",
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
          "obj-168",
          0
         ],
         "destination": [
          "obj-169",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-169",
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
          "obj-171",
          0
         ],
         "destination": [
          "obj-172",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-172",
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
          "obj-174",
          0
         ],
         "destination": [
          "obj-175",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-175",
          0
         ],
         "destination": [
          "obj-2",
          0
         ]
        }
       }
      ],
      "bgcolor": [
       0.7529411764705882,
       0.7529411764705882,
       0.7529411764705882,
       1.0
      ],
      "editing_bgcolor": [
       0.7529411764705882,
       0.7529411764705882,
       0.7529411764705882,
       1.0
      ]
     },
     "saved_object_attributes": {
      "description": "",
      "digest": "",
      "globalpatchername": "",
      "tags": ""
     },
     "id": "obj-21"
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
      240,
      500,
      40,
      22
     ],
     "id": "obj-22"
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
      240,
      540,
      50,
      22
     ],
     "id": "obj-23"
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
      580,
      70,
      22
     ],
     "id": "obj-24"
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
      "obj-15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      1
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
      "obj-17",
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
      "obj-4",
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
      "obj-20",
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
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      0
     ],
     "destination": [
      "obj-22",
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
      "obj-23",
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
      "obj-24",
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
      "obj-21",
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