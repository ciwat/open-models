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
   40.0,
   60.0,
   1320.0,
   1025.0
  ],
  "boxes": [
   {"box": {"id": "snd-cry", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [2110, 595, 125, 22], "outlettype": ["float", "bang"], "text": "buffer~ psxcries 10"}},
   {"box": {"id": "mem-c0", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [1760, 1440, 900, 22], "text": "MEMORY: what you have looked at comes back in later scenes, when the textures scramble (X) or in a memory pull (M). Starts empty every time."}},
   {"box": {"id": "mem-pu", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1760, 1470, 80, 22], "text": "pull 0.6 4.", "outlettype": [""]}},
   {"box": {"id": "mem-m0", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1848, 1470, 75, 22], "text": "memory 0.", "outlettype": [""]}},
   {"box": {"id": "mem-m1", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1931, 1470, 85, 22], "text": "memory 0.25", "outlettype": [""]}},
   {"box": {"id": "mem-a0", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2024, 1470, 60, 22], "text": "again 0", "outlettype": [""]}},
   {"box": {"id": "mem-a1", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2092, 1470, 60, 22], "text": "again 1", "outlettype": [""]}},
   {"box": {"id": "mem-f", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2160, 1470, 55, 22], "text": "forget", "outlettype": [""]}},
   {"box": {"id": "mem-shc", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [2223, 1470, 95, 22], "text": "In a scramble"}},
   {"box": {"id": "mem-sh", "maxclass": "flonum", "numinlets": 1, "numoutlets": 2, "patching_rect": [2318, 1470, 55, 22], "outlettype": ["", ""], "format": 6, "minimum": 0.0, "maximum": 1.0, "parameter_enable": 0}},
   {"box": {"id": "mem-shp", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2378, 1470, 96, 22], "text": "prepend memory", "outlettype": [""]}},
   {"box": {"id": "mem-mic", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [2484, 1470, 165, 22], "text": "Textures 0 - 1 glimpses"}},
   {"box": {"id": "mem-mi", "maxclass": "flonum", "numinlets": 1, "numoutlets": 2, "patching_rect": [2649, 1470, 55, 22], "outlettype": ["", ""], "format": 6, "minimum": 0.0, "maximum": 1.0, "parameter_enable": 0}},
   {"box": {"id": "mem-mip", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2709, 1470, 78, 22], "text": "prepend mix", "outlettype": [""]}},
   {"box": {"id": "mem-js", "maxclass": "newobj", "numinlets": 1, "numoutlets": 5, "patching_rect": [1760, 1505, 760, 22], "text": "v8 psx.memory.js", "outlettype": ["", "", "", "", ""]}},
   {"box": {"id": "mem-tex", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [1760, 1540, 380, 22], "text": "jit.gl.texture psxnode @name psxmemory @rectangle 0 @filter nearest", "outlettype": ["jit_gl_texture", ""]}},
   {"box": {"id": "mem-gate", "maxclass": "newobj", "numinlets": 2, "numoutlets": 1, "patching_rect": [2160, 1540, 60, 22], "text": "gate 1 0", "outlettype": [""]}},
   {"box": {"id": "mem-rd", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [2230, 1540, 150, 22], "text": "jit.matrix 4 char 320 180", "outlettype": ["jit_matrix", ""]}},
   {"box": {"id": "mem-g1", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2400, 1540, 110, 22], "text": "prepend geo main", "outlettype": [""]}},
   {"box": {"id": "mem-txt", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [1760, 1570, 760, 22], "text": "What is remembered is shown here"}},
   {"box": {"id": "mem-pw", "maxclass": "jit.pwindow", "numinlets": 1, "numoutlets": 2, "patching_rect": [2540, 1470, 130, 130], "outlettype": ["jit_matrix", ""]}},
   {"box": {"id": "flu-c0", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [1760, 1200, 900, 22], "text": "FLUID: scenes with a hollow, such as still-tarn, quicksilver and caldera. Needs the external fluid.compute (Windows); without it the fluid lies still. Wade in."}},
   {"box": {"id": "flu-on", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1760, 1230, 80, 22], "text": "fluid 1", "outlettype": [""]}},
   {"box": {"id": "flu-off", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1850, 1230, 80, 22], "text": "fluid 0", "outlettype": [""]}},
   {"box": {"id": "flu-gpu", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1945, 1230, 80, 22], "text": "backend gpu", "outlettype": [""]}},
   {"box": {"id": "flu-cpu", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2030, 1230, 80, 22], "text": "backend cpu", "outlettype": [""]}},
   {"box": {"id": "flu-re", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2120, 1230, 40, 22], "text": "refill", "outlettype": [""]}},
   {"box": {"id": "flu-be", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2170, 1230, 45, 22], "text": "bench", "outlettype": [""]}},
   {"box": {"id": "flu-c2", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [2235, 1230, 40, 22], "text": "Pace"}},
   {"box": {"id": "flu-pa", "maxclass": "flonum", "numinlets": 1, "numoutlets": 2, "patching_rect": [2275, 1230, 55, 22], "outlettype": ["", "bang"], "format": 6, "minimum": 0.0, "maximum": 4.0, "parameter_enable": 0}},
   {"box": {"id": "flu-ppa", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2335, 1230, 80, 22], "text": "prepend pace", "outlettype": [""]}},
   {"box": {"id": "flu-js", "maxclass": "newobj", "numinlets": 1, "numoutlets": 6, "patching_rect": [1760, 1265, 760, 22], "text": "v8 psx.fluid.js", "outlettype": ["", "", "", "", "", ""]}},
   {"box": {"id": "flu-mesh", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [1760, 1365, 660, 22], "text": "jit.gl.mesh psxnode @draw_mode triangles @shader psxfluidmat @texture psxfluid @depth_enable 1 @blend_enable 0 @cull_face 0 @enable 0", "outlettype": ["jit_matrix", ""]}},
   {"box": {"id": "flu-tex", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [1760, 1335, 370, 22], "text": "jit.gl.texture psxnode @name psxfluid @rectangle 0 @filter nearest", "outlettype": ["jit_gl_texture", ""]}},
   {"box": {"id": "flu-fc", "maxclass": "newobj", "numinlets": 1, "numoutlets": 7, "patching_rect": [2150, 1300, 370, 22], "text": "fluid.compute 1000 none", "outlettype": ["", "", "", "", "", "", ""]}},
   {"box": {"id": "flu-mat", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [2440, 1365, 360, 22], "text": "jit.gl.shader psxnode @name psxfluidmat @file psx.material.jxs", "outlettype": ["jit_gl_shader", ""]}},
   {"box": {"id": "flu-df", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2540, 1300, 60, 22], "text": "deferlow", "outlettype": [""]}},
   {"box": {"id": "flu-st", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2610, 1300, 85, 22], "text": "prepend state", "outlettype": [""]}},
   {"box": {"id": "flu-txt", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [1760, 1395, 900, 22], "text": "The fluid is described here"}},
   {"box": {"id": "cat-c0", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [1760, 680, 900, 22], "text": "CAULDRON: B brings it to you (walk mode) or puts it away. Hold 1 to 9 or 0 to pour, look into the pot to stir, V tips it out. What is in it changes the scene."}},
   {"box": {"id": "cat-fe", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1760, 710, 45, 22], "text": "fetch", "outlettype": [""]}},
   {"box": {"id": "cat-aw", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1810, 710, 45, 22], "text": "away", "outlettype": [""]}},
   {"box": {"id": "cat-ti", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1860, 710, 30, 22], "text": "tip", "outlettype": [""]}},
   {"box": {"id": "cat-s0", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1905, 710, 65, 22], "text": "stir look", "outlettype": [""]}},
   {"box": {"id": "cat-s1", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1975, 710, 65, 22], "text": "stir auto", "outlettype": [""]}},
   {"box": {"id": "cat-s2", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2045, 710, 60, 22], "text": "stir off", "outlettype": [""]}},
   {"box": {"id": "cat-c1", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [2120, 710, 150, 22], "text": "How far it goes, 0 to 1"}},
   {"box": {"id": "cat-st", "maxclass": "flonum", "numinlets": 1, "numoutlets": 2, "patching_rect": [2270, 710, 55, 22], "outlettype": ["", "bang"], "format": 6, "minimum": 0.0, "maximum": 1.0, "parameter_enable": 0}},
   {"box": {"id": "cat-pst", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2330, 710, 100, 22], "text": "prepend strength", "outlettype": [""]}},
   {"box": {"id": "cat-c2", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [2445, 710, 130, 22], "text": "Keep between scenes"}},
   {"box": {"id": "cat-ca", "maxclass": "toggle", "numinlets": 1, "numoutlets": 1, "patching_rect": [2575, 710, 24, 24], "outlettype": ["int"], "parameter_enable": 0}},
   {"box": {"id": "cat-pca", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2605, 710, 85, 22], "text": "prepend carry", "outlettype": [""]}},
   {"box": {"id": "cat-rp", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2700, 710, 48, 22], "text": "report", "outlettype": [""]}},
   {"box": {"id": "cat-p0", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1760, 740, 145, 22], "text": "pour slime_green 2", "outlettype": [""]}},
   {"box": {"id": "cat-p1", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1910, 740, 145, 22], "text": "pour violet_goo 2", "outlettype": [""]}},
   {"box": {"id": "cat-p2", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2060, 740, 145, 22], "text": "pour ember 2", "outlettype": [""]}},
   {"box": {"id": "cat-p3", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2210, 740, 145, 22], "text": "pour pearl 2", "outlettype": [""]}},
   {"box": {"id": "cat-p4", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2360, 740, 145, 22], "text": "pour chocolate 2", "outlettype": [""]}},
   {"box": {"id": "cat-p5", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1760, 767, 145, 22], "text": "pour ganache 2", "outlettype": [""]}},
   {"box": {"id": "cat-p6", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1910, 767, 145, 22], "text": "pour caramel 2", "outlettype": [""]}},
   {"box": {"id": "cat-p7", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2060, 767, 145, 22], "text": "pour milk 2", "outlettype": [""]}},
   {"box": {"id": "cat-p8", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2210, 767, 145, 22], "text": "pour nougat 2", "outlettype": [""]}},
   {"box": {"id": "cat-p9", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2360, 767, 145, 22], "text": "pour milk_chocolate 2", "outlettype": [""]}},
   {"box": {"id": "cat-c3", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [2520, 740, 230, 22], "text": "two seconds of each, in the order of the keys"}},
   {"box": {"id": "cat-js", "maxclass": "newobj", "numinlets": 1, "numoutlets": 8, "patching_rect": [1760, 805, 900, 22], "text": "v8 psx.cauldron.js", "outlettype": ["", "", "", "", "", "", "", ""]}},
   {"box": {"id": "cat-mesh", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [1760, 840, 640, 22], "text": "jit.gl.mesh psxnode @draw_mode triangles @shader psxpotmat @texture psxpot @depth_enable 1 @blend_enable 0 @cull_face 0 @enable 0", "outlettype": ["jit_matrix", ""]}},
   {"box": {"id": "cat-tex", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [1760, 870, 370, 22], "text": "jit.gl.texture psxnode @name psxpot @rectangle 0 @filter nearest", "outlettype": ["jit_gl_texture", ""]}},
   {"box": {"id": "cat-mat", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [2420, 840, 350, 22], "text": "jit.gl.shader psxnode @name psxpotmat @file psx.material.jxs", "outlettype": ["jit_gl_shader", ""]}},
   {"box": {"id": "cat-df", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2160, 870, 60, 22], "text": "deferlow", "outlettype": [""]}},
   {"box": {"id": "cat-rt", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [2240, 870, 65, 22], "text": "route pot", "outlettype": ["", ""]}},
   {"box": {"id": "cat-pp", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2315, 870, 80, 22], "text": "prepend pot", "outlettype": [""]}},
   {"box": {"id": "cat-txt", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [1760, 900, 760, 22], "text": "What is in the cauldron is shown here"}},
   {
    "box": {
     "id": "c0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      12.0,
      800.0,
      22.0
     ],
     "text": "PSX material demo. Models: KayKit by Kay Lousberg (CC0), from the open-models library."
    }
   },
   {
    "box": {
     "id": "tog",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      20.0,
      40.0,
      24.0,
      24.0
     ]
    }
   },
   {
    "box": {
     "id": "c1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      50.0,
      41.0,
      90.0,
      22.0
     ],
     "text": "start / stop"
    }
   },
   {
    "box": {
     "id": "en",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      75.0,
      90.0,
      22.0
     ],
     "text": "prepend enable"
    }
   },
   {
    "box": {
     "id": "w",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      110.0,
      330.0,
      22.0
     ],
     "text": "jit.world psx @fps 60 @size 1280 720"
    }
   },
   {
    "box": {
     "id": "lb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      380.0,
      40.0,
      60.0,
      22.0
     ],
     "text": "loadbang"
    }
   },
   {
    "box": {
     "id": "js",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 13,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      350.0,
      960.0,
      22.0
     ],
     "text": "js psx.scenes.js"
    }
   },
   {
    "box": {
     "id": "c2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      380.0,
      75.0,
      48.0,
      22.0
     ],
     "text": "Scene"
    }
   },
   {
    "box": {
     "id": "s1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      430.0,
      75.0,
      100.0,
      22.0
     ],
     "text": "scene dungeon"
    }
   },
   {
    "box": {
     "id": "s2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      540.0,
      75.0,
      80.0,
      22.0
     ],
     "text": "scene city"
    }
   },
   {
    "box": {
     "id": "s3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      630.0,
      75.0,
      85.0,
      22.0
     ],
     "text": "scene mars"
    }
   },
   {
    "box": {
     "id": "sp",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      725.0,
      75.0,
      60.0,
      22.0
     ],
     "text": "speed 0."
    }
   },
   {
    "box": {
     "id": "sq",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      795.0,
      75.0,
      60.0,
      22.0
     ],
     "text": "speed 1."
    }
   },
   {
    "box": {
     "id": "c3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      380.0,
      140.0,
      48.0,
      22.0
     ],
     "text": "Effects"
    }
   },
   {
    "box": {
     "id": "e0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      430.0,
      140.0,
      165.0,
      22.0
     ],
     "text": "set bits 8., set dither 0."
    }
   },
   {
    "box": {
     "id": "e1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      605.0,
      140.0,
      80.0,
      22.0
     ],
     "text": "set bits 4."
    }
   },
   {
    "box": {
     "id": "e2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      695.0,
      140.0,
      95.0,
      22.0
     ],
     "text": "set affine 0."
    }
   },
   {
    "box": {
     "id": "e3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      800.0,
      140.0,
      120.0,
      22.0
     ],
     "text": "set fog_amount 0."
    }
   },
   {
    "box": {
     "id": "e4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      430.0,
      170.0,
      85.0,
      22.0
     ],
     "text": "set snap 0 0"
    }
   },
   {
    "box": {
     "id": "e5",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      525.0,
      170.0,
      100.0,
      22.0
     ],
     "text": "set snap 80 45"
    }
   },
   {
    "box": {
     "id": "e6",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      635.0,
      170.0,
      85.0,
      22.0
     ],
     "text": "set baked 0."
    }
   },
   {
    "box": {
     "id": "e7",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      730.0,
      170.0,
      150.0,
      22.0
     ],
     "text": "set fog_range 2. 15."
    }
   },
   {
    "box": {
     "id": "e8",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      890.0,
      170.0,
      60.0,
      22.0
     ],
     "text": "clear"
    }
   },
   {
    "box": {
     "id": "c4",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      430.0,
      195.0,
      520.0,
      22.0
     ],
     "text": "no 15-bit/dither | 12-bit | no warp | no fog || no snap | heavy wobble | no baked light | thick fog | back to normal"
    }
   },
   {
    "box": {
     "id": "mat",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      400.0,
      330.0,
      22.0
     ],
     "text": "jit.gl.shader psxnode @name psxmat @file psx.material.jxs"
    }
   },
   {
    "box": {
     "id": "skm",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      360.0,
      400.0,
      300.0,
      22.0
     ],
     "text": "jit.gl.shader psxnode @name psxsky @file psx.sky.jxs"
    }
   },
   {
    "box": {
     "id": "cam",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      670.0,
      400.0,
      310.0,
      22.0
     ],
     "text": "jit.gl.camera psxnode @tripod 0 @locklook 1 @lens_angle 50"
    }
   },
   {
    "box": {
     "id": "g1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      445.0,
      120.0,
      22.0
     ],
     "text": "jit.matrix @adapt 1"
    }
   },
   {
    "box": {
     "id": "m1",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      475.0,
      640.0,
      22.0
     ],
     "text": "jit.gl.mesh psxnode @draw_mode triangles @shader psxmat @texture psxpage psxmemory @depth_enable 1 @blend_enable 0 @cull_face 0"
    }
   },
   {
    "box": {
     "id": "g2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      515.0,
      120.0,
      22.0
     ],
     "text": "jit.matrix @adapt 1"
    }
   },
   {
    "box": {
     "id": "m2",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      545.0,
      640.0,
      22.0
     ],
     "text": "jit.gl.mesh psxnode @draw_mode triangles @shader psxmat @texture psxpage psxmemory @depth_enable 1 @blend_enable 0 @cull_face 0"
    }
   },
   {
    "box": {
     "id": "tx",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      670.0,
      475.0,
      370.0,
      22.0
     ],
     "text": "jit.gl.texture psxnode @name psxpage @rectangle 0 @filter nearest"
    }
   },
   {
    "box": {
     "id": "m3",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      585.0,
      640.0,
      22.0
     ],
     "text": "jit.gl.mesh psxnode @draw_mode triangles @shader psxsky @depth_enable 1 @blend_enable 0 @cull_face 0"
    }
   },
   {
    "box": {
     "id": "c5",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      630.0,
      440.0,
      22.0
     ],
     "text": "Low-res target, then nearest-neighbour upscale to the window"
    }
   },
   {
    "box": {
     "id": "node",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      655.0,
      430.0,
      22.0
     ],
     "text": "jit.gl.node psx @name psxnode @capture 1 @adapt 0 @dim 320 180"
    }
   },
   {
    "box": {
     "id": "low",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      690.0,
      330.0,
      22.0
     ],
     "text": "jit.gl.texture psx @name psxlow @filter nearest"
    }
   },
   {
    "box": {
     "id": "lay",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      725.0,
      130.0,
      22.0
     ],
     "text": "jit.gl.layer psx"
    }
   },
   {
    "box": {
     "id": "c6",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      500.0,
      630.0,
      400.0,
      22.0
     ],
     "text": "Resolution (exact fractions of 720p)"
    }
   },
   {
    "box": {
     "id": "r0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      500.0,
      655.0,
      100.0,
      22.0
     ],
     "text": "dim 320 180"
    }
   },
   {
    "box": {
     "id": "q0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      500.0,
      690.0,
      100.0,
      22.0
     ],
     "text": "set snap 320 180"
    }
   },
   {
    "box": {
     "id": "t0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      500.0,
      720.0,
      40.0,
      22.0
     ],
     "text": "t b"
    }
   },
   {
    "box": {
     "id": "r1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      610.0,
      655.0,
      100.0,
      22.0
     ],
     "text": "dim 640 360"
    }
   },
   {
    "box": {
     "id": "q1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      610.0,
      690.0,
      100.0,
      22.0
     ],
     "text": "set snap 640 360"
    }
   },
   {
    "box": {
     "id": "t1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      610.0,
      720.0,
      40.0,
      22.0
     ],
     "text": "t b"
    }
   },
   {
    "box": {
     "id": "c7",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      380.0,
      230.0,
      75.0,
      22.0
     ],
     "text": "Silhouette"
    }
   },
   {
    "box": {
     "id": "sil",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "patching_rect": [
      455.0,
      230.0,
      60.0,
      22.0
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "ps",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      525.0,
      230.0,
      130.0,
      22.0
     ],
     "text": "prepend set silhouette"
    }
   },
   {
    "box": {
     "id": "sb0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      670.0,
      230.0,
      30.0,
      22.0
     ],
     "text": "0."
    }
   },
   {
    "box": {
     "id": "sb1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      705.0,
      230.0,
      30.0,
      22.0
     ],
     "text": "1."
    }
   },
   {
    "box": {
     "id": "c8",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      745.0,
      230.0,
      250.0,
      22.0
     ],
     "text": "0 = lit, 1 = black shapes against the fog"
    }
   },
   {
    "box": {
     "id": "z0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      960.0,
      170.0,
      60.0,
      22.0
     ],
     "text": "set 0."
    }
   },
   {
    "box": {
     "id": "zt",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      960.0,
      140.0,
      40.0,
      22.0
     ],
     "text": "t b"
    }
   },
   {
    "box": {
     "id": "sn0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      870.0,
      75.0,
      90.0,
      22.0
     ],
     "text": "scene hangar"
    }
   },
   {
    "box": {
     "id": "sn1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      965.0,
      75.0,
      90.0,
      22.0
     ],
     "text": "scene fossils"
    }
   },
   {
    "box": {
     "id": "sn2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1065.0,
      75.0,
      90.0,
      22.0
     ],
     "text": "scene reef"
    }
   },
   {
    "box": {
     "id": "k0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      380.0,
      265.0,
      75.0,
      22.0
     ],
     "text": "Scramble"
    }
   },
   {
    "box": {
     "id": "scr",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      455.0,
      265.0,
      60.0,
      22.0
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "format": 6,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "pscr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      525.0,
      265.0,
      125.0,
      22.0
     ],
     "text": "prepend set scramble"
    }
   },
   {
    "box": {
     "id": "st",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      660.0,
      265.0,
      40.0,
      22.0
     ],
     "text": "step"
    }
   },
   {
    "box": {
     "id": "k1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      705.0,
      265.0,
      170.0,
      22.0
     ],
     "text": "click, or bang it on a beat"
    }
   },
   {
    "box": {
     "id": "k2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      880.0,
      265.0,
      40.0,
      22.0
     ],
     "text": "BPM"
    }
   },
   {
    "box": {
     "id": "bpm",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      920.0,
      265.0,
      60.0,
      22.0
     ],
     "minimum": 0.0,
     "maximum": 600.0,
     "format": 6,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "pb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      990.0,
      265.0,
      95.0,
      22.0
     ],
     "text": "prepend tempo"
    }
   },
   {
    "box": {
     "id": "k3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      380.0,
      295.0,
      75.0,
      22.0
     ],
     "text": "Cell size"
    }
   },
   {
    "box": {
     "id": "ce0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      455.0,
      295.0,
      112.0,
      22.0
     ],
     "text": "set scramble_cells 4."
    }
   },
   {
    "box": {
     "id": "ce1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      570.0,
      295.0,
      112.0,
      22.0
     ],
     "text": "set scramble_cells 8."
    }
   },
   {
    "box": {
     "id": "ce2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      685.0,
      295.0,
      112.0,
      22.0
     ],
     "text": "set scramble_cells 16."
    }
   },
   {
    "box": {
     "id": "ce3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      800.0,
      295.0,
      112.0,
      22.0
     ],
     "text": "set scramble_cells 32."
    }
   },
   {
    "box": {
     "id": "ce4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      915.0,
      295.0,
      112.0,
      22.0
     ],
     "text": "set scramble_cells 64."
    }
   },
   {
    "box": {
     "id": "sh",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1040.0,
      295.0,
      55.0,
      22.0
     ],
     "format": 6,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "psh",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1105.0,
      295.0,
      160.0,
      22.0
     ],
     "text": "prepend set scramble_shift"
    }
   },
   {
    "box": {
     "id": "pk",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1105.0,
      325.0,
      70.0,
      22.0
     ],
     "text": "pack 0. 0."
    }
   },
   {
    "box": {
     "id": "k4",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1040.0,
      325.0,
      60.0,
      22.0
     ],
     "text": "Slide"
    }
   },
   {
    "box": {
     "id": "z1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1030.0,
      170.0,
      30.0,
      22.0
     ],
     "text": "t b"
    }
   },
   {
    "box": {
     "id": "z2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1070.0,
      170.0,
      45.0,
      22.0
     ],
     "text": "set 0."
    }
   },
   {
    "box": {
     "id": "sx0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      430.0,
      105.0,
      97.0,
      22.0
     ],
     "text": "scene statues"
    }
   },
   {
    "box": {
     "id": "sx1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      535.0,
      105.0,
      97.0,
      22.0
     ],
     "text": "scene anatomy"
    }
   },
   {
    "box": {
     "id": "sx2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      640.0,
      105.0,
      97.0,
      22.0
     ],
     "text": "scene colossus"
    }
   },
   {
    "box": {
     "id": "wlk-tbb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "bang",
      "bang"
     ],
     "patching_rect": [
      20.0,
      150.0,
      40.0,
      22.0
     ],
     "text": "t b b"
    }
   },
   {
    "box": {
     "id": "wlk-w0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20.0,
      785.0,
      620.0,
      22.0
     ],
     "text": "WALK: turn on, then click the render window. WASD or arrows move, drag looks, space jumps, shift runs, F goes back to the start."
    }
   },
   {
    "box": {
     "id": "wlk-wt",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      20.0,
      813.0,
      24.0,
      24.0
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "wlk-w1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      48.0,
      814.0,
      150.0,
      22.0
     ],
     "text": "walk (off = guided)"
    }
   },
   {
    "box": {
     "id": "wlk-wp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20.0,
      847.0,
      85.0,
      22.0
     ],
     "text": "prepend walk"
    }
   },
   {
    "box": {
     "id": "wlk-kd",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      210.0,
      813.0,
      50.0,
      22.0
     ],
     "text": "key"
    }
   },
   {
    "box": {
     "id": "wlk-ku",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      335.0,
      813.0,
      50.0,
      22.0
     ],
     "text": "keyup"
    }
   },
   {
    "box": {
     "id": "wlk-md",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 5,
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      450.0,
      813.0,
      80.0,
      22.0
     ],
     "text": "modifiers 20"
    }
   },
   {
    "box": {
     "id": "wlk-pd",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      210.0,
      847.0,
      110.0,
      22.0
     ],
     "text": "prepend keydown"
    }
   },
   {
    "box": {
     "id": "wlk-pu",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      335.0,
      847.0,
      100.0,
      22.0
     ],
     "text": "prepend keyup"
    }
   },
   {
    "box": {
     "id": "wlk-ch",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      450.0,
      847.0,
      55.0,
      22.0
     ],
     "text": "change"
    }
   },
   {
    "box": {
     "id": "wlk-psp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      515.0,
      847.0,
      100.0,
      22.0
     ],
     "text": "prepend sprint"
    }
   },
   {
    "box": {
     "id": "wlk-w2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      640.0,
      789.0,
      70.0,
      22.0
     ],
     "text": "Head bob"
    }
   },
   {
    "box": {
     "id": "wlk-bb",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      "bang"
     ],
     "patching_rect": [
      710.0,
      785.0,
      55.0,
      22.0
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 4.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "wlk-pbb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      640.0,
      815.0,
      80.0,
      22.0
     ],
     "text": "prepend bob"
    }
   },
   {
    "box": {
     "id": "wlk-w3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      790.0,
      789.0,
      110.0,
      22.0
     ],
     "text": "look without drag"
    }
   },
   {
    "box": {
     "id": "wlk-il",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      900.0,
      785.0,
      24.0,
      24.0
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "wlk-pil",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      790.0,
      815.0,
      110.0,
      22.0
     ],
     "text": "prepend idlelook"
    }
   },
   {
    "box": {
     "id": "wlk-rsp",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      930.0,
      815.0,
      60.0,
      22.0
     ],
     "text": "respawn"
    }
   },
   {
    "box": {
     "id": "wlk-m1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1000.0,
      815.0,
      65.0,
      22.0
     ],
     "text": "mode fly"
    }
   },
   {
    "box": {
     "id": "wlk-m2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1075.0,
      815.0,
      75.0,
      22.0
     ],
     "text": "mode walk"
    }
   },
   {
    "box": {
     "id": "wlk-wk",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      ""
     ],
     "patching_rect": [
      20.0,
      895.0,
      700.0,
      22.0
     ],
     "text": "v8 psx.walk.js"
    }
   },
   {
    "box": {
     "id": "wlk-rt",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      260.0,
      930.0,
      160.0,
      22.0
     ],
     "text": "route step jump land"
    }
   },
   {
    "box": {
     "id": "wlk-w4",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      260.0,
      957.0,
      420.0,
      22.0
     ],
     "text": "step walk|run, jump, land <speed>: connect these to your sounds"
    }
   },
   {
    "box": {
     "id": "wlk-hra",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      700.0,
      930.0,
      65.0,
      22.0
     ],
     "text": "route scn"
    }
   },
   {
    "box": {
     "id": "wlk-hrb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      775.0,
      930.0,
      80.0,
      22.0
     ],
     "text": "route param"
    }
   },
   {
    "box": {
     "id": "wlk-lb2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      900.0,
      865.0,
      60.0,
      22.0
     ],
     "text": "loadbang"
    }
   },
   {
    "box": {
     "id": "wlk-hk",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      900.0,
      895.0,
      380.0,
      50.0
     ],
     "text": "viewsize 1280 720, hook scn pos v_pos, hook scn right v_right, hook scn up v_up, hook scn fwd v_fwd, hook scn tanfov v_tanfov, hook scn lap v_lap"
    }
   },
   {
    "box": {
     "id": "wlk-sw",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      975.0,
      865.0,
      300.0,
      22.0
     ],
     "text": "sendwindow idlemouse 1, sendwindow mousewheel 1"
    }
   },
   {
    "box": {
     "id": "ed-t",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      745.0,
      105.0,
      160.0,
      22.0
     ],
     "text": "All scenes, with your own"
    }
   },
   {
    "box": {
     "id": "ed-m",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      905.0,
      105.0,
      160.0,
      22.0
     ],
     "outlettype": [
      "int",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ed-p",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1075.0,
      105.0,
      90.0,
      22.0
     ],
     "text": "prepend scene",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ed-r",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1175.0,
      105.0,
      50.0,
      22.0
     ],
     "text": "scenes",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "wk-c0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1760.0,
      60.0,
      760.0,
      22.0
     ],
     "text": "CREDITS: right-click something for its title and creator. Hold the right button (or C) for the reticule and coloured outlines."
    }
   },
   {
    "box": {
     "id": "wk-js",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "patching_rect": [
      1760.0,
      150.0,
      560.0,
      22.0
     ],
     "text": "js psx.works.js",
     "outlettype": [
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
     "id": "wk-page",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1760.0,
      90.0,
      45.0,
      22.0
     ],
     "text": "page",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "wk-c1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1810.0,
      90.0,
      230.0,
      22.0
     ],
     "text": "open the web page of the last work"
    }
   },
   {
    "box": {
     "id": "wk-d0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      2060.0,
      90.0,
      60.0,
      22.0
     ],
     "text": "drift 0.",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "wk-d1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      2130.0,
      90.0,
      65.0,
      22.0
     ],
     "text": "drift 0.9",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "wk-c2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2200.0,
      90.0,
      140.0,
      22.0
     ],
     "text": "pull of the reticule"
    }
   },
   {
    "box": {
     "id": "wk-txt",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1760.0,
      185.0,
      760.0,
      22.0
     ],
     "text": "The last credit is shown here"
    }
   },
   {
    "box": {
     "id": "wk-mesh",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      1760.0,
      230.0,
      760.0,
      22.0
     ],
     "text": "jit.gl.mesh psx @draw_mode triangles @shader psxlabel @texture psxfont @depth_enable 0 @blend_enable 1 @blend_mode 6 7 @cull_face 0 @layer 20 @enable 0",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "wk-sh",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1760.0,
      260.0,
      330.0,
      22.0
     ],
     "text": "jit.gl.shader psx @name psxlabel @file psx.label.jxs",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "wk-tex",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1760.0,
      290.0,
      370.0,
      22.0
     ],
     "text": "jit.gl.texture psx @name psxfont @rectangle 0 @filter nearest",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "wk-lb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      2160.0,
      260.0,
      60.0,
      22.0
     ],
     "text": "loadbang",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "wk-rd",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      2160.0,
      290.0,
      115.0,
      22.0
     ],
     "text": "read psx_font.png",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "wk-rt",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      2340.0,
      150.0,
      70.0,
      22.0
     ],
     "text": "route seen",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "wk-sn",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      2340.0,
      175.0,
      85.0,
      22.0
     ],
     "text": "prepend seen",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "snd-c0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1760,
      360,
      900,
      22
     ],
     "text": "SOUND: comes on with the patch, once a scene that has any is showing. Headphones place it best. Scenes get theirs from sounds/scenes: python tools/build_sound.py"
    }
   },
   {
    "box": {
     "id": "snd-on",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1760,
      390,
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
     "id": "snd-c1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1788,
      391,
      60,
      22
     ],
     "text": "audio on"
    }
   },
   {
    "box": {
     "id": "snd-lv",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1860,
      390,
      55,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "snd-c2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1918,
      391,
      65,
      22
     ],
     "text": "loudness"
    }
   },
   {
    "box": {
     "id": "snd-plv",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1860,
      418,
      90,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend level"
    }
   },
   {
    "box": {
     "id": "snd-m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1995,
      390,
      55,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "mute 1"
    }
   },
   {
    "box": {
     "id": "snd-m1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      2055,
      390,
      55,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "mute 0"
    }
   },
   {
    "box": {
     "id": "snd-m2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      2120,
      390,
      50,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "report"
    }
   },
   {
    "box": {
     "id": "snd-c3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2173,
      391,
      185,
      22
     ],
     "text": "print what every sound is doing"
    }
   },
   {
    "box": {
     "id": "snd-m3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      2360,
      390,
      50,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "reload"
    }
   },
   {
    "box": {
     "id": "snd-c4",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2413,
      391,
      170,
      22
     ],
     "text": "after building sounds again"
    }
   },
   {
    "box": {
     "id": "snd-g0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      2850,
      390,
      60,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "glitch 0."
    }
   },
   {
    "box": {
     "id": "snd-g1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      2915,
      390,
      60,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "glitch 1."
    }
   },
   {
    "box": {
     "id": "snd-c8",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2980,
      391,
      210,
      22
     ],
     "text": "texture scramble reaches the sound"
    }
   },
   {
    "box": {
     "id": "snd-rm",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      2600,
      390,
      55,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ]
    }
   },
   {
    "box": {
     "id": "snd-prm",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      2600,
      418,
      95,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend reverb"
    }
   },
   {
    "box": {
     "id": "snd-c5",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2658,
      391,
      150,
      22
     ],
     "text": "reverb, 1 = as written"
    }
   },
   {
    "box": {
     "id": "snd-js",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 6,
     "patching_rect": [
      1760,
      455,
      900,
      22
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "v8 psx.sound.js"
    }
   },
   {
    "box": {
     "id": "snd-txt",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1760,
      482,
      900,
      22
     ],
     "text": "What is sounding is shown here"
    }
   },
   {
    "box": {
     "id": "snd-poly",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 5,
     "patching_rect": [
      1760,
      525,
      330,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal",
      "int"
     ],
     "text": "poly~ psx_voice 24"
    }
   },
   {
    "box": {
     "id": "snd-room",
     "maxclass": "newobj",
     "numinlets": 4,
     "numoutlets": 2,
     "patching_rect": [
      1760,
      560,
      330,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ psx_roomdsp"
    }
   },
   {
    "box": {
     "id": "snd-dac",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      1760,
      595,
      60,
      22
     ],
     "text": "dac~ 1 2"
    }
   },
   {
    "box": {
     "id": "snd-buf",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      2110,
      525,
      110,
      22
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ psxbank"
    }
   },
   {
    "box": {
     "id": "snd-ld",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      2110,
      560,
      55,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "loaded"
    }
   },
   {
    "box": {
     "id": "snd-r",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 1,
     "patching_rect": [
      2260,
      525,
      80,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "r psxsound"
    }
   },
   {
    "box": {
     "id": "snd-c6",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2345,
      526,
      450,
      22
     ],
     "text": "from your patch: play bell | stop bell | set bell gain 0.5 | cue storm 0.8"
    }
   },
   {
    "box": {
     "id": "snd-s",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2260,
      560,
      95,
      22
     ],
     "text": "s psxsoundout"
    }
   },
   {
    "box": {
     "id": "snd-c7",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2360,
      561,
      400,
      22
     ],
     "text": "to your patch: start bell, stop bell, scene one-bell"
    }
   },
   {
    "box": {
     "id": "snd-lb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1830,
      595,
      60,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "loadbang"
    }
   },
   {
    "box": {
     "id": "snd-l1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1900,
      595,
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
     "id": "snd-l2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1940,
      595,
      35,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "0.8"
    }
   },
   {
    "box": {
     "id": "snd-l3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1985,
      595,
      35,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "1."
    }
   },
   {
    "box": {
     "id": "sx-burst",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1105,
      265,
      45,
      22
     ],
     "text": "burst"
    }
   },
   {
    "box": {
     "id": "sx-c",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1155,
      265,
      230,
      22
     ],
     "text": "X key: tap = burst, hold = keep going"
    }
   }
  ],
  "lines": [
   {"patchline": {"source": ["mem-pu", 0], "destination": ["mem-js", 0]}},
   {"patchline": {"source": ["mem-m0", 0], "destination": ["mem-js", 0]}},
   {"patchline": {"source": ["mem-m1", 0], "destination": ["mem-js", 0]}},
   {"patchline": {"source": ["mem-a0", 0], "destination": ["mem-js", 0]}},
   {"patchline": {"source": ["mem-a1", 0], "destination": ["mem-js", 0]}},
   {"patchline": {"source": ["mem-f", 0], "destination": ["mem-js", 0]}},
   {"patchline": {"source": ["mem-sh", 0], "destination": ["mem-shp", 0]}},
   {"patchline": {"source": ["mem-shp", 0], "destination": ["mem-js", 0]}},
   {"patchline": {"source": ["mem-mi", 0], "destination": ["mem-mip", 0]}},
   {"patchline": {"source": ["mem-mip", 0], "destination": ["mem-js", 0]}},
   {"patchline": {"source": ["mem-js", 0], "destination": ["mem-tex", 0]}},
   {"patchline": {"source": ["mem-js", 0], "destination": ["mem-pw", 0]}},
   {"patchline": {"source": ["mem-js", 1], "destination": ["js", 0]}},
   {"patchline": {"source": ["mem-js", 2], "destination": ["mem-gate", 0]}},
   {"patchline": {"source": ["mem-js", 3], "destination": ["mem-txt", 0]}},
   {"patchline": {"source": ["mem-gate", 0], "destination": ["mem-rd", 0]}},
   {"patchline": {"source": ["mem-rd", 0], "destination": ["mem-js", 0]}},
   {"patchline": {"source": ["low", 0], "destination": ["mem-gate", 1]}},
   {"patchline": {"source": ["js", 12], "destination": ["mem-js", 0]}},
   {"patchline": {"source": ["g1", 0], "destination": ["mem-g1", 0]}},
   {"patchline": {"source": ["mem-g1", 0], "destination": ["mem-js", 0]}},
   {"patchline": {"source": ["cat-js", 7], "destination": ["flu-js", 0]}},
   {"patchline": {"source": ["flu-js", 5], "destination": ["snd-js", 0]}},
   {"patchline": {"source": ["flu-pa", 0], "destination": ["flu-ppa", 0]}},
   {"patchline": {"source": ["flu-on", 0], "destination": ["flu-js", 0]}},
   {"patchline": {"source": ["flu-off", 0], "destination": ["flu-js", 0]}},
   {"patchline": {"source": ["flu-gpu", 0], "destination": ["flu-js", 0]}},
   {"patchline": {"source": ["flu-cpu", 0], "destination": ["flu-js", 0]}},
   {"patchline": {"source": ["flu-re", 0], "destination": ["flu-js", 0]}},
   {"patchline": {"source": ["flu-be", 0], "destination": ["flu-js", 0]}},
   {"patchline": {"source": ["flu-ppa", 0], "destination": ["flu-js", 0]}},
   {"patchline": {"source": ["flu-js", 0], "destination": ["flu-mesh", 0]}},
   {"patchline": {"source": ["flu-js", 1], "destination": ["flu-tex", 0]}},
   {"patchline": {"source": ["flu-js", 2], "destination": ["flu-fc", 0]}},
   {"patchline": {"source": ["flu-js", 3], "destination": ["flu-mat", 0]}},
   {"patchline": {"source": ["flu-js", 4], "destination": ["flu-txt", 0]}},
   {"patchline": {"source": ["flu-fc", 6], "destination": ["flu-mesh", 0]}},
   {"patchline": {"source": ["flu-fc", 5], "destination": ["flu-df", 0]}},
   {"patchline": {"source": ["flu-df", 0], "destination": ["flu-st", 0]}},
   {"patchline": {"source": ["flu-st", 0], "destination": ["flu-js", 0]}},
   {"patchline": {"source": ["js", 0], "destination": ["flu-mat", 0]}},
   {"patchline": {"source": ["js", 11], "destination": ["flu-js", 0]}},
   {"patchline": {"source": ["cat-fe", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-aw", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-ti", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-s0", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-s1", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-s2", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-pst", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-pca", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-rp", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-p0", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-p1", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-p2", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-p3", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-p4", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-p5", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-p6", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-p7", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-p8", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-p9", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["cat-st", 0], "destination": ["cat-pst", 0]}},
   {"patchline": {"source": ["cat-ca", 0], "destination": ["cat-pca", 0]}},
   {"patchline": {"source": ["cat-js", 0], "destination": ["cat-mesh", 0]}},
   {"patchline": {"source": ["cat-js", 1], "destination": ["cat-tex", 0]}},
   {"patchline": {"source": ["cat-js", 2], "destination": ["cat-df", 0]}},
   {"patchline": {"source": ["cat-df", 0], "destination": ["js", 0]}},
   {"patchline": {"source": ["cat-js", 3], "destination": ["wlk-wk", 0]}},
   {"patchline": {"source": ["cat-js", 4], "destination": ["snd-js", 0]}},
   {"patchline": {"source": ["cat-js", 5], "destination": ["cat-txt", 0]}},
   {"patchline": {"source": ["cat-js", 6], "destination": ["cat-mat", 0]}},
   {"patchline": {"source": ["js", 0], "destination": ["cat-mat", 0]}},
   {"patchline": {"source": ["wlk-wk", 1], "destination": ["cat-rt", 0]}},
   {"patchline": {"source": ["cat-rt", 0], "destination": ["cat-pp", 0]}},
   {"patchline": {"source": ["cat-pp", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["js", 11], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["wlk-pd", 0], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["wlk-pu", 0], "destination": ["cat-js", 0]}},
   {
    "patchline": {
     "source": [
      "s1",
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
      "s2",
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
      "s3",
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
      "sp",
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
      "sq",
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
      "e0",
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
      "e1",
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
      "e2",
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
      "e3",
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
      "e4",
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
      "e5",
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
      "e6",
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
      "e7",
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
      "e8",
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
      "lb",
      0
     ],
     "destination": [
      "s1",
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
      "mat",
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
      "skm",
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
      "g1",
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
      "m1",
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
      "g2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "g2",
      0
     ],
     "destination": [
      "m2",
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
      "m2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      6
     ],
     "destination": [
      "tx",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      7
     ],
     "destination": [
      "m3",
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
      "r0",
      0
     ],
     "destination": [
      "node",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r0",
      0
     ],
     "destination": [
      "t0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t0",
      0
     ],
     "destination": [
      "q0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q0",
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
      "r1",
      0
     ],
     "destination": [
      "node",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "r1",
      0
     ],
     "destination": [
      "t1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "t1",
      0
     ],
     "destination": [
      "q1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "q1",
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
      "sb0",
      0
     ],
     "destination": [
      "sil",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sb1",
      0
     ],
     "destination": [
      "sil",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sil",
      0
     ],
     "destination": [
      "ps",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ps",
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
      "e8",
      0
     ],
     "destination": [
      "zt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "zt",
      0
     ],
     "destination": [
      "z0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "z0",
      0
     ],
     "destination": [
      "sil",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sn0",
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
      "sn1",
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
      "sn2",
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
      "scr",
      0
     ],
     "destination": [
      "pscr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pscr",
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
      "st",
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
      "bpm",
      0
     ],
     "destination": [
      "pb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pb",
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
      "ce0",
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
      "ce1",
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
      "ce2",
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
      "ce3",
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
      "ce4",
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
      "sh",
      0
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
      "psh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "psh",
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
      "e8",
      0
     ],
     "destination": [
      "z1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "z1",
      0
     ],
     "destination": [
      "z2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "z2",
      0
     ],
     "destination": [
      "scr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "z2",
      0
     ],
     "destination": [
      "bpm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "z2",
      0
     ],
     "destination": [
      "sh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sx0",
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
      "sx1",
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
      "sx2",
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
      "wlk-tbb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-tbb",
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
      "wlk-tbb",
      1
     ],
     "destination": [
      "wlk-wk",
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
      "wlk-wk",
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
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-wt",
      0
     ],
     "destination": [
      "wlk-wp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-wp",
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
      "wlk-kd",
      0
     ],
     "destination": [
      "wlk-pd",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-ku",
      0
     ],
     "destination": [
      "wlk-pu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-md",
      0
     ],
     "destination": [
      "wlk-ch",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-ch",
      0
     ],
     "destination": [
      "wlk-psp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-bb",
      0
     ],
     "destination": [
      "wlk-pbb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-il",
      0
     ],
     "destination": [
      "wlk-pil",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-pd",
      0
     ],
     "destination": [
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-pu",
      0
     ],
     "destination": [
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-psp",
      0
     ],
     "destination": [
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-pbb",
      0
     ],
     "destination": [
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-pil",
      0
     ],
     "destination": [
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-rsp",
      0
     ],
     "destination": [
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-m1",
      0
     ],
     "destination": [
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-m2",
      0
     ],
     "destination": [
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-wk",
      0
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
      "wlk-wk",
      1
     ],
     "destination": [
      "wlk-rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-wk",
      2
     ],
     "destination": [
      "wlk-hra",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-hra",
      0
     ],
     "destination": [
      "wlk-hrb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-hrb",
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
      "wlk-lb2",
      0
     ],
     "destination": [
      "wlk-hk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-lb2",
      0
     ],
     "destination": [
      "wlk-sw",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-hk",
      0
     ],
     "destination": [
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-sw",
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
      "lb",
      0
     ],
     "destination": [
      "ed-r",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ed-r",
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
      9
     ],
     "destination": [
      "ed-m",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ed-m",
      1
     ],
     "destination": [
      "ed-p",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ed-p",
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
      11
     ],
     "destination": [
      "wk-js",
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
      "wk-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-pd",
      0
     ],
     "destination": [
      "wk-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-pu",
      0
     ],
     "destination": [
      "wk-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-js",
      0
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
      "wk-js",
      1
     ],
     "destination": [
      "wk-mesh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-js",
      2
     ],
     "destination": [
      "wk-sh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-js",
      3
     ],
     "destination": [
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-js",
      4
     ],
     "destination": [
      "wk-txt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-js",
      5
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
      "wlk-wk",
      1
     ],
     "destination": [
      "wk-rt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-rt",
      0
     ],
     "destination": [
      "wk-sn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-sn",
      0
     ],
     "destination": [
      "wk-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-page",
      0
     ],
     "destination": [
      "wk-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-d0",
      0
     ],
     "destination": [
      "wk-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-d1",
      0
     ],
     "destination": [
      "wk-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-lb",
      0
     ],
     "destination": [
      "wk-rd",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk-rd",
      0
     ],
     "destination": [
      "wk-tex",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      12
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-wk",
      1
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wlk-pd",
      0
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-on",
      0
     ],
     "destination": [
      "snd-dac",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-lv",
      0
     ],
     "destination": [
      "snd-plv",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-plv",
      0
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-rm",
      0
     ],
     "destination": [
      "snd-prm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-prm",
      0
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-m0",
      0
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-m1",
      0
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-m2",
      0
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-m3",
      0
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-g0",
      0
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-g1",
      0
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-js",
      0
     ],
     "destination": [
      "snd-poly",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-js",
      1
     ],
     "destination": [
      "snd-room",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-js",
      2
     ],
     "destination": [
      "snd-buf",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-js",
      3
     ],
     "destination": [
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-js",
      4
     ],
     "destination": [
      "snd-txt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-js",
      5
     ],
     "destination": [
      "snd-s",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-buf",
      1
     ],
     "destination": [
      "snd-ld",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-ld",
      0
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-r",
      0
     ],
     "destination": [
      "snd-js",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-poly",
      0
     ],
     "destination": [
      "snd-room",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-poly",
      1
     ],
     "destination": [
      "snd-room",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-poly",
      2
     ],
     "destination": [
      "snd-room",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-poly",
      3
     ],
     "destination": [
      "snd-room",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-room",
      0
     ],
     "destination": [
      "snd-dac",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-room",
      1
     ],
     "destination": [
      "snd-dac",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-lb",
      0
     ],
     "destination": [
      "snd-l1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-lb",
      0
     ],
     "destination": [
      "snd-l2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-lb",
      0
     ],
     "destination": [
      "snd-l3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-l1",
      0
     ],
     "destination": [
      "snd-on",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-l2",
      0
     ],
     "destination": [
      "snd-lv",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "snd-l3",
      0
     ],
     "destination": [
      "snd-rm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sx-burst",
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
      "wlk-pd",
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
      "wlk-pu",
      0
     ],
     "destination": [
      "js",
      0
     ]
    }
   }
  ]
 }
}