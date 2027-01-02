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
   40,
   60,
   1420,
   980
  ],
  "boxes": [
   {
    "box": {
     "id": "t0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      12,
      900,
      22
     ],
     "text": "COLOSSUS: a creature of concrete, rebar, glass and crystal walks through a city. Click the toggle, then click the render window. Headphones, and not too loud.",
     "fontsize": 14.0
    }
   },
   {
    "box": {
     "id": "t1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      34,
      1360,
      22
     ],
     "text": "Hunt it: WASD walk, shift run, space jump over its shock waves, hold E pull, R strike, G saw when you are close, B cauldron, 1 to 0 pour, V tip it out.   Z changes sides.   Be it: WASD walk, E slam, R glass volley, G grab and throw, Q crystals, V cry, B a cauldron your size, space kicks it over.   N goes to the next map, T starts again, X tears the picture."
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
      66,
      24,
      24
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "en",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      54,
      67,
      104.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend enable"
    }
   },
   {
    "box": {
     "id": "c-on",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      92,
      50,
      22
     ],
     "text": "start"
    }
   },
   {
    "box": {
     "id": "w",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      170,
      67,
      240,
      22
     ],
     "outlettype": [
      "jit_matrix",
      "bang",
      ""
     ],
     "text": "jit.world psx @fps 60 @size 1280 720"
    }
   },
   {
    "box": {
     "id": "js",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 13,
     "patching_rect": [
      250,
      190,
      420,
      22
     ],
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
     "text": "js psx.scenes.js"
    }
   },
   {
    "box": {
     "id": "wk",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      690,
      190,
      150,
      22
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "v8 psx.walk.js"
    }
   },
   {
    "box": {
     "id": "rn",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 15,
     "patching_rect": [
      250,
      420,
      560,
      22
     ],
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
      "",
      "",
      ""
     ],
     "text": "v8 psx.ruin.js 64"
    }
   },
   {
    "box": {
     "id": "wo",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "patching_rect": [
      900,
      190,
      200,
      22
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "js psx.works.js"
    }
   },
   {
    "box": {
     "id": "lb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      430,
      67,
      66.4,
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
     "id": "df",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      500,
      67,
      66.4,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "deferlow"
    }
   },
   {
    "box": {
     "id": "sw",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      560,
      67,
      300,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "sendwindow idlemouse 1, sendwindow mousewheel 1"
    }
   },
   {
    "box": {
     "id": "hk",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      690,
      150,
      700,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "viewsize 1280 720, hook scn pos v_pos, hook scn right v_right, hook scn up v_up, hook scn fwd v_fwd, hook scn tanfov v_tanfov, hook scn lap v_lap"
    }
   },
   {
    "box": {
     "id": "first",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      250,
      150,
      210,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scene hulk-city, walk 1"
    }
   },
   {
    "box": {
     "id": "kd",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 4,
     "patching_rect": [
      900,
      67,
      36,
      22
     ],
     "outlettype": [
      "int",
      "int",
      "int",
      "int"
     ],
     "text": "key"
    }
   },
   {
    "box": {
     "id": "ku",
     "maxclass": "newobj",
     "numinlets": 0,
     "numoutlets": 4,
     "patching_rect": [
      1010,
      67,
      47.5,
      22
     ],
     "outlettype": [
      "int",
      "int",
      "int",
      "int"
     ],
     "text": "keyup"
    }
   },
   {
    "box": {
     "id": "md",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 5,
     "patching_rect": [
      1120,
      67,
      91.6,
      22
     ],
     "outlettype": [
      "int",
      "int",
      "int",
      "int",
      "int"
     ],
     "text": "modifiers 20"
    }
   },
   {
    "box": {
     "id": "pd",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      900,
      97,
      110.5,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend keydown"
    }
   },
   {
    "box": {
     "id": "pu",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1010,
      97,
      97.89999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend keyup"
    }
   },
   {
    "box": {
     "id": "ch",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      1120,
      97,
      53.8,
      22
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "change"
    }
   },
   {
    "box": {
     "id": "ps",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1180,
      97,
      104.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend sprint"
    }
   },
   {
    "box": {
     "id": "cam",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      690,
      230,
      360,
      22
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "jit.gl.camera psxnode @tripod 0 @locklook 0 @lens_angle 50"
    }
   },
   {
    "box": {
     "id": "rs",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      870,
      230,
      72.69999999999999,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "route scn"
    }
   },
   {
    "box": {
     "id": "rp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      940,
      230,
      85.3,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "route param"
    }
   },
   {
    "box": {
     "id": "sn",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1060,
      150,
      79.0,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "route seen"
    }
   },
   {
    "box": {
     "id": "sp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1140,
      150,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend seen"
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
      270,
      340,
      22
     ],
     "outlettype": [
      "",
      ""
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
     "patching_rect": [
      20,
      296,
      320,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.shader psxnode @name psxsky @file psx.sky.jxs"
    }
   },
   {
    "box": {
     "id": "g1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      380,
      270,
      135.7,
      22
     ],
     "outlettype": [
      "",
      ""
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
     "patching_rect": [
      510,
      270,
      560,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh psxnode @shader psxmat @texture psxpage @draw_mode triangles @depth_enable 1 @blend_enable 0 @cull_face 0"
    }
   },
   {
    "box": {
     "id": "g2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      380,
      296,
      135.7,
      22
     ],
     "outlettype": [
      "",
      ""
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
     "patching_rect": [
      510,
      296,
      560,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh psxnode @shader psxmat @texture psxpage @draw_mode triangles @depth_enable 1 @blend_enable 0 @cull_face 0"
    }
   },
   {
    "box": {
     "id": "m3",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      510,
      322,
      480,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh psxnode @shader psxsky @draw_mode triangles @depth_enable 1 @blend_enable 0 @cull_face 0"
    }
   },
   {
    "box": {
     "id": "tx",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      322,
      380,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture psxnode @name psxpage @rectangle 0 @filter nearest"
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
      130,
      220,
      22
     ],
     "outlettype": [
      "",
      "",
      ""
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
     "patching_rect": [
      20,
      160,
      220,
      22
     ],
     "outlettype": [
      "",
      ""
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
     "patching_rect": [
      20,
      190,
      116.8,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.layer psx"
    }
   },
   {
    "box": {
     "id": "rm",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      470,
      340,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.shader psxnode @name psxruinmat @file psx.ruin.jxs"
    }
   },
   {
    "box": {
     "id": "rt",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      496,
      460,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture psxnode @name ruinstatepage @rectangle 0 @filter nearest @type float32"
    }
   },
   {
    "box": {
     "id": "r1",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      510,
      470,
      600,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh psxnode @shader psxruinmat @texture ruinstatepage @draw_mode triangles @depth_enable 1 @blend_enable 0 @cull_face 0"
    }
   },
   {
    "box": {
     "id": "r2",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      510,
      496,
      600,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh psxnode @shader psxruinmat @texture ruinstatepage @draw_mode triangles @depth_enable 1 @blend_enable 0 @cull_face 0"
    }
   },
   {
    "box": {
     "id": "hs",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      522,
      320,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.shader psx @name psxruinhud @file psx.label.jxs"
    }
   },
   {
    "box": {
     "id": "hm",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      510,
      522,
      760,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh psx @draw_mode triangles @shader psxruinhud @texture psxfont @depth_enable 0 @blend_enable 1 @blend_mode 6 7 @cull_face 0 @layer 19"
    }
   },
   {
    "box": {
     "id": "ft",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      548,
      350,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture psx @name psxfont @rectangle 0 @filter nearest"
    }
   },
   {
    "box": {
     "id": "fr",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      380,
      548,
      123.1,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "read psx_font.png"
    }
   },
   {
    "box": {
     "id": "gt",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      574,
      370,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture psxnode @name psxgate @rectangle 0 @filter nearest"
    }
   },
   {
    "box": {
     "id": "gg",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      510,
      574,
      135.7,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.matrix @adapt 1"
    }
   },
   {
    "box": {
     "id": "gm",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      640,
      574,
      560,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh psxnode @shader psxmat @texture psxgate @enable 0 @draw_mode triangles @depth_enable 1 @blend_enable 0 @cull_face 0"
    }
   },
   {
    "box": {
     "id": "gr",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      400,
      574,
      123.1,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "read psx_gate.png"
    }
   },
   {
    "box": {
     "id": "gj",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      510,
      600,
      160.9,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "read psx_gate.jxf, bang"
    }
   },
   {
    "box": {
     "id": "txt",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      250,
      448,
      560,
      22
     ],
     "text": "What happens is shown here"
    }
   },
   {
    "box": {
     "id": "wm",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      510,
      348,
      760,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh psx @draw_mode triangles @shader psxlabel @texture psxfont @depth_enable 0 @blend_enable 1 @blend_mode 6 7 @cull_face 0 @layer 20 @enable 0"
    }
   },
   {
    "box": {
     "id": "ws",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      348,
      320,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.shader psx @name psxlabel @file psx.label.jxs"
    }
   },
   {
    "box": {
     "id": "c-snd",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      626,
      520,
      22
     ],
     "text": "SOUND: gen~ devices made from gen/ruin_*.gen. One voice of poly~ for each object."
    }
   },
   {
    "box": {
     "id": "po",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 5,
     "patching_rect": [
      20,
      652,
      300,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal",
      "int"
     ],
     "text": "poly~ psx_ruinvoice 64 @parallel 1"
    }
   },
   {
    "box": {
     "id": "fa",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      340,
      652,
      220,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~ psx_ruinfalldsp"
    }
   },
   {
    "box": {
     "id": "st",
     "maxclass": "newobj",
     "numinlets": 4,
     "numoutlets": 2,
     "patching_rect": [
      20,
      688,
      300,
      22
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~ psx_ruinstreetdsp"
    }
   },
   {
    "box": {
     "id": "da",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      20,
      724,
      66.4,
      22
     ],
     "text": "dac~ 1 2"
    }
   },
   {
    "box": {
     "id": "b0",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      580,
      652,
      182,
      22
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ ruinform @samps 139000"
    }
   },
   {
    "box": {
     "id": "b1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      770,
      652,
      182,
      22
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ ruinstate @samps 8200"
    }
   },
   {
    "box": {
     "id": "b2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      580,
      678,
      182,
      22
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ ruindrop @samps 1600"
    }
   },
   {
    "box": {
     "id": "b3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      770,
      678,
      182,
      22
     ],
     "outlettype": [
      "float",
      "bang"
     ],
     "text": "buffer~ ruinchunks @samps 800"
    }
   },
   {
    "box": {
     "id": "au",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      100,
      724,
      24,
      24
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "c-au",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      126,
      725,
      50,
      22
     ],
     "text": "audio"
    }
   },
   {
    "box": {
     "id": "a1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      180,
      724,
      36,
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
     "id": "ds",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 5,
     "patching_rect": [
      230,
      724,
      72.69999999999999,
      22
     ],
     "outlettype": [
      "int",
      "float",
      "int",
      "int",
      "int"
     ],
     "text": "dspstate~"
    }
   },
   {
    "box": {
     "id": "dr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      320,
      724,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend rate"
    }
   },
   {
    "box": {
     "id": "sc",
     "maxclass": "spectroscope~",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      980,
      630,
      400,
      120
     ],
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ro",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      580,
      724,
      41.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "open"
    }
   },
   {
    "box": {
     "id": "rg",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      626,
      724,
      24,
      24
     ],
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "rf",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      660,
      724,
      85.3,
      22
     ],
     "outlettype": [
      "signal"
     ],
     "text": "sfrecord~ 2"
    }
   },
   {
    "box": {
     "id": "c-rec",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      750,
      725,
      230,
      22
     ],
     "text": "record: open a file, then switch on"
    }
   },
   {
    "box": {
     "id": "c-pr",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      790,
      56,
      22
     ],
     "text": "Preset"
    }
   },
   {
    "box": {
     "id": "up",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      70,
      790,
      190,
      22
     ],
     "outlettype": [
      "int",
      "",
      ""
     ],
     "items": [
      "Party wall",
      ",",
      "Suspension bridge",
      ",",
      "Greenhouse",
      ",",
      "Ripping linen",
      ",",
      "City block",
      ",",
      "It will not fall",
      ",",
      "Wooden ship",
      ",",
      "Gravel organ",
      ",",
      "Lead glass",
      ",",
      "Ringing rubber",
      ",",
      "Barbed net",
      ",",
      "Buckling roof"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "ur",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      270,
      790,
      104.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend preset"
    }
   },
   {
    "box": {
     "id": "l-form",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      822,
      86,
      22
     ],
     "text": "Shape"
    }
   },
   {
    "box": {
     "id": "m-form-0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      104,
      822,
      66.4,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "form own"
    }
   },
   {
    "box": {
     "id": "m-form-1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      176.4,
      822,
      72.69999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "form line"
    }
   },
   {
    "box": {
     "id": "m-form-2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      255.1,
      822,
      72.69999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "form ring"
    }
   },
   {
    "box": {
     "id": "m-form-3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      333.79999999999995,
      822,
      72.69999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "form grid"
    }
   },
   {
    "box": {
     "id": "m-form-4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      412.5,
      822,
      66.4,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "form web"
    }
   },
   {
    "box": {
     "id": "m-form-5",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      484.9,
      822,
      79.0,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "form grain"
    }
   },
   {
    "box": {
     "id": "l-allof",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      848,
      86,
      22
     ],
     "text": "Everything is"
    }
   },
   {
    "box": {
     "id": "m-allof-0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      104,
      848,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "allof cable"
    }
   },
   {
    "box": {
     "id": "m-allof-1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      195.3,
      848,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "allof rebar"
    }
   },
   {
    "box": {
     "id": "m-allof-2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      286.6,
      848,
      79.0,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "allof slab"
    }
   },
   {
    "box": {
     "id": "m-allof-3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      371.6,
      848,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "allof timber"
    }
   },
   {
    "box": {
     "id": "m-allof-4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      469.2,
      848,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "allof glass"
    }
   },
   {
    "box": {
     "id": "m-allof-5",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      560.5,
      848,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "allof sheet"
    }
   },
   {
    "box": {
     "id": "l-surface",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      874,
      86,
      22
     ],
     "text": "Falls on"
    }
   },
   {
    "box": {
     "id": "m-surface-0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      104,
      874,
      110.5,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "surface asphalt"
    }
   },
   {
    "box": {
     "id": "m-surface-1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      220.5,
      874,
      116.8,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "surface concrete"
    }
   },
   {
    "box": {
     "id": "m-surface-2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      343.3,
      874,
      97.89999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "surface steel"
    }
   },
   {
    "box": {
     "id": "m-surface-3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      447.2,
      874,
      104.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "surface boards"
    }
   },
   {
    "box": {
     "id": "m-surface-4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      557.4,
      874,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "surface car"
    }
   },
   {
    "box": {
     "id": "m-surface-5",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      648.7,
      874,
      116.8,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "surface skylight"
    }
   },
   {
    "box": {
     "id": "m-surface-6",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      771.5,
      874,
      104.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "surface puddle"
    }
   },
   {
    "box": {
     "id": "m-surface-7",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      881.7,
      874,
      104.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "surface rubble"
    }
   },
   {
    "box": {
     "id": "l-chunks",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      900,
      86,
      22
     ],
     "text": "Chunks are"
    }
   },
   {
    "box": {
     "id": "m-chunks-0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      104,
      900,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "chunks same"
    }
   },
   {
    "box": {
     "id": "m-chunks-1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      195.3,
      900,
      110.5,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "chunks concrete"
    }
   },
   {
    "box": {
     "id": "m-chunks-2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      311.8,
      900,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "chunks brick"
    }
   },
   {
    "box": {
     "id": "m-chunks-3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      409.4,
      900,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "chunks steel"
    }
   },
   {
    "box": {
     "id": "m-chunks-4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      507.0,
      900,
      97.89999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "chunks timber"
    }
   },
   {
    "box": {
     "id": "m-chunks-5",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      610.9,
      900,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "chunks glass"
    }
   },
   {
    "box": {
     "id": "m-chunks-6",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      708.5,
      900,
      79.0,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "chunks ice"
    }
   },
   {
    "box": {
     "id": "m-chunks-7",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      793.5,
      900,
      97.89999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "chunks rubber"
    }
   },
   {
    "box": {
     "id": "l-action",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      926,
      86,
      22
     ],
     "text": "MIDI notes"
    }
   },
   {
    "box": {
     "id": "m-action-0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      104,
      926,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "action pull"
    }
   },
   {
    "box": {
     "id": "m-action-1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      195.3,
      926,
      97.89999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "action strike"
    }
   },
   {
    "box": {
     "id": "m-action-2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      299.2,
      926,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "action grind"
    }
   },
   {
    "box": {
     "id": "do0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      380,
      776,
      66.4,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "collapse"
    }
   },
   {
    "box": {
     "id": "do1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      454.4,
      776,
      60.1,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "rebuild"
    }
   },
   {
    "box": {
     "id": "do2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      522.5,
      776,
      41.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "drop"
    }
   },
   {
    "box": {
     "id": "do3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      571.7,
      776,
      53.8,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "invent"
    }
   },
   {
    "box": {
     "id": "do4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      633.5,
      776,
      41.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "real"
    }
   },
   {
    "box": {
     "id": "do5",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      682.7,
      776,
      41.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "hush"
    }
   },
   {
    "box": {
     "id": "do6",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      731.9000000000001,
      776,
      60.1,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "latch 1"
    }
   },
   {
    "box": {
     "id": "do7",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      800.0000000000001,
      776,
      60.1,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "latch 0"
    }
   },
   {
    "box": {
     "id": "ni",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      500,
      926,
      53.8,
      22
     ],
     "outlettype": [
      "int",
      "int",
      "int"
     ],
     "text": "notein"
    }
   },
   {
    "box": {
     "id": "np",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      560,
      926,
      72.69999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pack 0 0."
    }
   },
   {
    "box": {
     "id": "nn",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      630,
      926,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend note"
    }
   },
   {
    "box": {
     "id": "nv",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      500,
      900,
      53.8,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "/ 127."
    }
   },
   {
    "box": {
     "id": "c1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      500,
      952,
      60.1,
      22
     ],
     "outlettype": [
      "int",
      "int"
     ],
     "text": "ctlin 1"
    }
   },
   {
    "box": {
     "id": "c2",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      560,
      952,
      53.8,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "/ 127."
    }
   },
   {
    "box": {
     "id": "c3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      620,
      952,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend load"
    }
   },
   {
    "box": {
     "id": "c-cc",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      720,
      952,
      206,
      22
     ],
     "text": "mod wheel = load, pedal = latch"
    }
   },
   {
    "box": {
     "id": "c4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      920,
      952,
      66.4,
      22
     ],
     "outlettype": [
      "int",
      "int"
     ],
     "text": "ctlin 64"
    }
   },
   {
    "box": {
     "id": "c5",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      990,
      952,
      41.2,
      22
     ],
     "outlettype": [
      "int"
     ],
     "text": "> 63"
    }
   },
   {
    "box": {
     "id": "c6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1040,
      952,
      97.89999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend latch"
    }
   },
   {
    "box": {
     "id": "rc",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 25,
     "patching_rect": [
      20,
      988,
      1100,
      22
     ],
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
     "text": "route stiff dens thick tens fric irr loose nl load brittle repair tuning scale unreal coupling tremor debris size height gravity crumble bounce street volume"
    }
   },
   {
    "box": {
     "id": "c-g0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1020,
      300,
      22
     ],
     "text": "STRUCTURE: 0.5 is the real material"
    }
   },
   {
    "box": {
     "id": "k-stiff",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1044,
      104,
      22
     ],
     "text": "Stiffness"
    }
   },
   {
    "box": {
     "id": "f-stiff",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-stiff",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend stiff"
    }
   },
   {
    "box": {
     "id": "s-stiff",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      82,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-dens",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      132,
      1044,
      104,
      22
     ],
     "text": "Density"
    }
   },
   {
    "box": {
     "id": "f-dens",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      132,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-dens",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      132,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend dens"
    }
   },
   {
    "box": {
     "id": "s-dens",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      194,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-thick",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      244,
      1044,
      104,
      22
     ],
     "text": "Thickness"
    }
   },
   {
    "box": {
     "id": "f-thick",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      244,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-thick",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      244,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend thick"
    }
   },
   {
    "box": {
     "id": "s-thick",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      306,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-tens",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      356,
      1044,
      104,
      22
     ],
     "text": "Tension"
    }
   },
   {
    "box": {
     "id": "f-tens",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      356,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-tens",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      356,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend tens"
    }
   },
   {
    "box": {
     "id": "s-tens",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      418,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-fric",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1122,
      104,
      22
     ],
     "text": "Friction"
    }
   },
   {
    "box": {
     "id": "f-fric",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-fric",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend fric"
    }
   },
   {
    "box": {
     "id": "s-fric",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      82,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-irr",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      132,
      1122,
      104,
      22
     ],
     "text": "Irregular"
    }
   },
   {
    "box": {
     "id": "f-irr",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      132,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-irr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      132,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend irr"
    }
   },
   {
    "box": {
     "id": "s-irr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      194,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-loose",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      244,
      1122,
      104,
      22
     ],
     "text": "Looseness"
    }
   },
   {
    "box": {
     "id": "f-loose",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      244,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-loose",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      244,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend loose"
    }
   },
   {
    "box": {
     "id": "s-loose",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      306,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-nl",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      356,
      1122,
      104,
      22
     ],
     "text": "Stretch"
    }
   },
   {
    "box": {
     "id": "f-nl",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      356,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-nl",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      356,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend nl"
    }
   },
   {
    "box": {
     "id": "s-nl",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      418,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "c-g1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      480,
      1020,
      300,
      22
     ],
     "text": "BEHAVIOUR"
    }
   },
   {
    "box": {
     "id": "k-load",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      480,
      1044,
      104,
      22
     ],
     "text": "Load"
    }
   },
   {
    "box": {
     "id": "f-load",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      480,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-load",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      480,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend load"
    }
   },
   {
    "box": {
     "id": "s-load",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      542,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-brittle",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      592,
      1044,
      104,
      22
     ],
     "text": "Brittleness"
    }
   },
   {
    "box": {
     "id": "f-brittle",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      592,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-brittle",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      592,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend brittle"
    }
   },
   {
    "box": {
     "id": "s-brittle",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      654,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-repair",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      704,
      1044,
      104,
      22
     ],
     "text": "Repair"
    }
   },
   {
    "box": {
     "id": "f-repair",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      704,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-repair",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      704,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend repair"
    }
   },
   {
    "box": {
     "id": "s-repair",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      766,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-tuning",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      816,
      1044,
      104,
      22
     ],
     "text": "Key tracking"
    }
   },
   {
    "box": {
     "id": "f-tuning",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      816,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-tuning",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      816,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend tuning"
    }
   },
   {
    "box": {
     "id": "s-tuning",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      878,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-scale",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      480,
      1122,
      104,
      22
     ],
     "text": "Scale"
    }
   },
   {
    "box": {
     "id": "f-scale",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      480,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-scale",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      480,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend scale"
    }
   },
   {
    "box": {
     "id": "s-scale",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      542,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-unreal",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      592,
      1122,
      104,
      22
     ],
     "text": "Unreality"
    }
   },
   {
    "box": {
     "id": "f-unreal",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      592,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-unreal",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      592,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend unreal"
    }
   },
   {
    "box": {
     "id": "s-unreal",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      654,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-coupling",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      704,
      1122,
      104,
      22
     ],
     "text": "Coupling"
    }
   },
   {
    "box": {
     "id": "f-coupling",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      704,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-coupling",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      704,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend coupling"
    }
   },
   {
    "box": {
     "id": "s-coupling",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      766,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-tremor",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      816,
      1122,
      104,
      22
     ],
     "text": "Tremor"
    }
   },
   {
    "box": {
     "id": "f-tremor",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      816,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-tremor",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      816,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend tremor"
    }
   },
   {
    "box": {
     "id": "s-tremor",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      878,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "c-g2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      940,
      1020,
      300,
      22
     ],
     "text": "DEBRIS AND PLACE"
    }
   },
   {
    "box": {
     "id": "k-debris",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      940,
      1044,
      104,
      22
     ],
     "text": "Amount"
    }
   },
   {
    "box": {
     "id": "f-debris",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      940,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-debris",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      940,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend debris"
    }
   },
   {
    "box": {
     "id": "s-debris",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1002,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-size",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1052,
      1044,
      104,
      22
     ],
     "text": "Largest chunk"
    }
   },
   {
    "box": {
     "id": "f-size",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1052,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-size",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1052,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend size"
    }
   },
   {
    "box": {
     "id": "s-size",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1114,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-height",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1164,
      1044,
      104,
      22
     ],
     "text": "Fall height"
    }
   },
   {
    "box": {
     "id": "f-height",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1164,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-height",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1164,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend height"
    }
   },
   {
    "box": {
     "id": "s-height",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1226,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-gravity",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1276,
      1044,
      104,
      22
     ],
     "text": "Gravity"
    }
   },
   {
    "box": {
     "id": "f-gravity",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1276,
      1064,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-gravity",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1276,
      1088,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend gravity"
    }
   },
   {
    "box": {
     "id": "s-gravity",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1338,
      1064,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-crumble",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      940,
      1122,
      104,
      22
     ],
     "text": "Crumble"
    }
   },
   {
    "box": {
     "id": "f-crumble",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      940,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-crumble",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      940,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend crumble"
    }
   },
   {
    "box": {
     "id": "s-crumble",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1002,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-bounce",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1052,
      1122,
      104,
      22
     ],
     "text": "Bounce"
    }
   },
   {
    "box": {
     "id": "f-bounce",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1052,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-bounce",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1052,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend bounce"
    }
   },
   {
    "box": {
     "id": "s-bounce",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1114,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-street",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1164,
      1122,
      104,
      22
     ],
     "text": "Street"
    }
   },
   {
    "box": {
     "id": "f-street",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1164,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-street",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1164,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend street"
    }
   },
   {
    "box": {
     "id": "s-street",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1226,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "k-volume",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1276,
      1122,
      104,
      22
     ],
     "text": "Volume"
    }
   },
   {
    "box": {
     "id": "f-volume",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1276,
      1142,
      60,
      22
     ],
     "outlettype": [
      "",
      "bang"
     ],
     "format": 6,
     "minimum": 0.0,
     "maximum": 1.0,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "p-volume",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1276,
      1166,
      96,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend volume"
    }
   },
   {
    "box": {
     "id": "s-volume",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1338,
      1142,
      44,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend set",
     "fontsize": 8.0
    }
   },
   {
    "box": {
     "id": "tb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      250,
      100,
      110,
      22
     ],
     "outlettype": [
      "bang",
      "bang",
      "bang",
      "bang"
     ],
     "text": "t b b b b"
    }
   },
   {
    "box": {
     "id": "hu",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 7,
     "patching_rect": [
      820,
      420,
      300,
      22
     ],
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "text": "v8 psx.hulk.js"
    }
   },
   {
    "box": {
     "id": "hg",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 4,
     "patching_rect": [
      20,
      600,
      200,
      22
     ],
     "outlettype": [
      "signal",
      "signal",
      "signal",
      "signal"
     ],
     "text": "gen~ psx_hulkdsp"
    }
   },
   {
    "box": {
     "id": "hc0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      380,
      736,
      66.4,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "cry call"
    }
   },
   {
    "box": {
     "id": "hc1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      454,
      736,
      66.4,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "cry roar"
    }
   },
   {
    "box": {
     "id": "hc2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      528,
      736,
      66.4,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "cry pain"
    }
   },
   {
    "box": {
     "id": "hc3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      602,
      736,
      72.69999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "cry death"
    }
   },
   {
    "box": {
     "id": "re",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      1060,
      176,
      110.5,
      22
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "route reins pot"
    }
   },
   {
    "box": {
     "id": "ri",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1140,
      176,
      97.89999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend steer"
    }
   },
   {
    "box": {
     "id": "h1",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      820,
      448,
      560,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh psxnode @shader psxruinmat @texture ruinstatepage @draw_mode triangles @depth_enable 1 @blend_enable 0 @cull_face 0"
    }
   },
   {
    "box": {
     "id": "h2",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      1120,
      474,
      290,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh psx @draw_mode triangles @shader psxruinhud @texture psxfont @depth_enable 0 @blend_enable 1 @blend_mode 6 7 @cull_face 0 @layer 18"
    }
   },
   {
    "box": {
     "id": "pot-cj",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 9,
     "patching_rect": [
      820,
      500,
      300,
      22
     ],
     "outlettype": [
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
     "text": "v8 psx.cauldron.js"
    }
   },
   {
    "box": {
     "id": "pot-cp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1060,
      202,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend pot"
    }
   },
   {
    "box": {
     "id": "pot-c1",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      820,
      526,
      560,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.mesh psxnode @shader psxpotmat @texture psxpot @draw_mode triangles @depth_enable 1 @blend_enable 0 @cull_face 0 @enable 0"
    }
   },
   {
    "box": {
     "id": "pot-c2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      820,
      552,
      380,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.texture psxnode @name psxpot @rectangle 0 @filter nearest"
    }
   },
   {
    "box": {
     "id": "pot-c3",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      820,
      578,
      360,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "jit.gl.shader psxnode @name psxpotmat @file psx.material.jxs"
    }
   },
   {
    "box": {
     "id": "pot-cd",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1200,
      552,
      66.4,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "deferlow"
    }
   },
   {
    "box": {
     "id": "pot-cb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1130,
      500,
      79.0,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "route brew"
    }
   },
   {
    "box": {
     "id": "pot-cw",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1210,
      500,
      104.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend brewed"
    }
   },
   {
    "box": {
     "id": "pot-cs",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1130,
      474,
      72.69999999999999,
      22
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "route set"
    }
   },
   {
    "box": {
     "id": "pot-cq",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1210,
      474,
      110.5,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend potsays"
    }
   },
   {
    "box": {
     "id": "c-pot",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      818,
      68,
      22
     ],
     "text": "Cauldron"
    }
   },
   {
    "box": {
     "id": "pot-k0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      90,
      818,
      47.5,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "fetch"
    }
   },
   {
    "box": {
     "id": "pot-k1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      174,
      818,
      36,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "tip"
    }
   },
   {
    "box": {
     "id": "pot-k2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      258,
      818,
      41.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "away"
    }
   },
   {
    "box": {
     "id": "pot-k3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      342,
      818,
      72.69999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "stir auto"
    }
   },
   {
    "box": {
     "id": "pot-k4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      426,
      818,
      72.69999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "stir look"
    }
   },
   {
    "box": {
     "id": "pot-p0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      90,
      844,
      129.39999999999998,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pour slime_green 2"
    }
   },
   {
    "box": {
     "id": "pot-p1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      240,
      844,
      123.1,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pour violet_goo 2"
    }
   },
   {
    "box": {
     "id": "pot-p2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      390,
      844,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pour ember 2"
    }
   },
   {
    "box": {
     "id": "pot-p3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      540,
      844,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pour pearl 2"
    }
   },
   {
    "box": {
     "id": "pot-p4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      690,
      844,
      116.8,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pour chocolate 2"
    }
   },
   {
    "box": {
     "id": "pot-p5",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      90,
      868,
      104.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pour ganache 2"
    }
   },
   {
    "box": {
     "id": "pot-p6",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      240,
      868,
      104.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pour caramel 2"
    }
   },
   {
    "box": {
     "id": "pot-p7",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      390,
      868,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pour milk 2"
    }
   },
   {
    "box": {
     "id": "pot-p8",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      540,
      868,
      97.89999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pour nougat 2"
    }
   },
   {
    "box": {
     "id": "pot-p9",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      690,
      868,
      148.29999999999998,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "pour milk_chocolate 2"
    }
   },
   {
    "box": {
     "id": "c-test",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      898,
      62,
      22
     ],
     "text": "Testing"
    }
   },
   {
    "box": {
     "id": "test-c0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      90,
      898,
      123.1,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scene hulk-ground"
    }
   },
   {
    "box": {
     "id": "test-c1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      220,
      898,
      110.5,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "scene hulk-city"
    }
   },
   {
    "box": {
     "id": "test-a0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      360,
      898,
      79.0,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "visit town"
    }
   },
   {
    "box": {
     "id": "test-a1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      444,
      898,
      79.0,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "visit yard"
    }
   },
   {
    "box": {
     "id": "test-a2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      528,
      898,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "visit works"
    }
   },
   {
    "box": {
     "id": "test-a3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      612,
      898,
      79.0,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "visit park"
    }
   },
   {
    "box": {
     "id": "test-a4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      696,
      898,
      66.4,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "freeze 1"
    }
   },
   {
    "box": {
     "id": "test-a5",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      780,
      898,
      66.4,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "freeze 0"
    }
   },
   {
    "box": {
     "id": "test-a6",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      864,
      898,
      53.8,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "safe 1"
    }
   },
   {
    "box": {
     "id": "test-a7",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      948,
      898,
      53.8,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "safe 0"
    }
   },
   {
    "box": {
     "id": "test-a8",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1032,
      898,
      47.5,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "stats"
    }
   },
   {
    "box": {
     "id": "test-b0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      90,
      924,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "smash shinL"
    }
   },
   {
    "box": {
     "id": "test-b1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      200,
      924,
      79.0,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "smash armR"
    }
   },
   {
    "box": {
     "id": "test-b2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      310,
      924,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "smash chest"
    }
   },
   {
    "box": {
     "id": "test-b3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      420,
      924,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "smash crown"
    }
   },
   {
    "box": {
     "id": "test-b4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      530,
      924,
      85.3,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "set speed 9"
    }
   },
   {
    "box": {
     "id": "test-b5",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      640,
      924,
      97.89999999999999,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "set speed 4.4"
    }
   },
   {
    "box": {
     "id": "c-side",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      762,
      44,
      22
     ],
     "text": "Side"
    }
   },
   {
    "box": {
     "id": "hs0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      70,
      762,
      104.2,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "side_to hunter"
    }
   },
   {
    "box": {
     "id": "hs1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      162,
      762,
      91.6,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "side_to hulk"
    }
   },
   {
    "box": {
     "id": "hs2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      254,
      762,
      47.5,
      22
     ],
     "outlettype": [
      ""
     ],
     "text": "again"
    }
   }
  ],
  "lines": [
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
      "wk",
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
      "wo",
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
      "df",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "df",
      0
     ],
     "destination": [
      "sw",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sw",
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
      "df",
      0
     ],
     "destination": [
      "hk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hk",
      0
     ],
     "destination": [
      "wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "df",
      0
     ],
     "destination": [
      "first",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "first",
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
      "kd",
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
      "ku",
      0
     ],
     "destination": [
      "pu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "md",
      0
     ],
     "destination": [
      "ch",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ch",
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
      "wk",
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
      "wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pu",
      0
     ],
     "destination": [
      "wk",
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
      "pu",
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
      "pd",
      0
     ],
     "destination": [
      "wo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pu",
      0
     ],
     "destination": [
      "wo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk",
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
      "wk",
      2
     ],
     "destination": [
      "rs",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rs",
      0
     ],
     "destination": [
      "rp",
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
      "js",
      8
     ],
     "destination": [
      "wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wk",
      1
     ],
     "destination": [
      "sn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sn",
      0
     ],
     "destination": [
      "sp",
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
      "wo",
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
      "js",
      0
     ],
     "destination": [
      "rn",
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
      "rn",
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
      "wo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wo",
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
      "df",
      0
     ],
     "destination": [
      "fr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fr",
      0
     ],
     "destination": [
      "ft",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "df",
      0
     ],
     "destination": [
      "gr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "df",
      0
     ],
     "destination": [
      "gj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gr",
      0
     ],
     "destination": [
      "gt",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gj",
      0
     ],
     "destination": [
      "gg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gg",
      0
     ],
     "destination": [
      "gm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rn",
      3
     ],
     "destination": [
      "rm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rn",
      4
     ],
     "destination": [
      "r1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rn",
      5
     ],
     "destination": [
      "r2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rn",
      6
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
      "rn",
      7
     ],
     "destination": [
      "wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rn",
      8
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
      "rn",
      9
     ],
     "destination": [
      "hm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rn",
      12
     ],
     "destination": [
      "gm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rn",
      13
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
      "wo",
      1
     ],
     "destination": [
      "wm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wo",
      2
     ],
     "destination": [
      "ws",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wo",
      3
     ],
     "destination": [
      "wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "wo",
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
      "rn",
      0
     ],
     "destination": [
      "po",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rn",
      1
     ],
     "destination": [
      "fa",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rn",
      2
     ],
     "destination": [
      "st",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "po",
      0
     ],
     "destination": [
      "st",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fa",
      0
     ],
     "destination": [
      "st",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "po",
      1
     ],
     "destination": [
      "st",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fa",
      1
     ],
     "destination": [
      "st",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "po",
      2
     ],
     "destination": [
      "st",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fa",
      2
     ],
     "destination": [
      "st",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "po",
      3
     ],
     "destination": [
      "st",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "fa",
      3
     ],
     "destination": [
      "st",
      3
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
      "da",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st",
      1
     ],
     "destination": [
      "da",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "au",
      0
     ],
     "destination": [
      "da",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "df",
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
      "au",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ds",
      1
     ],
     "destination": [
      "dr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "dr",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "df",
      0
     ],
     "destination": [
      "ds",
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
      "sc",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ro",
      0
     ],
     "destination": [
      "rf",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rg",
      0
     ],
     "destination": [
      "rf",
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
      "rf",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "st",
      1
     ],
     "destination": [
      "rf",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "up",
      1
     ],
     "destination": [
      "ur",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ur",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-form-0",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-form-1",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-form-2",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-form-3",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-form-4",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-form-5",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-allof-0",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-allof-1",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-allof-2",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-allof-3",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-allof-4",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-allof-5",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-surface-0",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-surface-1",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-surface-2",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-surface-3",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-surface-4",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-surface-5",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-surface-6",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-surface-7",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-chunks-0",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-chunks-1",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-chunks-2",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-chunks-3",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-chunks-4",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-chunks-5",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-chunks-6",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-chunks-7",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-action-0",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-action-1",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m-action-2",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "do0",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "do1",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "do2",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "do3",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "do4",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "do5",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "do6",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "do7",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ni",
      0
     ],
     "destination": [
      "np",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ni",
      1
     ],
     "destination": [
      "nv",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "nv",
      0
     ],
     "destination": [
      "np",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "np",
      0
     ],
     "destination": [
      "nn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "nn",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c1",
      0
     ],
     "destination": [
      "c2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c2",
      0
     ],
     "destination": [
      "c3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c3",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c4",
      0
     ],
     "destination": [
      "c5",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c5",
      0
     ],
     "destination": [
      "c6",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "c6",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rn",
      11
     ],
     "destination": [
      "rc",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      0
     ],
     "destination": [
      "s-stiff",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-stiff",
      0
     ],
     "destination": [
      "f-stiff",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-stiff",
      0
     ],
     "destination": [
      "p-stiff",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-stiff",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      1
     ],
     "destination": [
      "s-dens",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-dens",
      0
     ],
     "destination": [
      "f-dens",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-dens",
      0
     ],
     "destination": [
      "p-dens",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-dens",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      2
     ],
     "destination": [
      "s-thick",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-thick",
      0
     ],
     "destination": [
      "f-thick",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-thick",
      0
     ],
     "destination": [
      "p-thick",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-thick",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      3
     ],
     "destination": [
      "s-tens",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-tens",
      0
     ],
     "destination": [
      "f-tens",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-tens",
      0
     ],
     "destination": [
      "p-tens",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-tens",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      4
     ],
     "destination": [
      "s-fric",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-fric",
      0
     ],
     "destination": [
      "f-fric",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-fric",
      0
     ],
     "destination": [
      "p-fric",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-fric",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      5
     ],
     "destination": [
      "s-irr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-irr",
      0
     ],
     "destination": [
      "f-irr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-irr",
      0
     ],
     "destination": [
      "p-irr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-irr",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      6
     ],
     "destination": [
      "s-loose",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-loose",
      0
     ],
     "destination": [
      "f-loose",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-loose",
      0
     ],
     "destination": [
      "p-loose",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-loose",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      7
     ],
     "destination": [
      "s-nl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-nl",
      0
     ],
     "destination": [
      "f-nl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-nl",
      0
     ],
     "destination": [
      "p-nl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-nl",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      8
     ],
     "destination": [
      "s-load",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-load",
      0
     ],
     "destination": [
      "f-load",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-load",
      0
     ],
     "destination": [
      "p-load",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-load",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      9
     ],
     "destination": [
      "s-brittle",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-brittle",
      0
     ],
     "destination": [
      "f-brittle",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-brittle",
      0
     ],
     "destination": [
      "p-brittle",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-brittle",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      10
     ],
     "destination": [
      "s-repair",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-repair",
      0
     ],
     "destination": [
      "f-repair",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-repair",
      0
     ],
     "destination": [
      "p-repair",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-repair",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      11
     ],
     "destination": [
      "s-tuning",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-tuning",
      0
     ],
     "destination": [
      "f-tuning",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-tuning",
      0
     ],
     "destination": [
      "p-tuning",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-tuning",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      12
     ],
     "destination": [
      "s-scale",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-scale",
      0
     ],
     "destination": [
      "f-scale",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-scale",
      0
     ],
     "destination": [
      "p-scale",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-scale",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      13
     ],
     "destination": [
      "s-unreal",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-unreal",
      0
     ],
     "destination": [
      "f-unreal",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-unreal",
      0
     ],
     "destination": [
      "p-unreal",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-unreal",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      14
     ],
     "destination": [
      "s-coupling",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-coupling",
      0
     ],
     "destination": [
      "f-coupling",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-coupling",
      0
     ],
     "destination": [
      "p-coupling",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-coupling",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      15
     ],
     "destination": [
      "s-tremor",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-tremor",
      0
     ],
     "destination": [
      "f-tremor",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-tremor",
      0
     ],
     "destination": [
      "p-tremor",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-tremor",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      16
     ],
     "destination": [
      "s-debris",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-debris",
      0
     ],
     "destination": [
      "f-debris",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-debris",
      0
     ],
     "destination": [
      "p-debris",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-debris",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      17
     ],
     "destination": [
      "s-size",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-size",
      0
     ],
     "destination": [
      "f-size",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-size",
      0
     ],
     "destination": [
      "p-size",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-size",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      18
     ],
     "destination": [
      "s-height",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-height",
      0
     ],
     "destination": [
      "f-height",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-height",
      0
     ],
     "destination": [
      "p-height",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-height",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      19
     ],
     "destination": [
      "s-gravity",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-gravity",
      0
     ],
     "destination": [
      "f-gravity",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-gravity",
      0
     ],
     "destination": [
      "p-gravity",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-gravity",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      20
     ],
     "destination": [
      "s-crumble",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-crumble",
      0
     ],
     "destination": [
      "f-crumble",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-crumble",
      0
     ],
     "destination": [
      "p-crumble",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-crumble",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      21
     ],
     "destination": [
      "s-bounce",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-bounce",
      0
     ],
     "destination": [
      "f-bounce",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-bounce",
      0
     ],
     "destination": [
      "p-bounce",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-bounce",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      22
     ],
     "destination": [
      "s-street",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-street",
      0
     ],
     "destination": [
      "f-street",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-street",
      0
     ],
     "destination": [
      "p-street",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-street",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rc",
      23
     ],
     "destination": [
      "s-volume",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "s-volume",
      0
     ],
     "destination": [
      "f-volume",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f-volume",
      0
     ],
     "destination": [
      "p-volume",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "p-volume",
      0
     ],
     "destination": [
      "rn",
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
      "tb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hu",
      5
     ],
     "destination": [
      "hg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hg",
      0
     ],
     "destination": [
      "st",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hg",
      1
     ],
     "destination": [
      "st",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hg",
      2
     ],
     "destination": [
      "st",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hg",
      3
     ],
     "destination": [
      "st",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hc0",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hc1",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hc2",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hc3",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tb",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tb",
      1
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "tb",
      2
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
      "tb",
      3
     ],
     "destination": [
      "wk",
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
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pu",
      0
     ],
     "destination": [
      "hu",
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
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rn",
      14
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hu",
      0
     ],
     "destination": [
      "rn",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hu",
      1
     ],
     "destination": [
      "wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hu",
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
      "wk",
      1
     ],
     "destination": [
      "re",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "re",
      0
     ],
     "destination": [
      "ri",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ri",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hu",
      2
     ],
     "destination": [
      "h1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hu",
      3
     ],
     "destination": [
      "h2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "re",
      1
     ],
     "destination": [
      "pot-cp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cp",
      0
     ],
     "destination": [
      "pot-cj",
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
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hu",
      6
     ],
     "destination": [
      "pot-cj",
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
      "pot-c3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cj",
      0
     ],
     "destination": [
      "pot-c1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cj",
      1
     ],
     "destination": [
      "pot-c2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cj",
      2
     ],
     "destination": [
      "pot-cd",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cd",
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
      "pot-cj",
      3
     ],
     "destination": [
      "pot-cb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cb",
      0
     ],
     "destination": [
      "pot-cw",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cw",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cb",
      1
     ],
     "destination": [
      "wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cj",
      4
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cj",
      5
     ],
     "destination": [
      "pot-cs",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cs",
      0
     ],
     "destination": [
      "pot-cq",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cq",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cj",
      6
     ],
     "destination": [
      "pot-c3",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-cj",
      8
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-k0",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-k1",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-k2",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-k3",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-k4",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-p0",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-p1",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-p2",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-p3",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-p4",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-p5",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-p6",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-p7",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-p8",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pot-p9",
      0
     ],
     "destination": [
      "pot-cj",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-c0",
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
      "test-c1",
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
      "test-a0",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-a1",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-a2",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-a3",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-a4",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-a5",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-a6",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-a7",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-a8",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-b0",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-b1",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-b2",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-b3",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-b4",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "test-b5",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hs0",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hs1",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hs2",
      0
     ],
     "destination": [
      "hu",
      0
     ]
    }
   }
  ]
 }
}