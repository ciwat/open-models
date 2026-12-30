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
   60.0,
   80.0,
   1320.0,
   760.0
  ],
  "boxes": [
   {"box": {"id": "v3", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1370, 195, 85, 22], "text": "from quarter", "outlettype": [""]}},
   {"box": {"id": "ws", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [690, 130, 125, 22], "outlettype": [""], "text": "prepend windowsize"}},
   {"box": {"id": "mm", "maxclass": "umenu", "numinlets": 1, "numoutlets": 3, "patching_rect": [1400, 290, 150, 22], "outlettype": ["", "", ""], "items": [], "parameter_enable": 0}},
   {"box": {"id": "mc", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [1400, 265, 260, 22], "text": "yours, drawn in the overworld"}},
   {"box": {"id": "sb", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1010, 195, 58, 22], "outlettype": [""], "text": "burst 1"}},
   {
    "box": {
     "id": "c0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      12,
      900,
      22
     ],
     "text": "DOODLES: draw an outline, get a solid, jointed, moving part.  Try it in a browser first: python tools/build_doodle.py"
    }
   },
   {
    "box": {
     "id": "c1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      34,
      1250,
      22
     ],
     "text": "1. Click the toggle.   2. Pick a part and an ink.   3. Drag its outline in the render window, overlapping what it should hang on. Close the line for a solid, leave it open for a rod.   4. Click draw 0 to bring it to life; drag looks round it."
    }
   },
   {
    "box": {
     "id": "tog",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      64,
      24,
      24
     ],
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "en",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      55,
      65,
      100,
      22
     ],
     "text": "prepend enable",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "w",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      20,
      100,
      400,
      22
     ],
     "text": "jit.world psxdoodle @fps 60 @size 1280 720 @erase_color 0. 0. 0. 1.",
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "rt",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      440,
      100,
      170,
      22
     ],
     "text": "route mouse mousewheel size",
     "outlettype": [
      "", "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pm",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      440,
      130,
      100,
      22
     ],
     "text": "prepend mouse",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pw",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      550,
      130,
      130,
      22
     ],
     "text": "prepend mousewheel",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "c2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      170,
      400,
      22
     ],
     "text": "WHAT THE NEXT LINE WILL BE: part, form, ink"
    }
   },
   {
    "box": {
     "id": "mk",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      20,
      195,
      170,
      22
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "items": [
      "creature.body",
      ",",
      "creature.head",
      ",",
      "creature.neck",
      ",",
      "creature.jaw",
      ",",
      "creature.leg",
      ",",
      "creature.arm",
      ",",
      "creature.hand",
      ",",
      "creature.wing",
      ",",
      "creature.fin",
      ",",
      "creature.tail",
      ",",
      "creature.tentacle",
      ",",
      "creature.horn",
      ",",
      "creature.ear",
      ",",
      "creature.eye",
      ",",
      "creature.carapace",
      ",",
      "vegetation.trunk",
      ",",
      "vegetation.branch",
      ",",
      "vegetation.leaf",
      ",",
      "vegetation.crown",
      ",",
      "vegetation.flower",
      ",",
      "vegetation.fruit",
      ",",
      "vegetation.vine",
      ",",
      "vegetation.fern",
      ",",
      "vegetation.foliage",
      ",",
      "vegetation.grass",
      ",",
      "vegetation.reed",
      ",",
      "vegetation.seeds",
      ",",
      "vegetation.petals",
      ",",
      "vegetation.cap",
      ",",
      "vegetation.cactus",
      ",",
      "vegetation.thorns",
      ",",
      "vegetation.root",
      ",",
      "machine.hull",
      ",",
      "machine.wheel",
      ",",
      "machine.rotor",
      ",",
      "machine.propeller",
      ",",
      "machine.saw",
      ",",
      "machine.boom",
      ",",
      "machine.piston",
      ",",
      "machine.hatch",
      ",",
      "machine.lamp",
      ",",
      "machine.antenna",
      ",",
      "machine.thruster",
      ",",
      "building.wall",
      ",",
      "building.tower",
      ",",
      "building.roof",
      ",",
      "building.door",
      ",",
      "building.window",
      ",",
      "building.sail",
      ",",
      "building.flag",
      ",",
      "building.stilt",
      ",",
      "building.dome",
      ",",
      "building.porch",
      ",",
      "building.shutter",
      ",",
      "building.lantern",
      ",",
      "building.chimney",
      ",",
      "fractal.bough",
      ",",
      "fractal.pascal",
      ",",
      "fractal.carpet",
      ",",
      "fractal.sponge",
      ",",
      "fractal.dust",
      ",",
      "fractal.collatz",
      ",",
      "fractal.phyllotaxis",
      ",",
      "fractal.town",
      ",",
      "instrument.soundbox",
      ",",
      "instrument.fingerboard",
      ",",
      "instrument.string",
      ",",
      "instrument.pipe",
      ",",
      "instrument.skin",
      ",",
      "instrument.key",
      ",",
      "instrument.bell",
      ",",
      "instrument.bellows"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "pk",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      225,
      90,
      22
     ],
     "text": "prepend kind",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "mf",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      205,
      195,
      100,
      22
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "items": [
      "auto",
      ",",
      "round",
      ",",
      "tube",
      ",",
      "fin",
      ",",
      "blade",
      ",",
      "shell",
      ",",
      "bowl",
      ",",
      "slab",
      ",",
      "block"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "pf",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      205,
      225,
      90,
      22
     ],
     "text": "prepend form",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "mi",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      320,
      195,
      100,
      22
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "items": [
      "red",
      ",",
      "orange",
      ",",
      "yellow",
      ",",
      "pink",
      ",",
      "green",
      ",",
      "teal",
      ",",
      "blue",
      ",",
      "violet",
      ",",
      "white",
      ",",
      "gray",
      ",",
      "black",
      ",",
      "brown",
      ",",
      "sand",
      ",",
      "sky"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "pi",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      320,
      225,
      90,
      22
     ],
     "text": "prepend ink",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "c3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      440,
      170,
      200,
      22
     ],
     "text": "On both sides, or one?"
    }
   },
   {
    "box": {
     "id": "p0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      440,
      195,
      77,
      22
     ],
     "text": "pair auto",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "p1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      530,
      195,
      56,
      22
     ],
     "text": "pair 1",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "p2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      600,
      195,
      56,
      22
     ],
     "text": "pair 0",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "d1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      700,
      195,
      56,
      22
     ],
     "text": "draw 1",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "d0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      770,
      195,
      56,
      22
     ],
     "text": "draw 0",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "g1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      840,
      195,
      42,
      22
     ],
     "text": "go 1",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "g0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      895,
      195,
      42,
      22
     ],
     "text": "go 0",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "to",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      950,
      195,
      49,
      22
     ],
     "text": "touch",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "u0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      700,
      225,
      42,
      22
     ],
     "text": "undo",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "u1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      750,
      225,
      42,
      22
     ],
     "text": "redo",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "u2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      800,
      225,
      49,
      22
     ],
     "text": "clear",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "rp",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      855,
      225,
      56,
      22
     ],
     "text": "report",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "c4",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      700,
      170,
      420,
      22
     ],
     "text": "Draw, bring to life, walk or stand, pluck and open things"
    }
   },
   {
    "box": {
     "id": "c5",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      265,
      420,
      22
     ],
     "text": "EXAMPLES AND YOUR OWN: doodle_<name>.json beside the patch"
    }
   },
   {
    "box": {
     "id": "sv",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      650,
      290,
      110,
      22
     ],
     "text": "savefile mydoodle",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "lm",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      770,
      290,
      110,
      22
     ],
     "text": "load mydoodle",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "c6",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      900,
      265,
      480,
      22
     ],
     "text": "Sides of a rib, and how eagerly side shoots become limbs (lower = more)"
    }
   },
   {
    "box": {
     "id": "nd",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      930,
      290,
      45,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "minimum": 2,
     "maximum": 5,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "pd",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      930,
      320,
      95,
      22
     ],
     "text": "prepend detail",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "nf",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1040,
      290,
      50,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "format": 6,
     "minimum": 1.0,
     "maximum": 4.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "pp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1040,
      320,
      85,
      22
     ],
     "text": "prepend fork",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "js",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 13,
     "patching_rect": [
      20,
      370,
      900,
      22
     ],
     "text": "v8 psx.doodle.js",
     "outlettype": [
      "", "", "", "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "txt",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      400,
      1000,
      22
     ],
     "text": "What happens is told here"
    }
   },
   {
    "box": {
     "id": "mesh",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      440,
      700,
      22
     ],
     "text": "jit.gl.mesh doodlenode @draw_mode triangles @shader doodlemat @texture doodlepage @depth_enable 1 @blend_enable 0 @cull_face 0",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "tex",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      470,
      470,
      22
     ],
     "text": "jit.gl.texture doodlenode @name doodlepage @rectangle 0 @filter nearest",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cam",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      20,
      500,
      430,
      22
     ],
     "text": "jit.gl.camera doodlenode @tripod 0 @locklook 1 @lens_angle 50",
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "mat",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      530,
      430,
      22
     ],
     "text": "jit.gl.shader doodlenode @name doodlemat @file psx.material.jxs",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "snd",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      740,
      440,
      90,
      22
     ],
     "text": "s psxdoodle"
    }
   },
   {
    "box": {
     "id": "c7",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      840,
      440,
      500,
      22
     ],
     "text": "trait <name> <value>, type, speed, touch: for your own patches, with  r psxdoodle"
    }
   },
   {
    "box": {
     "id": "node",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      20,
      580,
      640,
      22
     ],
     "text": "jit.gl.node psxdoodle @name doodlenode @capture 1 @adapt 0 @dim 320 180 @erase_color 0.62 0.72 0.84 1.",
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "low",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      610,
      400,
      22
     ],
     "text": "jit.gl.texture psxdoodle @name doodlelow @filter nearest",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "lay",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      640,
      160,
      22
     ],
     "text": "jit.gl.layer psxdoodle",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "le",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      20,
      290,
      150,
      22
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "items": [
      "strider",
      ",",
      "homestead",
      ",",
      "fern",
      ",",
      "beast",
      ",",
      "meadow",
      ",",
      "sierpinski",
      ",",
      "sunflower",
      ",",
      "coral",
      ",",
      "sponge",
      ",",
      "tree",
      ",",
      "gcdtown",
      ",",
      "crawler",
      ",",
      "windmill",
      ",",
      "lute",
      ",",
      "pup",
      ",",
      "stag",
      ",",
      "ox",
      ",",
      "hare",
      ",",
      "heron",
      ",",
      "drake",
      ",",
      "moth",
      ",",
      "crab",
      ",",
      "beetle",
      ",",
      "serpent",
      ",",
      "carp",
      ",",
      "ray",
      ",",
      "octopus",
      ",",
      "cactus",
      ",",
      "toadstool",
      ",",
      "willow",
      ",",
      "pine",
      ",",
      "lilypad",
      ",",
      "bramble",
      ",",
      "rover",
      ",",
      "copter",
      ",",
      "submarine",
      ",",
      "digger",
      ",",
      "skiff",
      ",",
      "tin_robot",
      ",",
      "cottage",
      ",",
      "lighthouse",
      ",",
      "pagoda",
      ",",
      "walking_barn",
      ",",
      "belfry",
      ",",
      "yurt",
      ",",
      "sierpinski_kite",
      ",",
      "dust_gate",
      ",",
      "quilt_walker",
      ",",
      "urchin",
      ",",
      "antler_tree",
      ",",
      "hailstone",
      ",",
      "drum",
      ",",
      "panpipes",
      ",",
      "harp",
      ",",
      "chime_stand",
      ",",
      "squeezebox",
      ",",
      "xylobeast"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "lp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      320,
      90,
      22
     ],
     "text": "prepend load",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "cg",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      200,
      265,
      240,
      22
     ],
     "text": "Growth: the rule, its order, its modulus"
    }
   },
   {
    "box": {
     "id": "gm",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      200,
      290,
      90,
      22
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "items": [
      "auto",
      ",",
      "none",
      ",",
      "sprout",
      ",",
      "whorl",
      ",",
      "spiral",
      ",",
      "tuft",
      ",",
      "pascal",
      ",",
      "carpet",
      ",",
      "sponge",
      ",",
      "cantor",
      ",",
      "collatz",
      ",",
      "gcd"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "gp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      200,
      320,
      90,
      22
     ],
     "text": "prepend grow",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "go",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      300,
      290,
      45,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "minimum": 0,
     "maximum": 5,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "gq",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      300,
      320,
      85,
      22
     ],
     "text": "prepend order",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "mo",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      395,
      290,
      45,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "minimum": 0,
     "maximum": 7,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "mq",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      395,
      320,
      95,
      22
     ],
     "text": "prepend modulo",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ht",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      510,
      290,
      55,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "format": 6,
     "minimum": 0.1,
     "maximum": 60.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "hq",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      510,
      320,
      95,
      22
     ],
     "text": "prepend metres",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "hc",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      505,
      242,
      130,
      22
     ],
     "text": "Height in metres"
    }
   },
   {
    "box": {
     "id": "cv",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1140,
      170,
      200,
      22
     ],
     "text": "Which side you draw from"
    }
   },
   {
    "box": {
     "id": "v0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1140,
      195,
      70,
      22
     ],
     "text": "from side",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "v1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1215,
      195,
      70,
      22
     ],
     "text": "from front",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "v2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1293,
      195,
      70,
      22
     ],
     "text": "from top",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ac",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      740,
      500,
      420,
      22
     ],
     "outlettype": [],
     "text": "ITS SOUND: touch it. On with the patch; the toggle is the audio"
    }
   },
   {
    "box": {
     "id": "ar",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      740,
      530,
      110,
      22
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "route level play"
    }
   },
   {
    "box": {
     "id": "am",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      810,
      560,
      80,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "$1, $2 $3"
    }
   },
   {
    "box": {
     "id": "al",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 2,
     "patching_rect": [
      810,
      590,
      45,
      22
     ],
     "outlettype": [
      "signal",
      "bang"
     ],
     "text": "line~"
    }
   },
   {
    "box": {
     "id": "ai",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      810,
      620,
      110,
      22
     ],
     "outlettype": [
      "signal"
     ],
     "text": "index~ psxcries"
    }
   },
   {
    "box": {
     "id": "ao",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      810,
      650,
      90,
      22
     ],
     "outlettype": [
      "signal"
     ],
     "text": "onepole~ 8000"
    }
   },
   {
    "box": {
     "id": "ag",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      740,
      680,
      45,
      22
     ],
     "outlettype": [
      "signal"
     ],
     "text": "*~ 0.3"
    }
   },
   {
    "box": {
     "id": "ad",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      740,
      710,
      60,
      22
     ],
     "outlettype": [],
     "text": "dac~ 1 2"
    }
   },
   {
    "box": {
     "id": "at",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      870,
      680,
      24,
      22
     ],
     "outlettype": [
      "int"
     ]
    }
   },
   {
    "box": {
     "id": "ab",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      940,
      650,
      60,
      22
     ],
     "outlettype": [
      "bang"
     ],
     "text": "loadbang"
    }
   },
   {
    "box": {
     "id": "a1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      940,
      680,
      30,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "1"
    }
   },
   {
    "box": {
     "id": "au",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      940,
      530,
      140,
      22
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ psxcries 12000"
    }
   }
  ],
  "lines": [
   {"patchline": {"source": ["v3", 0], "destination": ["js", 0]}},
   {"patchline": {"source": ["rt", 2], "destination": ["ws", 0]}},
   {"patchline": {"source": ["ws", 0], "destination": ["js", 0]}},
   {"patchline": {"source": ["js", 12], "destination": ["w", 0]}},
   {"patchline": {"source": ["js", 10], "destination": ["mm", 0]}},
   {"patchline": {"source": ["mm", 1], "destination": ["lp", 0]}},
   {"patchline": {"source": ["sb", 0], "destination": ["js", 0]}},
   {
    "patchline": {
     "source": [
      "tog",
      0
     ],
     "destination": [
      "en",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "en",
      0
     ],
     "destination": [
      "w",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "w",
      2
     ],
     "destination": [
      "rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rt",
      0
     ],
     "destination": [
      "pm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rt",
      1
     ],
     "destination": [
      "pw",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mk",
      1
     ],
     "destination": [
      "pk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pk",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mf",
      1
     ],
     "destination": [
      "pf",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pf",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mi",
      0
     ],
     "destination": [
      "pi",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pi",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p0",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p1",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p2",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "d1",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "d0",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "g1",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "g0",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "to",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "u0",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "u1",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "u2",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rp",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sv",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lm",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "nd",
      0
     ],
     "destination": [
      "pd",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pd",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "nf",
      0
     ],
     "destination": [
      "pp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pp",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "w",
      1
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pm",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pw",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      4
     ],
     "destination": [
      "txt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      0
     ],
     "destination": [
      "mesh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      1
     ],
     "destination": [
      "tex",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      2
     ],
     "destination": [
      "cam",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      3
     ],
     "destination": [
      "mat",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      5
     ],
     "destination": [
      "snd",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "node",
      0
     ],
     "destination": [
      "low",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "low",
      0
     ],
     "destination": [
      "lay",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "le",
      1
     ],
     "destination": [
      "lp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lp",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gm",
      1
     ],
     "destination": [
      "gp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gp",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "go",
      0
     ],
     "destination": [
      "gq",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gq",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mo",
      0
     ],
     "destination": [
      "mq",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "mq",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ht",
      0
     ],
     "destination": [
      "hq",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hq",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v0",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v1",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "v2",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      8
     ],
     "destination": [
      "ar",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ar",
      0
     ],
     "destination": [
      "ag",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ar",
      1
     ],
     "destination": [
      "am",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "am",
      0
     ],
     "destination": [
      "al",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "al",
      0
     ],
     "destination": [
      "ai",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ai",
      0
     ],
     "destination": [
      "ao",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ao",
      0
     ],
     "destination": [
      "ag",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ag",
      0
     ],
     "destination": [
      "ad",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ag",
      0
     ],
     "destination": [
      "ad",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ab",
      0
     ],
     "destination": [
      "a1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "a1",
      0
     ],
     "destination": [
      "at",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "at",
      0
     ],
     "destination": [
      "ad",
      0
     ]
    }
   }
  ]
 }
}