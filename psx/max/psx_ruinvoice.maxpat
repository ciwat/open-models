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
      14,
      686,
      22
     ],
     "text": "One of the 16 note objects of psx.ruin.js: poly~ psx_ruinvoice 16. The sound is all in psx_ruinvoicedsp.gendsp."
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
      50,
      41.2,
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
      90,
      400,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~ psx_ruinvoicedsp"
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
      140,
      53.8,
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
      140,
      140,
      53.8,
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
      260,
      140,
      53.8,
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
      380,
      140,
      53.8,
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