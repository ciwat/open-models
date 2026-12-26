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
   680,
   220
  ],
  "boxes": [
   {
    "box": {
     "id": "c",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      10,
      600,
      22
     ],
     "text": "One of the 24 voices of psx.sound.js: poly~ psx_voice 24. The sound is all in psx_voicedsp.gendsp."
    }
   },
   {
    "box": {
     "id": "i",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      20,
      45,
      40,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "in 1"
    }
   },
   {
    "box": {
     "id": "g",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      20,
      85,
      300,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~ psx_voicedsp"
    }
   },
   {
    "box": {
     "id": "o0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      125,
      55,
      22
     ],
     "text": "out~ 1"
    }
   },
   {
    "box": {
     "id": "o1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      113,
      125,
      55,
      22
     ],
     "text": "out~ 2"
    }
   },
   {
    "box": {
     "id": "o2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      206,
      125,
      55,
      22
     ],
     "text": "out~ 3"
    }
   },
   {
    "box": {
     "id": "o3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      299,
      125,
      55,
      22
     ],
     "text": "out~ 4"
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "i",
      0
     ],
     "destination": [
      "g",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "g",
      0
     ],
     "destination": [
      "o0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "g",
      1
     ],
     "destination": [
      "o1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "g",
      2
     ],
     "destination": [
      "o2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "g",
      3
     ],
     "destination": [
      "o3",
      0
     ]
    }
   }
  ]
 }
}