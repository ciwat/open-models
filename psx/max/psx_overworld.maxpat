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
   900.0
  ],
  "boxes": [
   {"box": {"id": "sc-u", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [3352, 1742, 50, 22], "text": "cards", "outlettype": [""]}},
   {"box": {"id": "sc-t", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [3140, 1712, 330, 22], "text": "THE SHAPE OF THE PICTURE (key \\ turns it, U = cards)"}},
   {"box": {"id": "sc-lb", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [3140, 1742, 60, 22], "text": "loadbang", "outlettype": ["bang"]}},
   {"box": {"id": "sc-p", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [3210, 1742, 56, 22], "text": "portrait", "outlettype": [""]}},
   {"box": {"id": "sc-l", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [3274, 1742, 70, 22], "text": "landscape", "outlettype": [""]}},
   {"box": {"id": "sc-w", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [3140, 1770, 150, 22], "text": "windowsize 1080 1920", "outlettype": [""]}},
   {"box": {"id": "sc-w2", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [3298, 1770, 150, 22], "text": "windowsize 1920 1080", "outlettype": [""]}},
   {"box": {"id": "sc-js", "maxclass": "newobj", "numinlets": 1, "numoutlets": 4, "patching_rect": [3140, 1802, 300, 22], "text": "v8 psx.screen.js", "outlettype": ["", "", "", ""]}},
   {"box": {"id": "sc-c", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [3140, 1830, 330, 22], "text": "kept in my_screen.json, so there is no need to save the patch"}},
   {"box": {"id": "dd-ws", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2270, 2000, 120, 22], "outlettype": [""], "text": "prepend windowsize"}},
   {"box": {"id": "dd-ni", "maxclass": "newobj", "numinlets": 1, "numoutlets": 3, "patching_rect": [2400, 2030, 50, 22], "text": "notein", "outlettype": ["int", "int", "int"]}},
   {"box": {"id": "dd-np", "maxclass": "newobj", "numinlets": 2, "numoutlets": 1, "patching_rect": [2400, 2060, 60, 22], "text": "pack 0 0", "outlettype": [""]}},
   {"box": {"id": "dd-nn", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2470, 2060, 85, 22], "text": "prepend note", "outlettype": [""]}},
   {"box": {"id": "dd-nc", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [2460, 2030, 330, 22], "text": "a MIDI keyboard: the doodle you ride tries to sing it"}},
   {"box": {"id": "dd-tk", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2833, 1750, 40, 22], "outlettype": [""], "text": "talk"}},
   {"box": {"id": "dd-mm", "maxclass": "umenu", "numinlets": 1, "numoutlets": 3, "patching_rect": [2400, 1812, 132, 22], "outlettype": ["", "", ""], "items": [], "parameter_enable": 0}},
   {"box": {"id": "dd-l", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2540, 1812, 58, 22], "outlettype": [""], "text": "sketches"}},
   {"box": {"id": "dd-rn", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2602, 1812, 115, 22], "outlettype": [""], "text": "rename my_name"}},
   {"box": {"id": "dd-fg", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2725, 1812, 50, 22], "outlettype": [""], "text": "forget"}},
   {"box": {"id": "dd-c3", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [2783, 1812, 300, 22], "text": "your own, from my_doodles.json (L in the scene)"}},
   {"box": {"id": "dd-sr", "maxclass": "newobj", "numinlets": 1, "numoutlets": 4, "patching_rect": [1760, 2030, 290, 22], "outlettype": ["", "", "", ""], "text": "route scramble scramble_seed scramble_cells"}},
   {"box": {"id": "dd-s1", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [1760, 2060, 110, 22], "outlettype": [""], "text": "prepend scramble"}},
   {"box": {"id": "dd-s2", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [1880, 2060, 145, 22], "outlettype": [""], "text": "prepend scramble_seed"}},
   {"box": {"id": "dd-s3", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2035, 2060, 150, 22], "outlettype": [""], "text": "prepend scramble_cells"}},
   {"box": {"id": "dd-buf", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [2670, 1970, 150, 22], "outlettype": ["float", "bang"], "text": "buffer~ psxcries 40000"}},
   {"box": {"id": "dd-c", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [1760, 1720, 1150, 22], "text": "DOODLES: G calls one to you, R rides it (1 to 0 or a MIDI keyboard = it sings with you, Tab = in the saddle), H sends the nearest home, K = stay here or come along, [ and ] = smaller and bigger, T = touch. P draws a new one in the air (, . = part, I = ink, F = shape, G = growth, V = side, T = one or a pair, Z = undo, Y = redo), P again brings it to life and keeps it. L lists your own, U hides the cards. More in psx_doodle.maxpat."}},
   {"box": {"id": "dd-g", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1760, 1750, 44, 22], "text": "call", "outlettype": [""]}},
   {"box": {"id": "dd-h", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1812, 1750, 65, 22], "text": "dismiss", "outlettype": [""]}},
   {"box": {"id": "dd-ha", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1885, 1750, 93, 22], "text": "dismiss all", "outlettype": [""]}},
   {"box": {"id": "dd-k", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1986, 1750, 44, 22], "text": "stay", "outlettype": [""]}},
   {"box": {"id": "dd-s", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2038, 1750, 65, 22], "text": "smaller", "outlettype": [""]}},
   {"box": {"id": "dd-b", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2111, 1750, 58, 22], "text": "bigger", "outlettype": [""]}},
   {"box": {"id": "dd-t", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2177, 1750, 51, 22], "text": "touch", "outlettype": [""]}},
   {"box": {"id": "dd-e1", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2236, 1750, 65, 22], "text": "easel 1", "outlettype": [""]}},
   {"box": {"id": "dd-e0", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2309, 1750, 65, 22], "text": "easel 0", "outlettype": [""]}},
   {"box": {"id": "dd-u", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2382, 1750, 44, 22], "text": "undo", "outlettype": [""]}},
   {"box": {"id": "dd-sv", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2434, 1750, 79, 22], "text": "savefile", "outlettype": [""]}},
   {"box": {"id": "dd-m", "maxclass": "umenu", "numinlets": 1, "numoutlets": 3, "patching_rect": [1760, 1785, 110, 22], "outlettype": ["", "", ""], "items": ["strider", ",", "homestead", ",", "fern", ",", "beast", ",", "meadow", ",", "sierpinski", ",", "sunflower", ",", "coral", ",", "sponge", ",", "tree", ",", "gcdtown", ",", "crawler", ",", "windmill", ",", "lute", ",", "pup", ",", "stag", ",", "ox", ",", "hare", ",", "heron", ",", "drake", ",", "moth", ",", "crab", ",", "beetle", ",", "serpent", ",", "carp", ",", "ray", ",", "octopus", ",", "cactus", ",", "toadstool", ",", "willow", ",", "pine", ",", "lilypad", ",", "bramble", ",", "rover", ",", "copter", ",", "submarine", ",", "digger", ",", "skiff", ",", "tin_robot", ",", "cottage", ",", "lighthouse", ",", "pagoda", ",", "walking_barn", ",", "belfry", ",", "yurt", ",", "sierpinski_kite", ",", "dust_gate", ",", "quilt_walker", ",", "urchin", ",", "antler_tree", ",", "hailstone", ",", "drum", ",", "panpipes", ",", "harp", ",", "chime_stand", ",", "squeezebox", ",", "xylobeast"], "parameter_enable": 0}},
   {"box": {"id": "dd-mp", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [1760, 1812, 110, 22], "text": "prepend call", "outlettype": [""]}},
   {"box": {"id": "dd-mk", "maxclass": "umenu", "numinlets": 1, "numoutlets": 3, "patching_rect": [1890, 1785, 165, 22], "outlettype": ["", "", ""], "items": ["creature.body", ",", "creature.head", ",", "creature.neck", ",", "creature.jaw", ",", "creature.leg", ",", "creature.arm", ",", "creature.hand", ",", "creature.wing", ",", "creature.fin", ",", "creature.tail", ",", "creature.tentacle", ",", "creature.horn", ",", "creature.ear", ",", "creature.eye", ",", "creature.carapace", ",", "vegetation.trunk", ",", "vegetation.branch", ",", "vegetation.leaf", ",", "vegetation.crown", ",", "vegetation.flower", ",", "vegetation.fruit", ",", "vegetation.vine", ",", "vegetation.fern", ",", "vegetation.foliage", ",", "vegetation.grass", ",", "vegetation.reed", ",", "vegetation.seeds", ",", "vegetation.petals", ",", "vegetation.cap", ",", "vegetation.cactus", ",", "vegetation.thorns", ",", "vegetation.root", ",", "machine.hull", ",", "machine.wheel", ",", "machine.rotor", ",", "machine.propeller", ",", "machine.saw", ",", "machine.boom", ",", "machine.piston", ",", "machine.hatch", ",", "machine.lamp", ",", "machine.antenna", ",", "machine.thruster", ",", "building.wall", ",", "building.tower", ",", "building.roof", ",", "building.door", ",", "building.window", ",", "building.sail", ",", "building.flag", ",", "building.stilt", ",", "building.dome", ",", "building.porch", ",", "building.shutter", ",", "building.lantern", ",", "building.chimney", ",", "fractal.bough", ",", "fractal.pascal", ",", "fractal.carpet", ",", "fractal.sponge", ",", "fractal.dust", ",", "fractal.collatz", ",", "fractal.phyllotaxis", ",", "fractal.town", ",", "instrument.soundbox", ",", "instrument.fingerboard", ",", "instrument.string", ",", "instrument.pipe", ",", "instrument.skin", ",", "instrument.key", ",", "instrument.bell", ",", "instrument.bellows"], "parameter_enable": 0}},
   {"box": {"id": "dd-mkp", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [1890, 1812, 165, 22], "text": "prepend kind", "outlettype": [""]}},
   {"box": {"id": "dd-mf", "maxclass": "umenu", "numinlets": 1, "numoutlets": 3, "patching_rect": [2070, 1785, 95, 22], "outlettype": ["", "", ""], "items": ["auto", ",", "round", ",", "tube", ",", "fin", ",", "blade", ",", "shell", ",", "bowl", ",", "slab", ",", "block"], "parameter_enable": 0}},
   {"box": {"id": "dd-mfp", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2070, 1812, 95, 22], "text": "prepend form", "outlettype": [""]}},
   {"box": {"id": "dd-mg", "maxclass": "umenu", "numinlets": 1, "numoutlets": 3, "patching_rect": [2180, 1785, 95, 22], "outlettype": ["", "", ""], "items": ["auto", ",", "none", ",", "sprout", ",", "whorl", ",", "spiral", ",", "tuft", ",", "pascal", ",", "carpet", ",", "sponge", ",", "cantor", ",", "collatz", ",", "gcd"], "parameter_enable": 0}},
   {"box": {"id": "dd-mgp", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2180, 1812, 95, 22], "text": "prepend grow", "outlettype": [""]}},
   {"box": {"id": "dd-mi", "maxclass": "umenu", "numinlets": 1, "numoutlets": 3, "patching_rect": [2290, 1785, 95, 22], "outlettype": ["", "", ""], "items": ["red", ",", "orange", ",", "yellow", ",", "pink", ",", "green", ",", "teal", ",", "blue", ",", "violet", ",", "white", ",", "gray", ",", "black", ",", "brown", ",", "sand", ",", "sky"], "parameter_enable": 0}},
   {"box": {"id": "dd-mip", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2290, 1812, 95, 22], "text": "prepend ink", "outlettype": [""]}},
   {"box": {"id": "dd-c2", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [2400, 1785, 520, 22], "text": "call one | what you draw next: part, form, growth, ink; and from which side (V while drawing). Click the render window again afterwards."}},
   {"box": {"id": "dd-js", "maxclass": "newobj", "numinlets": 1, "numoutlets": 13, "patching_rect": [1760, 1850, 900, 22], "text": "v8 psx.doodle.js", "outlettype": ["", "", "", "", "", "", "", "", "", "", "", "", ""]}},
   {"box": {"id": "dd-txt", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [1760, 1880, 900, 22], "text": "What the doodles are up to is shown here"}},
   {"box": {"id": "dd-mesh", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [1760, 1910, 700, 22], "text": "jit.gl.mesh psxnode @draw_mode triangles @shader psxdoodlemat @texture psxdoodle @depth_enable 1 @blend_enable 0 @cull_face 0 @enable 0", "outlettype": ["", ""]}},
   {"box": {"id": "dd-tex", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [1760, 1940, 400, 22], "text": "jit.gl.texture psxnode @name psxdoodle @rectangle 0 @filter nearest", "outlettype": ["", ""]}},
   {"box": {"id": "dd-mat", "maxclass": "newobj", "numinlets": 1, "numoutlets": 2, "patching_rect": [1760, 1970, 400, 22], "text": "jit.gl.shader psxnode @name psxdoodlemat @file psx.material.jxs", "outlettype": ["", ""]}},
   {"box": {"id": "dd-r", "maxclass": "newobj", "numinlets": 1, "numoutlets": 3, "patching_rect": [2180, 1970, 80, 22], "text": "route mouse size", "outlettype": ["", "", ""]}},
   {"box": {"id": "dd-rp", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2270, 1970, 95, 22], "text": "prepend mouse", "outlettype": [""]}},
   {"box": {"id": "dd-t1", "maxclass": "newobj", "numinlets": 1, "numoutlets": 3, "patching_rect": [2380, 1970, 105, 22], "text": "route tread reins", "outlettype": ["", "", ""]}},
   {"box": {"id": "dd-t3", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2465, 2000, 90, 22], "text": "prepend reins", "outlettype": [""]}},
   {"box": {"id": "dd-r1", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2560, 1750, 44, 22], "text": "ride", "outlettype": [""]}},
   {"box": {"id": "dd-v0", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2616, 1750, 65, 22], "text": "from side", "outlettype": [""]}},
   {"box": {"id": "dd-v1", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2689, 1750, 68, 22], "text": "from front", "outlettype": [""]}},
   {"box": {"id": "dd-v2", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [2765, 1750, 60, 22], "text": "from top", "outlettype": [""]}},
   {"box": {"id": "dd-t2", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2465, 1970, 90, 22], "text": "prepend tread", "outlettype": [""]}},
   {"box": {"id": "dd-snd", "maxclass": "newobj", "numinlets": 1, "numoutlets": 0, "patching_rect": [2570, 1970, 90, 22], "text": "s psxdoodle"}},
   {"box": {"id": "va-c", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [730.0, 180.0, 240.0, 22.0], "text": "More or fewer, chosen by your memory"}},
   {"box": {"id": "va", "maxclass": "number", "numinlets": 1, "numoutlets": 2, "patching_rect": [975.0, 180.0, 50.0, 22.0], "outlettype": ["", ""], "parameter_enable": 0, "minimum": 0}},
   {"box": {"id": "va-p", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [1035.0, 180.0, 85.0, 22.0], "text": "prepend vary", "outlettype": [""]}},
   {"box": {"id": "va-i", "maxclass": "message", "numinlets": 2, "numoutlets": 1, "patching_rect": [1190.0, 180.0, 30.0, 22.0], "text": "2", "outlettype": [""]}},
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
   {"box": {"id": "mem-g2", "maxclass": "newobj", "numinlets": 1, "numoutlets": 1, "patching_rect": [2520, 1620, 110, 22], "text": "prepend geo hub", "outlettype": [""]}},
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
     "id": "tog",
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      "int"
     ],
     "patching_rect": [
      20.0,
      64.0,
      24.0,
      24.0
     ]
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
      50.0,
      65.0,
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
      440.0,
      960.0,
      22.0
     ],
     "text": "js psx.scenes.js"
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
      550.0,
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
      550.0,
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
      550.0,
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
      595.0,
      120.0,
      22.0
     ],
     "text": "jit.matrix @adapt 1"
    }
   },
   {
    "box": {
     "id": "b_home",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      435.0,
      110.0,
      45.0,
      22.0
     ],
     "text": "home",
     "outlettype": [
      ""
     ]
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
      665.0,
      120.0,
      22.0
     ],
     "text": "jit.matrix @adapt 1"
    }
   },
   {
    "box": {
     "id": "b_next",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      490.0,
      110.0,
      45.0,
      22.0
     ],
     "text": "next",
     "outlettype": [
      ""
     ]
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
      625.0,
      370.0,
      22.0
     ],
     "text": "jit.gl.texture psxnode @name psxpage @rectangle 0 @filter nearest"
    }
   },
   {
    "box": {
     "id": "b_test",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      545.0,
      110.0,
      55.0,
      22.0
     ],
     "text": "test 6",
     "outlettype": [
      ""
     ]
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
      780.0,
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
      805.0,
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
      840.0,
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
      875.0,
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
      780.0,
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
      805.0,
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
      840.0,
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
      870.0,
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
      805.0,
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
      840.0,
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
      870.0,
      40.0,
      22.0
     ],
     "text": "t b"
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
      963.0,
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
      963.0,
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
      963.0,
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
      997.0,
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
      997.0,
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
      997.0,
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
      997.0,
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
      939.0,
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
      935.0,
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
      965.0,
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
      939.0,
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
      935.0,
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
      965.0,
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
      965.0,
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
      965.0,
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
      965.0,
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
      1045.0,
      700.0,
      22.0
     ],
     "text": "v8 psx.walk.js"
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
      1080.0,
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
      1080.0,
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
      1015.0,
      60.0,
      22.0
     ],
     "text": "loadbang"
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
      1015.0,
      300.0,
      22.0
     ],
     "text": "sendwindow idlemouse 1, sendwindow mousewheel 1"
    }
   },
   {
    "box": {
     "id": "t0a",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      12.0,
      900.0,
      22.0
     ],
     "text": "THE OVERWORLD: six large maps in one, with gates to all the other scenes. First run  python tools/build_overworld.py"
    }
   },
   {
    "box": {
     "id": "t1a",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      34.0,
      1150.0,
      22.0
     ],
     "text": "1. Click the toggle.   2. Click in the render window.   WASD or arrows walk, drag looks, space jumps, shift runs, F = back to the start of the scene, N = next scene, O = back to the overworld, X = scramble."
    }
   },
   {
    "box": {
     "id": "hud",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      150.0,
      62.0,
      800.0,
      30.0
     ],
     "text": "Click the toggle to start",
     "fontsize": 18.0
    }
   },
   {
    "box": {
     "id": "tb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      20.0,
      145.0,
      60.0,
      22.0
     ],
     "text": "t b b b",
     "outlettype": [
      "",
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ow",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 5,
     "patching_rect": [
      20.0,
      330.0,
      560.0,
      22.0
     ],
     "text": "js psx.overworld.js",
     "outlettype": [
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
     "id": "m0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      380.0,
      110.0,
      45.0,
      22.0
     ],
     "text": "start",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "m4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      610.0,
      110.0,
      40.0,
      22.0
     ],
     "text": "stop",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n1",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      665.0,
      110.0,
      460.0,
      22.0
     ],
     "text": "test = every built scene for 6 seconds each, timed into psx_performance.csv"
    }
   },
   {
    "box": {
     "id": "n2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      380.0,
      145.0,
      100.0,
      22.0
     ],
     "text": "Scenes per trip"
    }
   },
   {
    "box": {
     "id": "st",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      480.0,
      145.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 0,
     "minimum": 1
    }
   },
   {
    "box": {
     "id": "pst",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      540.0,
      145.0,
      90.0,
      22.0
     ],
     "text": "prepend stops",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      650.0,
      145.0,
      140.0,
      22.0
     ],
     "text": "Seed (0 = always new)"
    }
   },
   {
    "box": {
     "id": "sd",
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      790.0,
      145.0,
      60.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "psd",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      860.0,
      145.0,
      85.0,
      22.0
     ],
     "text": "prepend seed",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n4",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      380.0,
      180.0,
      130.0,
      22.0
     ],
     "text": "Go straight to a gate"
    }
   },
   {
    "box": {
     "id": "um",
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      515.0,
      180.0,
      110.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "items": [
      "night",
      ",",
      "waiting",
      ",",
      "store",
      ",",
      "body",
      ",",
      "stage",
      ",",
      "large",
      ",",
      "winter",
      ",",
      "alpine",
      ",",
      "crater",
      ",",
      "ruins",
      ",",
      "isle",
      ",",
      "canyon"
     ],
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "pgo",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      640.0,
      180.0,
      75.0,
      22.0
     ],
     "text": "prepend go",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n5",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      380.0,
      215.0,
      520.0,
      22.0
     ],
     "text": "Frame rate: 60 and synced for playing, or as fast as it goes to see how much is to spare"
    }
   },
   {
    "box": {
     "id": "f0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      380.0,
      240.0,
      95.0,
      22.0
     ],
     "text": "fps 60, sync 1",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "f1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      485.0,
      240.0,
      110.0,
      22.0
     ],
     "text": "fps 1000, sync 0",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "lbs",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      1110.0,
      110.0,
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
     "id": "dl",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1110.0,
      140.0,
      70.0,
      22.0
     ],
     "text": "delay 1500",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "init",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1190.0,
      140.0,
      30.0,
      22.0
     ],
     "text": "3",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pk1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      620.0,
      997.0,
      75.0,
      22.0
     ],
     "text": "prepend key",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "rg",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      260.0,
      1080.0,
      65.0,
      22.0
     ],
     "text": "route gate",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "pg",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      260.0,
      1110.0,
      80.0,
      22.0
     ],
     "text": "prepend gate",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "rw",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      800.0,
      1110.0,
      65.0,
      22.0
     ],
     "text": "route wld",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "rwp",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      800.0,
      1140.0,
      75.0,
      22.0
     ],
     "text": "route param",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "hk",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      900.0,
      1045.0,
      380.0,
      50.0
     ],
     "text": "hook scn pos v_pos, hook scn right v_right, hook scn up v_up, hook scn fwd v_fwd, hook scn tanfov v_tanfov, hook scn lap v_lap, hook wld body w_pos",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n6",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1080.0,
      520.0,
      200.0,
      22.0
     ],
     "text": "The exit gate in each scene"
    }
   },
   {
    "box": {
     "id": "gm",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1080.0,
      545.0,
      120.0,
      22.0
     ],
     "text": "jit.matrix @adapt 1",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "gmesh",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      1080.0,
      575.0,
      640.0,
      22.0
     ],
     "text": "jit.gl.mesh psxnode @draw_mode triangles @shader psxmat @texture psxgate psxmemory @depth_enable 1 @blend_enable 0 @cull_face 0 @enable 0",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "gt",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1080.0,
      605.0,
      370.0,
      22.0
     ],
     "text": "jit.gl.texture psxnode @name psxgate @rectangle 0 @filter nearest",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "gr1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1210.0,
      545.0,
      140.0,
      22.0
     ],
     "text": "read psx_gate.jxf, bang",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "gr2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "patching_rect": [
      1460.0,
      605.0,
      110.0,
      22.0
     ],
     "text": "read psx_gate.png",
     "outlettype": [
      ""
     ]
    }
   },
   {
    "box": {
     "id": "n7",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1080.0,
      650.0,
      280.0,
      22.0
     ],
     "text": "The overworld stays loaded in its own mesh"
    }
   },
   {
    "box": {
     "id": "hr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 5,
     "patching_rect": [
      1080.0,
      675.0,
      200.0,
      22.0
     ],
     "text": "route hubgeo hubtex hubon mainon",
     "outlettype": [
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
     "id": "hm",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1080.0,
      705.0,
      120.0,
      22.0
     ],
     "text": "jit.matrix @adapt 1",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "hmesh",
     "maxclass": "newobj",
     "numinlets": 9,
     "numoutlets": 2,
     "patching_rect": [
      1080.0,
      735.0,
      640.0,
      22.0
     ],
     "text": "jit.gl.mesh psxnode @draw_mode triangles @shader psxmat @texture psxhub psxmemory @depth_enable 1 @blend_enable 0 @cull_face 0 @enable 0",
     "outlettype": [
      "",
      ""
     ]
    }
   },
   {
    "box": {
     "id": "ht",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      1080.0,
      765.0,
      370.0,
      22.0
     ],
     "text": "jit.gl.texture psxnode @name psxhub @rectangle 0 @filter nearest",
     "outlettype": [
      "",
      ""
     ]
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
      625.0,
      640.0,
      22.0
     ],
     "text": "jit.gl.mesh psxnode @draw_mode triangles @shader psxmat @texture psxpage psxmemory @depth_enable 1 @blend_enable 0 @cull_face 0"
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
      695.0,
      640.0,
      22.0
     ],
     "text": "jit.gl.mesh psxnode @draw_mode triangles @shader psxmat @texture psxpage psxmemory @depth_enable 1 @blend_enable 0 @cull_face 0"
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
      735.0,
      640.0,
      22.0
     ],
     "text": "jit.gl.mesh psxnode @draw_mode triangles @shader psxsky @depth_enable 1 @blend_enable 0 @cull_face 0"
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
     "id": "sx-k0",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      380,
      275,
      65,
      22
     ],
     "text": "Scramble"
    }
   },
   {
    "box": {
     "id": "sx-scr",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      445,
      275,
      55,
      22
     ],
     "minimum": 0.0,
     "maximum": 1.0,
     "format": 6,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "sx-pscr",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      505,
      275,
      125,
      22
     ],
     "text": "prepend set scramble"
    }
   },
   {
    "box": {
     "id": "sx-st",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      635,
      275,
      40,
      22
     ],
     "text": "step"
    }
   },
   {
    "box": {
     "id": "sx-k2",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      685,
      275,
      35,
      22
     ],
     "text": "BPM"
    }
   },
   {
    "box": {
     "id": "sx-bpm",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      720,
      275,
      55,
      22
     ],
     "minimum": 0.0,
     "maximum": 600.0,
     "format": 6,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "sx-pb",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      780,
      275,
      95,
      22
     ],
     "text": "prepend tempo"
    }
   },
   {
    "box": {
     "id": "sx-e8",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      885,
      275,
      45,
      22
     ],
     "text": "clear"
    }
   },
   {
    "box": {
     "id": "sx-k3",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      380,
      303,
      60,
      22
     ],
     "text": "Cell size"
    }
   },
   {
    "box": {
     "id": "sx-ce0",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      445,
      303,
      112,
      22
     ],
     "text": "set scramble_cells 4."
    }
   },
   {
    "box": {
     "id": "sx-ce1",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      560,
      303,
      112,
      22
     ],
     "text": "set scramble_cells 8."
    }
   },
   {
    "box": {
     "id": "sx-ce2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      675,
      303,
      118,
      22
     ],
     "text": "set scramble_cells 16."
    }
   },
   {
    "box": {
     "id": "sx-ce3",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      796,
      303,
      118,
      22
     ],
     "text": "set scramble_cells 32."
    }
   },
   {
    "box": {
     "id": "sx-ce4",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      917,
      303,
      118,
      22
     ],
     "text": "set scramble_cells 64."
    }
   },
   {
    "box": {
     "id": "sx-k4",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1045,
      275,
      40,
      22
     ],
     "text": "Slide"
    }
   },
   {
    "box": {
     "id": "sx-sh",
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1085,
      275,
      55,
      22
     ],
     "format": 6,
     "parameter_enable": 0
    }
   },
   {
    "box": {
     "id": "sx-pk",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1145,
      275,
      70,
      22
     ],
     "text": "pack 0. 0."
    }
   },
   {
    "box": {
     "id": "sx-psh",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      275,
      165,
      22
     ],
     "text": "prepend set scramble_shift"
    }
   },
   {
    "box": {
     "id": "sx-z1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1400,
      275,
      30,
      22
     ],
     "text": "t b"
    }
   },
   {
    "box": {
     "id": "sx-z2",
     "maxclass": "message",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1440,
      275,
      45,
      22
     ],
     "text": "set 0."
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
      935,
      275,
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
      1045,
      303,
      480,
      22
     ],
     "text": "X key: tap = a burst that heals, hold = keep it going. Reaches picture and sound."
    }
   }
  ],
  "lines": [
   {"patchline": {"source": ["sc-u", 0], "destination": ["sc-js", 0]}},
   {"patchline": {"source": ["sc-lb", 0], "destination": ["sc-js", 0]}},
   {"patchline": {"source": ["sc-p", 0], "destination": ["sc-js", 0]}},
   {"patchline": {"source": ["sc-l", 0], "destination": ["sc-js", 0]}},
   {"patchline": {"source": ["sc-w", 0], "destination": ["sc-js", 0]}},
   {"patchline": {"source": ["sc-w2", 0], "destination": ["sc-js", 0]}},
   {"patchline": {"source": ["wlk-pd", 0], "destination": ["sc-js", 0]}},
   {"patchline": {"source": ["r0", 0], "destination": ["sc-js", 0]}},
   {"patchline": {"source": ["r1", 0], "destination": ["sc-js", 0]}},
   {"patchline": {"source": ["sc-js", 0], "destination": ["w", 0]}},
   {"patchline": {"source": ["sc-js", 1], "destination": ["node", 0]}},
   {"patchline": {"source": ["sc-js", 2], "destination": ["wlk-wk", 0]}},
   {"patchline": {"source": ["sc-js", 2], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["sc-js", 2], "destination": ["wk-js", 0]}},
   {"patchline": {"source": ["sc-js", 3], "destination": ["js", 0]}},
   {"patchline": {"source": ["dd-r", 1], "destination": ["dd-ws", 0]}},
   {"patchline": {"source": ["dd-ws", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-js", 12], "destination": ["w", 0]}},
   {"patchline": {"source": ["dd-ni", 0], "destination": ["dd-np", 0]}},
   {"patchline": {"source": ["dd-ni", 1], "destination": ["dd-np", 1]}},
   {"patchline": {"source": ["dd-np", 0], "destination": ["dd-nn", 0]}},
   {"patchline": {"source": ["dd-nn", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-js", 11], "destination": ["cat-js", 0]}},
   {"patchline": {"source": ["dd-tk", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-js", 10], "destination": ["dd-mm", 0]}},
   {"patchline": {"source": ["dd-mm", 1], "destination": ["dd-mp", 0]}},
   {"patchline": {"source": ["dd-l", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-rn", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-fg", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["js", 12], "destination": ["dd-sr", 0]}},
   {"patchline": {"source": ["dd-sr", 0], "destination": ["dd-s1", 0]}},
   {"patchline": {"source": ["dd-sr", 1], "destination": ["dd-s2", 0]}},
   {"patchline": {"source": ["dd-sr", 2], "destination": ["dd-s3", 0]}},
   {"patchline": {"source": ["dd-s1", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-s2", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-s3", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-t1", 1], "destination": ["dd-t3", 0]}},
   {"patchline": {"source": ["dd-t3", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-r1", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-v0", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-v1", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-v2", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-g", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-h", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-ha", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-k", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-s", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-b", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-t", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-e1", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-e0", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-u", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-sv", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-m", 1], "destination": ["dd-mp", 0]}},
   {"patchline": {"source": ["dd-mp", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-mk", 1], "destination": ["dd-mkp", 0]}},
   {"patchline": {"source": ["dd-mkp", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-mf", 1], "destination": ["dd-mfp", 0]}},
   {"patchline": {"source": ["dd-mfp", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-mg", 1], "destination": ["dd-mgp", 0]}},
   {"patchline": {"source": ["dd-mgp", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-mi", 0], "destination": ["dd-mip", 0]}},
   {"patchline": {"source": ["dd-mip", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["dd-js", 0], "destination": ["dd-mesh", 0]}},
   {"patchline": {"source": ["dd-js", 1], "destination": ["dd-tex", 0]}},
   {"patchline": {"source": ["dd-js", 3], "destination": ["dd-mat", 0]}},
   {"patchline": {"source": ["dd-js", 4], "destination": ["dd-txt", 0]}},
   {"patchline": {"source": ["dd-js", 5], "destination": ["dd-snd", 0]}},
   {"patchline": {"source": ["dd-js", 6], "destination": ["wlk-wk", 0]}},
   {"patchline": {"source": ["dd-js", 7], "destination": ["mat", 0]}},
   {"patchline": {"source": ["dd-js", 8], "destination": ["snd-js", 0]}},
   {"patchline": {"source": ["dd-js", 9], "destination": ["wk-js", 0]}},
   {"patchline": {"source": ["wk-js", 6], "destination": ["dd-mat", 0]}},
   {"patchline": {"source": ["js", 0], "destination": ["dd-mat", 0]}},
   {"patchline": {"source": ["js", 11], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["w", 2], "destination": ["dd-r", 0]}},
   {"patchline": {"source": ["dd-r", 0], "destination": ["dd-rp", 0]}},
   {"patchline": {"source": ["dd-rp", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["wlk-wk", 1], "destination": ["dd-t1", 0]}},
   {"patchline": {"source": ["dd-t1", 0], "destination": ["dd-t2", 0]}},
   {"patchline": {"source": ["dd-t2", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["wlk-pd", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["wlk-pu", 0], "destination": ["dd-js", 0]}},
   {"patchline": {"source": ["lbs", 0], "destination": ["va-i", 0]}},
   {"patchline": {"source": ["va-i", 0], "destination": ["va", 0]}},
   {"patchline": {"source": ["va", 0], "destination": ["va-p", 0]}},
   {"patchline": {"source": ["va-p", 0], "destination": ["ow", 0]}},
   {"patchline": {"source": ["mem-js", 4], "destination": ["ow", 0]}},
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
   {"patchline": {"source": ["hm", 0], "destination": ["mem-g2", 0]}},
   {"patchline": {"source": ["mem-g2", 0], "destination": ["mem-js", 0]}},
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
      "wlk-sw",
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
      "tb",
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
      "tb",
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
      "tb",
      0
     ],
     "destination": [
      "ow",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ow",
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
      "ow",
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
      "ow",
      2
     ],
     "destination": [
      "gmesh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "ow",
      3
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
      "ow",
      4
     ],
     "destination": [
      "hud",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m0",
      0
     ],
     "destination": [
      "ow",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "b_home",
      0
     ],
     "destination": [
      "ow",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "b_next",
      0
     ],
     "destination": [
      "ow",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "b_test",
      0
     ],
     "destination": [
      "ow",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "m4",
      0
     ],
     "destination": [
      "ow",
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
      "pst",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pst",
      0
     ],
     "destination": [
      "ow",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sd",
      0
     ],
     "destination": [
      "psd",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "psd",
      0
     ],
     "destination": [
      "ow",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "um",
      1
     ],
     "destination": [
      "pgo",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pgo",
      0
     ],
     "destination": [
      "ow",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "f0",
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
      "f1",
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
      "lbs",
      0
     ],
     "destination": [
      "dl",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbs",
      0
     ],
     "destination": [
      "init",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "init",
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
      "dl",
      0
     ],
     "destination": [
      "m0",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbs",
      0
     ],
     "destination": [
      "gr1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "lbs",
      0
     ],
     "destination": [
      "gr2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gr1",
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
      "gm",
      0
     ],
     "destination": [
      "gmesh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "gr2",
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
      "wlk-kd",
      0
     ],
     "destination": [
      "pk1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pk1",
      0
     ],
     "destination": [
      "ow",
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
      "rg",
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
      "pg",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "pg",
      0
     ],
     "destination": [
      "ow",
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
      "rw",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rw",
      0
     ],
     "destination": [
      "rwp",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "rwp",
      0
     ],
     "destination": [
      "ow",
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
      "wlk-wk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "js",
      10
     ],
     "destination": [
      "hr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hr",
      0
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
      "hm",
      0
     ],
     "destination": [
      "hmesh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hr",
      1
     ],
     "destination": [
      "ht",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hr",
      2
     ],
     "destination": [
      "hmesh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "hr",
      3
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
      "sx-e8",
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
      "sx-scr",
      0
     ],
     "destination": [
      "sx-pscr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sx-pscr",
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
      "sx-st",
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
      "sx-bpm",
      0
     ],
     "destination": [
      "sx-pb",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sx-pb",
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
      "sx-ce0",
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
      "sx-ce1",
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
      "sx-ce2",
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
      "sx-ce3",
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
      "sx-ce4",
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
      "sx-sh",
      0
     ],
     "destination": [
      "sx-pk",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sx-pk",
      0
     ],
     "destination": [
      "sx-psh",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sx-psh",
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
      "sx-e8",
      0
     ],
     "destination": [
      "sx-z1",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sx-z1",
      0
     ],
     "destination": [
      "sx-z2",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sx-z2",
      0
     ],
     "destination": [
      "sx-scr",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sx-z2",
      0
     ],
     "destination": [
      "sx-bpm",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "sx-z2",
      0
     ],
     "destination": [
      "sx-sh",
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