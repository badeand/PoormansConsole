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
   100,
   100,
   446,
   620
  ],
  "bglocked": 0,
  "openinpresentation": 0,
  "default_fontsize": 12.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "gridonopen": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "boxes": [
   {
    "box": {
     "maxclass": "comment",
     "text": "FGStressStrip test host - plugin~/plugout~ are silent outside Live, so the device is hosted in amxd~ here.",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      10,
      700,
      20
     ],
     "id": "t-c1"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "1. drop an audio file on the playlist  2. turn on audio  3. press play (loop is on)",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      30,
      640,
      20
     ],
     "id": "t-c2"
    }
   },
   {
    "box": {
     "maxclass": "playlist~",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "",
      "dictionary"
     ],
     "patching_rect": [
      20,
      60,
      300,
      60
     ],
     "loop": 1,
     "id": "t-pl"
    }
   },
   {
    "box": {
     "maxclass": "ezadc~",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "signal",
      "signal"
     ],
     "patching_rect": [
      340,
      60,
      45,
      45
     ],
     "id": "t-in"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "amxd~ FGStressStrip.amxd",
     "numinlets": 3,
     "numoutlets": 4,
     "outlettype": [
      "signal",
      "signal",
      "",
      ""
     ],
     "patching_rect": [
      20,
      150,
      378,
      190
     ],
     "bgmode": 0,
     "border": 0,
     "clickthrough": 0,
     "enablehscroll": 0,
     "enablevscroll": 0,
     "lockeddragscroll": 0,
     "offset": [
      0.0,
      0.0
     ],
     "viewvisibility": 1,
     "saved_object_attributes": {
      "parameter_enable": 1,
      "patchername": "FGStressStrip.amxd",
      "patchername_fallback": "FGStressStrip.amxd"
     },
     "varname": "fgstressstrip",
     "id": "t-dev"
    }
   },
   {
    "box": {
     "maxclass": "live.gain~",
     "numinlets": 2,
     "numoutlets": 5,
     "outlettype": [
      "signal",
      "signal",
      "",
      "float",
      "list"
     ],
     "parameter_enable": 1,
     "patching_rect": [
      20,
      360,
      60,
      140
     ],
     "orientation": 1,
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "monitor",
       "parameter_shortname": "monitor",
       "parameter_type": 0,
       "parameter_mmin": -70.0,
       "parameter_mmax": 6.0,
       "parameter_initial": [
        -6.0
       ],
       "parameter_initial_enable": 1,
       "parameter_unitstyle": 4
      }
     },
     "id": "t-gain"
    }
   },
   {
    "box": {
     "maxclass": "ezdac~",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      20,
      520,
      45,
      45
     ],
     "id": "t-dac"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "t-pl",
      0
     ],
     "destination": [
      "t-dev",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t-in",
      0
     ],
     "destination": [
      "t-dev",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t-dev",
      0
     ],
     "destination": [
      "t-gain",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t-gain",
      0
     ],
     "destination": [
      "t-dac",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t-pl",
      1
     ],
     "destination": [
      "t-dev",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t-in",
      1
     ],
     "destination": [
      "t-dev",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t-dev",
      1
     ],
     "destination": [
      "t-gain",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t-gain",
      1
     ],
     "destination": [
      "t-dac",
      1
     ]
    }
   }
  ]
 }
}