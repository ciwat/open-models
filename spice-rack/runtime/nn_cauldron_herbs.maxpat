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
   30,
   60,
   1250,
   866
  ],
  "openinpresentation": 1,
  "default_fontsize": 12.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "gridonopen": 1,
  "gridsize": [
   15.0,
   15.0
  ],
  "gridsnaponopen": 1,
  "objectsnaponopen": 1,
  "statusbarvisible": 2,
  "toolbarvisible": 1,
  "tallnewobj": 0,
  "boxanimatetime": 200,
  "enablehscroll": 1,
  "enablevscroll": 1,
  "devicewidth": 0.0,
  "description": "",
  "digest": "",
  "tags": "",
  "style": "",
  "subpatcher_template": "",
  "boxes": [
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.world cauldron @enable 1 @dim 880 700 @fps 60 @erase_color 0.025 0.02 0.035 1",
     "outlettype": [
      "jit_gl_texture",
      "bang",
      ""
     ],
     "id": "obj-1",
     "patching_rect": [
      1700,
      20,
      577,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.videoplane cauldron @transform_reset 2",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-2",
     "patching_rect": [
      1700,
      50,
      325,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name S_state @type float32 @dim 256 256 @filter linear",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-3",
     "patching_rect": [
      1700,
      80,
      563,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name D_state @type float32 @dim 512 512 @filter linear",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-4",
     "patching_rect": [
      1700,
      105,
      563,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name C_state @type float32 @dim 512 512 @filter linear @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-5",
     "patching_rect": [
      1700,
      130,
      654,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name MT @type float32 @dim 25 1 @filter nearest @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-6",
     "patching_rect": [
      1700,
      155,
      605,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name ET @type float32 @dim 8 1 @filter nearest @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-7",
     "patching_rect": [
      1700,
      180,
      598,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name ST @type float32 @dim 2 1 @filter nearest @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-8",
     "patching_rect": [
      1700,
      205,
      598,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.matrix cd_mt 4 float32 25 1",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-9",
     "patching_rect": [
      1960,
      155,
      227,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.matrix cd_et 4 float32 8 1",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-10",
     "patching_rect": [
      1960,
      180,
      220,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.matrix cd_st 4 float32 2 1",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-11",
     "patching_rect": [
      1960,
      205,
      220,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend setcell",
     "outlettype": [
      ""
     ],
     "id": "obj-12",
     "patching_rect": [
      1960,
      120,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend setcell",
     "outlettype": [
      ""
     ],
     "id": "obj-13",
     "patching_rect": [
      1960,
      90,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend setcell",
     "outlettype": [
      ""
     ],
     "id": "obj-14",
     "patching_rect": [
      1960,
      60,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dbg: dump MT/ET to console",
     "id": "obj-15",
     "patching_rect": [
      20,
      560,
      166,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-16",
     "patching_rect": [
      20,
      580,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-17",
     "patching_rect": [
      70,
      580,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-18",
     "patching_rect": [
      160,
      580,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.iter",
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-19",
     "patching_rect": [
      70,
      610,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.iter",
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-20",
     "patching_rect": [
      160,
      610,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "print MT",
     "outlettype": [],
     "id": "obj-21",
     "patching_rect": [
      70,
      640,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "print ET",
     "outlettype": [],
     "id": "obj-22",
     "patching_rect": [
      160,
      640,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "RUN",
     "id": "obj-23",
     "patching_rect": [
      20,
      28,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      10,
      24,
      40,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-24",
     "patching_rect": [
      20,
      48,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      10,
      40,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "qmetro 16",
     "outlettype": [
      ""
     ],
     "id": "obj-25",
     "patching_rect": [
      20,
      78,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b b b b",
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-26",
     "patching_rect": [
      20,
      108,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 5
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 3",
         "outlettype": [
          ""
         ],
         "id": "obj-3",
         "patching_rect": [
          350,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 4",
         "outlettype": [
          ""
         ],
         "id": "obj-4",
         "patching_rect": [
          510,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param dt(1.0);\nParam buoy(0.0);\nParam grip(1.0);\nParam vmax(3.0);\nParam reset(0.0);\n\nc = sample(in1, norm);\np0 = sample(in2, vec(0.0625, 0.5));\nq0 = sample(in2, vec(0.1875, 0.5));\nd0 = norm - vec(p0.x, p0.y);\ng0 = exp(-dot(d0, d0) / (p0.z * p0.z + 0.000001)) * q0.w;\np1 = sample(in2, vec(0.3125, 0.5));\nq1 = sample(in2, vec(0.4375, 0.5));\nd1 = norm - vec(p1.x, p1.y);\ng1 = exp(-dot(d1, d1) / (p1.z * p1.z + 0.000001)) * q1.w;\np2 = sample(in2, vec(0.5625, 0.5));\nq2 = sample(in2, vec(0.6875, 0.5));\nd2 = norm - vec(p2.x, p2.y);\ng2 = exp(-dot(d2, d2) / (p2.z * p2.z + 0.000001)) * q2.w;\np3 = sample(in2, vec(0.8125, 0.5));\nq3 = sample(in2, vec(0.9375, 0.5));\nd3 = norm - vec(p3.x, p3.y);\ng3 = exp(-dot(d3, d3) / (p3.z * p3.z + 0.000001)) * q3.w;\npw0 = g0 * ((abs(q0.x) + abs(q0.y)) > 0.001);\npw1 = g1 * ((abs(q1.x) + abs(q1.y)) > 0.001);\npw2 = g2 * ((abs(q2.x) + abs(q2.y)) > 0.001);\npw3 = g3 * ((abs(q3.x) + abs(q3.y)) > 0.001);\ngs = pw0 + pw1 + pw2 + pw3;\ntx = (q0.x * pw0 + q1.x * pw1 + q2.x * pw2 + q3.x * pw3) / max(gs, 0.0001);\nty = (q0.y * pw0 + q1.y * pw1 + q2.y * pw2 + q3.y * pw3) / max(gs, 0.0001);\nah = q0.z * g0 + q1.z * g1 + q2.z * g2 + q3.z * g3;\nkg = clamp(grip * gs, 0.0, 1.0);\nvx = c.x + kg * (tx - c.x);\nvy = c.y + kg * (ty - c.y) + dt * buoy * c.w;\nfe = sample(in3, norm);\nte = sample(in4, norm);\ntxx = clamp(te.x, 0.0, 0.6);\ntxy = clamp(te.y, -0.6, 0.6);\ntyy = clamp(te.z, 0.0, 0.6);\nvxn = vx + dt * 0.05 * fe.x - 0.25 * (txx * vx + txy * vy);\nvyn = vy + dt * 0.05 * fe.y - 0.25 * (txy * vx + tyy * vy);\nvx = vxn;\nvy = vyn;\nth = c.w + ah;\npz = c.z;\nvx = clamp(vx, 0.0 - vmax, vmax);\nvy = clamp(vy, 0.0 - vmax, vmax);\nokv = (abs(vx) < 100.0) * (abs(vy) < 100.0) * (abs(th) < 100.0) * (abs(pz) < 1000.0);\nbad = 1.0 - okv + clamp(reset, 0.0, 1.0);\nif (bad > 0.5) {\n  vx = 0.0;\n  vy = 0.0;\n  th = 0.0;\n  pz = 0.0;\n}\nout1 = vec(vx, vy, pz, th);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-5",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 4,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-6",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-5",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-5",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-5",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-5",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-6",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-27",
     "patching_rect": [
      330,
      160,
      200,
      22
     ],
     "numinlets": 4,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param dt(1.0);\n\npx = 1.0 / dim;\nc = sample(in1, norm);\nbx = clamp(norm.x - dt * c.x * px.x, 0.5 * px.x, 1.0 - 0.5 * px.x);\nby = clamp(norm.y - dt * c.y * px.y, 0.5 * px.y, 1.0 - 0.5 * px.y);\na = sample(in1, vec(bx, by));\nout1 = vec(a.x, a.y, c.z, a.w);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-2",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 1,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-3",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-28",
     "patching_rect": [
      330,
      210,
      200,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t s s s",
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-29",
     "patching_rect": [
      330,
      260,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 3",
         "outlettype": [
          ""
         ],
         "id": "obj-3",
         "patching_rect": [
          350,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 4",
         "outlettype": [
          ""
         ],
         "id": "obj-4",
         "patching_rect": [
          510,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 5",
         "outlettype": [
          ""
         ],
         "id": "obj-5",
         "patching_rect": [
          670,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 6",
         "outlettype": [
          ""
         ],
         "id": "obj-6",
         "patching_rect": [
          830,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param bh(0.25);\n\npx = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ncc = sample(in2, norm);\nsc4 = sample(in4, norm);\nex1 = sample(in5, norm);\nex2 = sample(in6, norm);\ntot = cc.x + cc.y + cc.z + cc.w;\ndn = tot + bh + 0.0001;\nw0 = cc.x / dn;\nw1 = cc.y / dn;\nw2 = cc.z / dn;\nw3 = cc.w / dn;\nw4 = bh / dn;\na0 = sample(in3, vec(0.0200, 0.5));\na1 = sample(in3, vec(0.2200, 0.5));\na2 = sample(in3, vec(0.4200, 0.5));\na3 = sample(in3, vec(0.6200, 0.5));\na4 = sample(in3, vec(0.8200, 0.5));\nb0 = sample(in3, vec(0.0600, 0.5));\nb1 = sample(in3, vec(0.2600, 0.5));\nb2 = sample(in3, vec(0.4600, 0.5));\nb3 = sample(in3, vec(0.6600, 0.5));\nb4 = sample(in3, vec(0.8600, 0.5));\ne0 = sample(in3, vec(0.1800, 0.5));\ne1 = sample(in3, vec(0.3800, 0.5));\ne2 = sample(in3, vec(0.5800, 0.5));\ne3 = sample(in3, vec(0.7800, 0.5));\ne4 = sample(in3, vec(0.9800, 0.5));\ndamp = w0 * e0.z + w1 * e1.z + w2 * e2.z + w3 * e3.z + w4 * e4.z;\ntau = max(w0 * a0.x + w1 * a1.x + w2 * a2.x + w3 * a3.x + w4 * a4.x + clamp(ex2.w, -1.5, 1.5), 0.0);\nkk = exp(w0 * log(max(a0.y, 0.0001)) + w1 * log(max(a1.y, 0.0001)) + w2 * log(max(a2.y, 0.0001)) + w3 * log(max(a3.y, 0.0001)) + w4 * log(max(a4.y, 0.0001))) * exp(1.1 * clamp(ex1.z, -1.5, 1.5));\nnn = clamp(w0 * a0.z + w1 * a1.z + w2 * a2.z + w3 * a3.z + w4 * a4.z + 0.35 * clamp(ex1.w, -1.5, 1.5), 0.25, 1.4);\nmm = w0 * a0.w + w1 * a1.w + w2 * a2.w + w3 * a3.w + w4 * a4.w;\nemin = exp(w0 * log(max(b0.x, 0.0001)) + w1 * log(max(b1.x, 0.0001)) + w2 * log(max(b2.x, 0.0001)) + w3 * log(max(b3.x, 0.0001)) + w4 * log(max(b4.x, 0.0001)));\nemax = exp(w0 * log(max(b0.y, 0.0001)) + w1 * log(max(b1.y, 0.0001)) + w2 * log(max(b2.y, 0.0001)) + w3 * log(max(b3.y, 0.0001)) + w4 * log(max(b4.y, 0.0001)));\nea = w0 * b0.z + w1 * b1.z + w2 * b2.z + w3 * b3.z + w4 * b4.z;\ndragc = w0 * b0.w + w1 * b1.w + w2 * b2.w + w3 * b3.w + w4 * b4.w;\ndudx = (r.x - l.x) * 0.5;\ndvdy = (t.y - b.y) * 0.5;\nshr = (t.x - b.x + r.y - l.y) * 0.5;\ng = sqrt(2.0 * (dudx * dudx + dvdy * dvdy) + shr * shr);\ng = max(g, 0.0001);\neta = kk * exp((nn - 1.0) * log(g)) + tau * (1.0 - exp(-mm * g)) / g;\ntk = max(1.0 + c.w, 0.05);\neta = eta * exp(ea * (1.0 / tk - 1.0));\neta = clamp(eta, emin, emax);\nyl = 1.0 - smoothstep(0.3 * emax, 0.9 * emax, eta);\nout1 = vec(mix(eta, emin, sc4.x), g, yl, (damp + dragc * eta * (1.0 - yl)) * (1.0 - sc4.x));\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-7",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 6,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-8",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-7",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          4
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          5
         ],
         "source": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "source": [
          "obj-7",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-30",
     "patching_rect": [
      590,
      300,
      200,
      22
     ],
     "numinlets": 6,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p visc_chain",
     "outlettype": [
      ""
     ],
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
       60,
       80,
       900,
       600
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "inlet",
         "outlettype": [
          ""
         ],
         "index": 1,
         "comment": "",
         "id": "obj-1",
         "patching_rect": [
          20,
          10,
          30,
          30
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "inlet",
         "outlettype": [
          ""
         ],
         "index": 2,
         "comment": "",
         "id": "obj-2",
         "patching_rect": [
          200,
          10,
          30,
          30
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "inlet",
         "outlettype": [
          ""
         ],
         "index": 3,
         "comment": "",
         "id": "obj-3",
         "patching_rect": [
          380,
          10,
          30,
          30
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "inlet",
         "outlettype": [
          ""
         ],
         "index": 4,
         "comment": "",
         "id": "obj-4",
         "patching_rect": [
          470,
          10,
          30,
          30
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "r cd_visc",
         "outlettype": [
          ""
         ],
         "id": "obj-5",
         "patching_rect": [
          560,
          10,
          73,
          22
         ],
         "numinlets": 1,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-6",
         "patching_rect": [
          20,
          100,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-7",
         "patching_rect": [
          235,
          100,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-8",
         "patching_rect": [
          450,
          100,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-9",
         "patching_rect": [
          665,
          100,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-10",
         "patching_rect": [
          20,
          160,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-11",
         "patching_rect": [
          235,
          160,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-12",
         "patching_rect": [
          450,
          160,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-13",
         "patching_rect": [
          665,
          160,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-14",
         "patching_rect": [
          20,
          220,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-15",
         "patching_rect": [
          235,
          220,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-16",
         "patching_rect": [
          450,
          220,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 4",
             "outlettype": [
              ""
             ],
             "id": "obj-4",
             "patching_rect": [
              510,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "Param a(0.5);\n\npx = 1.0 / dim;\ns = sample(in2, norm);\nrc = sample(in3, norm);\nec = rc.x;\nx0 = sample(in1, norm - vec(px.x, 0.0));\nx1 = sample(in1, norm + vec(px.x, 0.0));\nx2 = sample(in1, norm - vec(0.0, px.y));\nx3 = sample(in1, norm + vec(0.0, px.y));\ne0 = sample(in3, norm - vec(px.x, 0.0));\ne1 = sample(in3, norm + vec(px.x, 0.0));\ne2 = sample(in3, norm - vec(0.0, px.y));\ne3 = sample(in3, norm + vec(0.0, px.y));\nel = 0.5 * (ec + e0.x);\ner = 0.5 * (ec + e1.x);\neb = 0.5 * (ec + e2.x);\net = 0.5 * (ec + e3.x);\nw = el + er + eb + et;\nden = 1.0 + a * w + rc.w;\nvx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;\nvy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;\nsl = sample(in4, norm);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-5",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 4,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-6",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              3
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-6",
              0
             ],
             "source": [
              "obj-5",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-17",
         "patching_rect": [
          665,
          220,
          200,
          22
         ],
         "numinlets": 4,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "outlet",
         "index": 1,
         "comment": "",
         "id": "obj-18",
         "patching_rect": [
          20,
          340,
          30,
          30
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-6",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-6",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-6",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-6",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          0
         ],
         "source": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "source": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          0
         ],
         "source": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-10",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-10",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-10",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-10",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-10",
          0
         ],
         "source": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-11",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-11",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-11",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-11",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-11",
          0
         ],
         "source": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-12",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-12",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-12",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-12",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-12",
          0
         ],
         "source": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          0
         ],
         "source": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          0
         ],
         "source": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
          0
         ],
         "source": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-16",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-16",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-16",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-16",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-16",
          0
         ],
         "source": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-17",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-17",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-17",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-17",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-17",
          0
         ],
         "source": [
          "obj-16",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-6",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-18",
          0
         ],
         "source": [
          "obj-17",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-31",
     "patching_rect": [
      330,
      350,
      130,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t s s",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-32",
     "patching_rect": [
      330,
      400,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "px = 1.0 / dim;\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndv = 0.5 * ((r.x - l.x) + (t.y - b.y));\nout1 = vec(dv, 0.0, 0.0, 1.0);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-2",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 1,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-3",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-33",
     "patching_rect": [
      590,
      440,
      200,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "p press_chain",
     "outlettype": [
      ""
     ],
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
       60,
       80,
       900,
       700
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "inlet",
         "outlettype": [
          ""
         ],
         "index": 1,
         "comment": "",
         "id": "obj-1",
         "patching_rect": [
          20,
          10,
          30,
          30
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "inlet",
         "outlettype": [
          ""
         ],
         "index": 2,
         "comment": "",
         "id": "obj-2",
         "patching_rect": [
          200,
          10,
          30,
          30
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "inlet",
         "outlettype": [
          ""
         ],
         "index": 3,
         "comment": "",
         "id": "obj-3",
         "patching_rect": [
          380,
          10,
          30,
          30
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-4",
         "patching_rect": [
          20,
          100,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-5",
         "patching_rect": [
          235,
          100,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-6",
         "patching_rect": [
          450,
          100,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-7",
         "patching_rect": [
          665,
          100,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-8",
         "patching_rect": [
          20,
          160,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-9",
         "patching_rect": [
          235,
          160,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-10",
         "patching_rect": [
          450,
          160,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-11",
         "patching_rect": [
          665,
          160,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-12",
         "patching_rect": [
          20,
          220,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-13",
         "patching_rect": [
          235,
          220,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-14",
         "patching_rect": [
          450,
          220,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-15",
         "patching_rect": [
          665,
          220,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-16",
         "patching_rect": [
          20,
          280,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-17",
         "patching_rect": [
          235,
          280,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-18",
         "patching_rect": [
          450,
          280,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-19",
         "patching_rect": [
          665,
          280,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-20",
         "patching_rect": [
          20,
          340,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-21",
         "patching_rect": [
          235,
          340,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-22",
         "patching_rect": [
          450,
          340,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-23",
         "patching_rect": [
          665,
          340,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-24",
         "patching_rect": [
          20,
          400,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-25",
         "patching_rect": [
          235,
          400,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-26",
         "patching_rect": [
          450,
          400,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-27",
         "patching_rect": [
          665,
          400,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-28",
         "patching_rect": [
          20,
          460,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-29",
         "patching_rect": [
          235,
          460,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-30",
         "patching_rect": [
          450,
          460,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-31",
         "patching_rect": [
          665,
          460,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-32",
         "patching_rect": [
          20,
          520,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "jit.gl.pix cauldron @type float32",
         "outlettype": [
          "jit_gl_texture",
          ""
         ],
         "patcher": {
          "fileversion": 1,
          "appversion": {
           "major": 9,
           "minor": 0,
           "revision": 0,
           "architecture": "x64",
           "modernui": 1
          },
          "classnamespace": "jit.gen",
          "rect": [
           60,
           80,
           820,
           560
          ],
          "openinpresentation": 0,
          "default_fontsize": 12.0,
          "default_fontface": 0,
          "default_fontname": "Arial",
          "gridonopen": 1,
          "gridsize": [
           15.0,
           15.0
          ],
          "gridsnaponopen": 1,
          "objectsnaponopen": 1,
          "statusbarvisible": 2,
          "toolbarvisible": 1,
          "tallnewobj": 0,
          "boxanimatetime": 200,
          "enablehscroll": 1,
          "enablevscroll": 1,
          "devicewidth": 0.0,
          "description": "",
          "digest": "",
          "tags": "",
          "style": "",
          "subpatcher_template": "",
          "boxes": [
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 1",
             "outlettype": [
              ""
             ],
             "id": "obj-1",
             "patching_rect": [
              30,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 2",
             "outlettype": [
              ""
             ],
             "id": "obj-2",
             "patching_rect": [
              190,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "in 3",
             "outlettype": [
              ""
             ],
             "id": "obj-3",
             "patching_rect": [
              350,
              20,
              40,
              22
             ],
             "numinlets": 0,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "codebox",
             "code": "px = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ndd = sample(in2, norm);\nsl = sample(in3, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\np = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);\np = clamp(p, -50.0, 50.0);\nout1 = vec(c.x, c.y, p, c.w);\n",
             "outlettype": [
              ""
             ],
             "fontface": 0,
             "fontname": "<Monospaced>",
             "fontsize": 12.0,
             "id": "obj-4",
             "patching_rect": [
              30,
              70,
              760,
              420
             ],
             "numinlets": 3,
             "numoutlets": 1
            }
           },
           {
            "box": {
             "maxclass": "newobj",
             "text": "out 1",
             "outlettype": [],
             "id": "obj-5",
             "patching_rect": [
              30,
              510,
              45,
              22
             ],
             "numinlets": 1,
             "numoutlets": 0
            }
           }
          ],
          "lines": [
           {
            "patchline": {
             "destination": [
              "obj-4",
              0
             ],
             "source": [
              "obj-1",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              1
             ],
             "source": [
              "obj-2",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-4",
              2
             ],
             "source": [
              "obj-3",
              0
             ]
            }
           },
           {
            "patchline": {
             "destination": [
              "obj-5",
              0
             ],
             "source": [
              "obj-4",
              0
             ]
            }
           }
          ]
         },
         "id": "obj-33",
         "patching_rect": [
          235,
          520,
          200,
          22
         ],
         "numinlets": 3,
         "numoutlets": 2
        }
       },
       {
        "box": {
         "maxclass": "outlet",
         "index": 1,
         "comment": "",
         "id": "obj-34",
         "patching_rect": [
          20,
          580,
          30,
          30
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-4",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-5",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-5",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-5",
          0
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-6",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-6",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-6",
          0
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-7",
          0
         ],
         "source": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-8",
          0
         ],
         "source": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          0
         ],
         "source": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-10",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-10",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-10",
          0
         ],
         "source": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-11",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-11",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-11",
          0
         ],
         "source": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-12",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-12",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-12",
          0
         ],
         "source": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          0
         ],
         "source": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          0
         ],
         "source": [
          "obj-13",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-15",
          0
         ],
         "source": [
          "obj-14",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-16",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-16",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-16",
          0
         ],
         "source": [
          "obj-15",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-17",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-17",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-17",
          0
         ],
         "source": [
          "obj-16",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-18",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-18",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-18",
          0
         ],
         "source": [
          "obj-17",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-19",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-19",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-19",
          0
         ],
         "source": [
          "obj-18",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-20",
          0
         ],
         "source": [
          "obj-19",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-21",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-21",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-21",
          0
         ],
         "source": [
          "obj-20",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-22",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-22",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-22",
          0
         ],
         "source": [
          "obj-21",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-23",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-23",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-23",
          0
         ],
         "source": [
          "obj-22",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-24",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-24",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-24",
          0
         ],
         "source": [
          "obj-23",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-25",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-25",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-25",
          0
         ],
         "source": [
          "obj-24",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-26",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-26",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-26",
          0
         ],
         "source": [
          "obj-25",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-27",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-27",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-27",
          0
         ],
         "source": [
          "obj-26",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-28",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-28",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-28",
          0
         ],
         "source": [
          "obj-27",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-29",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-29",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-29",
          0
         ],
         "source": [
          "obj-28",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-30",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-30",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-30",
          0
         ],
         "source": [
          "obj-29",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-31",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-31",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-31",
          0
         ],
         "source": [
          "obj-30",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-32",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-32",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-32",
          0
         ],
         "source": [
          "obj-31",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-33",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-33",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-33",
          0
         ],
         "source": [
          "obj-32",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-34",
          0
         ],
         "source": [
          "obj-33",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-34",
     "patching_rect": [
      330,
      490,
      130,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param vmax(3.0);\n\npx = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\nk = (norm.x > px.x) * (norm.x < 1.0 - px.x) * (norm.y > px.y) * (norm.y < 1.0 - px.y);\nsl = sample(in2, norm);\ncode = sl.w;\nfl = floor(mod(code, 2.0));\nfr = floor(mod(floor(code * 0.5), 2.0));\nfb = floor(mod(floor(code * 0.25), 2.0));\nft = floor(mod(floor(code * 0.125), 2.0));\npl = mix(l.z, c.z, fl);\npr = mix(r.z, c.z, fr);\npb = mix(b.z, c.z, fb);\npt = mix(t.z, c.z, ft);\nvx = clamp((c.x - 0.5 * (pr - pl)) * k, 0.0 - vmax, vmax);\nvy = clamp((c.y - 0.5 * (pt - pb)) * k, 0.0 - vmax, vmax);\nout1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), c.z, c.w);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-3",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 2,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-4",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          0
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-35",
     "patching_rect": [
      330,
      540,
      200,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 3",
         "outlettype": [
          ""
         ],
         "id": "obj-3",
         "patching_rect": [
          350,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param kd(0.05);\nParam cool(0.004);\nParam sheat(0.0);\n\npx = 1.0 / dim;\nc = sample(in1, norm);\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\nrr = sample(in2, norm);\nhe3 = sample(in3, norm);\navg = (l.w + r.w + b.w + t.w) * 0.25;\nth = c.w + kd * (avg - c.w) + sheat * rr.x * rr.y * rr.y + 0.012 * clamp(he3.z, -2.0, 2.0);\nth = clamp(th * (1.0 - cool), -0.5, 3.0);\nout1 = vec(c.x, c.y, c.z, th);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-4",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 3,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-5",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-4",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-5",
          0
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-36",
     "patching_rect": [
      330,
      590,
      200,
      22
     ],
     "numinlets": 3,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b s",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-37",
     "patching_rect": [
      330,
      640,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture D_state",
     "outlettype": [
      ""
     ],
     "id": "obj-38",
     "patching_rect": [
      330,
      690,
      164,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param dt(1.0);\nParam sim(256.0);\nParam reset(0.0);\n\nc = sample(in2, norm);\nbx = clamp(norm.x - dt * c.x / sim, 0.0, 1.0);\nby = clamp(norm.y - dt * c.y / sim, 0.0, 1.0);\nd = sample(in1, vec(bx, by));\nokd = (abs(d.x) < 10.0) * (abs(d.y) < 10.0);\nf = clamp((reset > 0.5) + (d.w < 0.5) + (1.0 - okd), 0.0, 1.0);\nu0 = d.x;\nv0 = d.y;\nif (f > 0.5) {\n  u0 = norm.x;\n  v0 = norm.y;\n}\nout1 = vec(u0, v0, 0.0, 1.0);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-3",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 2,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-4",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          0
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-39",
     "patching_rect": [
      330,
      740,
      200,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b s",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-40",
     "patching_rect": [
      330,
      790,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture C_state",
     "outlettype": [
      ""
     ],
     "id": "obj-41",
     "patching_rect": [
      330,
      840,
      164,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 3",
         "outlettype": [
          ""
         ],
         "id": "obj-3",
         "patching_rect": [
          350,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 4",
         "outlettype": [
          ""
         ],
         "id": "obj-4",
         "patching_rect": [
          510,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 5",
         "outlettype": [
          ""
         ],
         "id": "obj-5",
         "patching_rect": [
          670,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 6",
         "outlettype": [
          ""
         ],
         "id": "obj-6",
         "patching_rect": [
          830,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 7",
         "outlettype": [
          ""
         ],
         "id": "obj-7",
         "patching_rect": [
          990,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 8",
         "outlettype": [
          ""
         ],
         "id": "obj-8",
         "patching_rect": [
          1150,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param dt(1.0);\nParam sim(256.0);\nParam mixdiff(0.02);\nParam decay(0.003);\nParam sharpen(0.0);\nParam react(0.0);\nParam react_t(0.0);\nParam reset(0.0);\n\nc = sample(in2, norm);\nea1 = sample(in6, norm);\nea3 = sample(in7, norm);\nmixl = clamp(mixdiff + 0.2 * clamp(ea1.x, -2.0, 2.0), 0.0, 0.9);\nshl = max(sharpen + 0.3 * clamp(ea1.y, 0.0, 2.0), 0.0);\nrl = max(react + 0.5 * clamp(ea3.w, 0.0, 2.0), 0.0);\nbx = clamp(norm.x - dt * c.x / sim, 0.0, 1.0);\nby = clamp(norm.y - dt * c.y / sim, 0.0, 1.0);\nh = sample(in1, vec(bx, by));\npx = 1.0 / dim;\nl = sample(in1, norm - vec(px.x, 0.0));\nr = sample(in1, norm + vec(px.x, 0.0));\nb = sample(in1, norm - vec(0.0, px.y));\nt = sample(in1, norm + vec(0.0, px.y));\ntl = l.x + l.y + l.z + l.w;\ntr = r.x + r.y + r.z + r.w;\ntb = b.x + b.y + b.z + b.w;\ntt = t.x + t.y + t.z + t.w;\ngx = (tr - tl) * 0.5;\ngy = (tt - tb) * 0.5;\nslope = sqrt(gx * gx + gy * gy);\ncc = h;\ntot = cc.x + cc.y + cc.z + cc.w;\nds = tot + 0.0001;\nw0 = cc.x / ds;\nw1 = cc.y / ds;\nw2 = cc.z / ds;\nw3 = cc.w / ds;\ne0 = sample(in3, vec(0.1800, 0.5));\ne1 = sample(in3, vec(0.3800, 0.5));\ne2 = sample(in3, vec(0.5800, 0.5));\ne3 = sample(in3, vec(0.7800, 0.5));\nlev = w0 * e0.x + w1 * e1.x + w2 * e2.x + w3 * e3.x;\nsly = w0 * e0.y + w1 * e1.y + w2 * e2.y + w3 * e3.y;\nlv = lev * smoothstep(sly, 2.0 * sly + 0.0005, slope);\navg = (l + r + b + t) * 0.25;\nhn = h + min(lv + mixl, 0.95) * (avg - h);\np0 = sample(in4, vec(0.0625, 0.5));\nq0 = sample(in4, vec(0.1875, 0.5));\nd0 = norm - vec(p0.x, p0.y);\ng0 = exp(-dot(d0, d0) / (p0.z * p0.z + 0.000001)) * q0.w;\np1 = sample(in4, vec(0.3125, 0.5));\nq1 = sample(in4, vec(0.4375, 0.5));\nd1 = norm - vec(p1.x, p1.y);\ng1 = exp(-dot(d1, d1) / (p1.z * p1.z + 0.000001)) * q1.w;\np2 = sample(in4, vec(0.5625, 0.5));\nq2 = sample(in4, vec(0.6875, 0.5));\nd2 = norm - vec(p2.x, p2.y);\ng2 = exp(-dot(d2, d2) / (p2.z * p2.z + 0.000001)) * q2.w;\np3 = sample(in4, vec(0.8125, 0.5));\nq3 = sample(in4, vec(0.9375, 0.5));\nd3 = norm - vec(p3.x, p3.y);\ng3 = exp(-dot(d3, d3) / (p3.z * p3.z + 0.000001)) * q3.w;\nhn = hn + vec(g0 * p0.w, g1 * p1.w, g2 * p2.w, g3 * p3.w);\nfor (k = 0; k < 48; k += 1) {\n  mu = (k + 0.5) / 48.0;\n  ma = sample(in8, vec(mu, 0.125));\n  mb = sample(in8, vec(mu, 0.375));\n  mc = sample(in8, vec(mu, 0.625));\n  md = norm - vec(ma.x, ma.y);\n  mg = exp(0.0 - dot(md, md) / (2.0 * ma.z * ma.z + 0.000001)) * mc.w;\n  hn = hn + mg * vec((mb.w < 0.5), (mb.w > 0.5) * (mb.w < 1.5), (mb.w > 1.5) * (mb.w < 2.5), (mb.w > 2.5));\n}\ncv = rl * (1.0 + react_t * max(c.w, 0.0)) * hn.x * hn.y * dt;\ncv = min(cv, 2.0 * min(hn.x, hn.y));\nrx = hn.x - 0.5 * cv;\nry = hn.y - 0.5 * cv;\nrz = hn.z + cv;\ndk = 1.0 - decay;\nsol = sample(in5, norm);\nrk = (1.0 - clamp(reset, 0.0, 1.0)) * (1.0 - sol.x);\no_x = clamp(rx * dk * rk, 0.0, 2.0);\no_y = clamp(ry * dk * rk, 0.0, 2.0);\no_z = clamp(rz * dk * rk, 0.0, 2.0);\no_w = clamp(hn.w * dk * rk, 0.0, 2.0);\nokc = (abs(o_x) < 100.0) * (abs(o_y) < 100.0) * (abs(o_z) < 100.0) * (abs(o_w) < 100.0);\nif (okc < 0.5) {\n  o_x = 0.0;\n  o_y = 0.0;\n  o_z = 0.0;\n  o_w = 0.0;\n}\nsm = o_x + o_y + o_z + o_w + 0.0001;\nshp = 1.0 + shl;\nsx = exp(shp * log(o_x / sm + 0.0001));\nsy = exp(shp * log(o_y / sm + 0.0001));\nsz = exp(shp * log(o_z / sm + 0.0001));\nsw = exp(shp * log(o_w / sm + 0.0001));\nssum = sx + sy + sz + sw;\nact = clamp(shl * 10000.0, 0.0, 1.0);\nout1 = vec(mix(o_x, sx / ssum * sm, act), mix(o_y, sy / ssum * sm, act), mix(o_z, sz / ssum * sm, act), mix(o_w, sw / ssum * sm, act));\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-9",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 8,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-10",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-9",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          4
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          5
         ],
         "source": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          6
         ],
         "source": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-9",
          7
         ],
         "source": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-10",
          0
         ],
         "source": [
          "obj-9",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-42",
     "patching_rect": [
      330,
      890,
      200,
      22
     ],
     "numinlets": 8,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b s",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-43",
     "patching_rect": [
      330,
      940,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture D_state",
     "outlettype": [
      ""
     ],
     "id": "obj-44",
     "patching_rect": [
      330,
      990,
      164,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 3",
         "outlettype": [
          ""
         ],
         "id": "obj-3",
         "patching_rect": [
          350,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 4",
         "outlettype": [
          ""
         ],
         "id": "obj-4",
         "patching_rect": [
          510,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 5",
         "outlettype": [
          ""
         ],
         "id": "obj-5",
         "patching_rect": [
          670,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 6",
         "outlettype": [
          ""
         ],
         "id": "obj-6",
         "patching_rect": [
          830,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 7",
         "outlettype": [
          ""
         ],
         "id": "obj-7",
         "patching_rect": [
          990,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 8",
         "outlettype": [
          ""
         ],
         "id": "obj-8",
         "patching_rect": [
          1150,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 9",
         "outlettype": [
          ""
         ],
         "id": "obj-9",
         "patching_rect": [
          1310,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 10",
         "outlettype": [
          ""
         ],
         "id": "obj-10",
         "patching_rect": [
          1470,
          20,
          45,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 11",
         "outlettype": [
          ""
         ],
         "id": "obj-11",
         "patching_rect": [
          1630,
          20,
          45,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 12",
         "outlettype": [
          ""
         ],
         "id": "obj-12",
         "patching_rect": [
          1790,
          20,
          45,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param mode(7.0);\nParam eta_lo(0.01);\nParam eta_hi(100.0);\nParam gscale(8.0);\nParam tmax(1.5);\nParam chk(10.0);\nParam vscale(2.0);\nParam pscale(1.0);\nParam hscale(6.0);\nParam edge(0.04);\nParam lx(-0.4);\nParam ly(0.6);\nParam lz(0.7);\nParam warp_amt(0.35);\nParam guides(1.0);\nParam bh(0.25);\nParam slosh(0.3);\nParam expo(2.4);\nParam hocc(0.8);\nParam hbump(1.0);\n\nd = sample(in1, norm);\ns = sample(in2, norm);\nr = sample(in3, norm);\ncc = sample(in4, norm);\nsol = sample(in7, norm);\nhz1 = sample(in8, norm);\nhz2 = sample(in9, norm);\nfxa = sample(in10, norm);\nfxb = sample(in11, norm);\nfxc = sample(in12, norm);\np0 = sample(in6, vec(0.0625, 0.5));\nq0 = sample(in6, vec(0.1875, 0.5));\nd0 = norm - vec(p0.x, p0.y);\ng0 = exp(-dot(d0, d0) / (p0.z * p0.z + 0.000001)) * q0.w;\np1 = sample(in6, vec(0.3125, 0.5));\nq1 = sample(in6, vec(0.4375, 0.5));\nd1 = norm - vec(p1.x, p1.y);\ng1 = exp(-dot(d1, d1) / (p1.z * p1.z + 0.000001)) * q1.w;\np2 = sample(in6, vec(0.5625, 0.5));\nq2 = sample(in6, vec(0.6875, 0.5));\nd2 = norm - vec(p2.x, p2.y);\ng2 = exp(-dot(d2, d2) / (p2.z * p2.z + 0.000001)) * q2.w;\np3 = sample(in6, vec(0.8125, 0.5));\nq3 = sample(in6, vec(0.9375, 0.5));\nd3 = norm - vec(p3.x, p3.y);\ng3 = exp(-dot(d3, d3) / (p3.z * p3.z + 0.000001)) * q3.w;\ntot = cc.x + cc.y + cc.z + cc.w;\ndn = tot + bh + 0.0001;\nw0 = cc.x / dn;\nw1 = cc.y / dn;\nw2 = cc.z / dn;\nw3 = cc.w / dn;\nw4 = bh / dn;\nm0 = sample(in5, vec(0.1000, 0.5));\nm1 = sample(in5, vec(0.3000, 0.5));\nm2 = sample(in5, vec(0.5000, 0.5));\nm3 = sample(in5, vec(0.7000, 0.5));\nm4 = sample(in5, vec(0.9000, 0.5));\nn0 = sample(in5, vec(0.1400, 0.5));\nn1 = sample(in5, vec(0.3400, 0.5));\nn2 = sample(in5, vec(0.5400, 0.5));\nn3 = sample(in5, vec(0.7400, 0.5));\nn4 = sample(in5, vec(0.9400, 0.5));\ncol_r = w0 * m0.x + w1 * m1.x + w2 * m2.x + w3 * m3.x + w4 * m4.x;\ncol_g = w0 * m0.y + w1 * m1.y + w2 * m2.y + w3 * m3.y + w4 * m4.y;\ncol_b = w0 * m0.z + w1 * m1.z + w2 * m2.z + w3 * m3.z + w4 * m4.z;\nspec = w0 * m0.w + w1 * m1.w + w2 * m2.w + w3 * m3.w + w4 * m4.w;\ngloss = w0 * n0.x + w1 * n1.x + w2 * n2.x + w3 * n3.x + w4 * n4.x;\nrim = w0 * n0.y + w1 * n1.y + w2 * n2.y + w3 * n3.y + w4 * n4.y;\nwrap = w0 * n0.z + w1 * n1.z + w2 * n2.z + w3 * n3.z + w4 * n4.z;\nglow = w0 * n0.w + w1 * n1.w + w2 * n2.w + w3 * n3.w + w4 * n4.w;\neta = r.x;\ngam = r.y;\nyl = r.z;\npdx = d.x - 0.5;\npdy = d.y - 0.5;\nr0 = sqrt(pdx * pdx + pdy * pdy);\nan = atan2(pdy, pdx);\nkr = mod(floor(r0 * chk * 2.0), 2.0);\nks = mod(floor((an + 3.14159265) * 3.8197186), 2.0);\nckp = abs(kr - ks);\nt = 0.0;\nramp = 1.0;\ncr = 0.0;\ncg = 0.0;\ncb = 0.0;\nif (mode < 0.5) {\n  ramp = 0.0;\n  base = 0.25 + 0.5 * ckp;\n  pl = 1.0 - yl;\n  cr = base * (1.0 - 0.5 * pl);\n  cg = base * (0.8 - 0.2 * pl);\n  cb = base * (0.6 + 0.6 * pl);\n} else if (mode < 1.5) {\n  t = (log(eta) - log(eta_lo)) / (log(eta_hi) - log(eta_lo));\n} else if (mode < 2.5) {\n  ramp = 0.0;\n  cr = mix(0.1, 1.0, yl);\n  cg = mix(0.3, 0.5, yl);\n  cb = mix(1.0, 0.1, yl);\n} else if (mode < 3.5) {\n  t = gam * gscale;\n} else if (mode < 4.5) {\n  t = s.w / tmax;\n} else if (mode < 5.5) {\n  ramp = 0.0;\n  cr = 0.5 + vscale * s.x;\n  cg = 0.5 + vscale * s.y;\n  cb = 0.5;\n} else if (mode < 6.5) {\n  t = 0.5 + pscale * s.z;\n} else if (mode < 7.5) {\n  ramp = 0.0;\n  px = 1.0 / dim;\n  hl = sample(in4, norm - vec(px.x, 0.0));\n  hr = sample(in4, norm + vec(px.x, 0.0));\n  hb = sample(in4, norm - vec(0.0, px.y));\n  ht = sample(in4, norm + vec(0.0, px.y));\n  h1l = sample(in8, norm - vec(px.x, 0.0));\n  h1r = sample(in8, norm + vec(px.x, 0.0));\n  h1b = sample(in8, norm - vec(0.0, px.y));\n  h1t = sample(in8, norm + vec(0.0, px.y));\n  ql = sample(in2, norm - vec(px.x, 0.0));\n  qr = sample(in2, norm + vec(px.x, 0.0));\n  qb = sample(in2, norm - vec(0.0, px.y));\n  qt = sample(in2, norm + vec(0.0, px.y));\n  htot = cc.x + cc.y + cc.z + cc.w;\n  hll = hl.x + hl.y + hl.z + hl.w + slosh * clamp(ql.z, -3.0, 3.0) + hbump * h1l.x;\n  hrr = hr.x + hr.y + hr.z + hr.w + slosh * clamp(qr.z, -3.0, 3.0) + hbump * h1r.x;\n  hbb = hb.x + hb.y + hb.z + hb.w + slosh * clamp(qb.z, -3.0, 3.0) + hbump * h1b.x;\n  htt = ht.x + ht.y + ht.z + ht.w + slosh * clamp(qt.z, -3.0, 3.0) + hbump * h1t.x;\n  rm = smoothstep(0.0, edge, htot) * (1.0 - smoothstep(edge, 6.0 * edge, htot));\n  bulge = 1.0 + wrap * rm;\n  gx = (hrr - hll) * 0.5 * hscale * bulge;\n  gy = (htt - hbb) * 0.5 * hscale * bulge;\n  nz = 1.0 / sqrt(gx * gx + gy * gy + 1.0);\n  nx = -gx * nz;\n  ny = -gy * nz;\n  ll = sqrt(lx * lx + ly * ly + lz * lz);\n  lxn = lx / ll;\n  lyn = ly / ll;\n  lzn = lz / ll;\n  ndl = max(nx * lxn + ny * lyn + nz * lzn, 0.0);\n  hzv = lzn + 1.0;\n  hnn = sqrt(lxn * lxn + lyn * lyn + hzv * hzv);\n  ndh = max((nx * lxn + ny * lyn + nz * hzv) / hnn, 0.0001);\n  sp = spec * exp(gloss * log(ndh)) + 0.35 * spec * exp(0.2 * gloss * log(ndh));\n  fr = exp(3.0 * log(max(1.0 - nz, 0.0001)));\n  sp = sp * (1.0 - hocc * hz1.y);\n  thick = clamp(htot, 0.0, 1.0);\n  tint = mix(1.25, 0.8, thick);\n  wv = 1.0 + warp_amt * (2.0 * ckp - 1.0);\n  lit = (0.25 + 0.75 * ndl) * tint * wv * expo * (1.0 - hocc * hz1.y);\n  gl = glow * max(s.w, 0.0);\n  sr = col_r * lit + sp + rim * fr + gl * (0.2 + 3.0 * col_r);\n  sg = col_g * lit + sp + rim * fr + gl * (0.2 + 3.0 * col_g);\n  sb = col_b * lit + sp + rim * fr + gl * (0.2 + 3.0 * col_b);\n  cr = sr;\n  cg = sg;\n  cb = sb;\n} else if (mode < 8.5) {\n  ramp = 0.0;\n  cr = cc.x + cc.w;\n  cg = cc.y + cc.w;\n  cb = cc.z;\n} else if (mode < 9.5) {\n  ramp = 0.0;\n  cr = col_r;\n  cg = col_g;\n  cb = col_b;\n} else if (mode < 10.5) {\n  ramp = 0.0;\n  m0v = exp(-dot(d0, d0) / (p0.z * p0.z + 0.000001));\n  m1v = exp(-dot(d1, d1) / (p1.z * p1.z + 0.000001));\n  m2v = exp(-dot(d2, d2) / (p2.z * p2.z + 0.000001));\n  m3v = exp(-dot(d3, d3) / (p3.z * p3.z + 0.000001));\n  cr = 0.3 * (m0v + m3v) + g0 + g3;\n  cg = 0.3 * (m1v + m3v) + g1 + g3;\n  cb = 0.3 * m2v + g2;\n} else {\n  ramp = 0.0;\n  cr = clamp(4.0 * (abs(fxb.x) + abs(fxb.y)) + 2.0 * (fxc.x + fxc.z), 0.0, 1.0);\n  cg = clamp(0.5 + 0.3 * fxa.z, 0.0, 1.0);\n  cb = clamp(0.5 + 1.2 * fxa.x + 1.0 * fxa.y + 0.3 * fxb.z, 0.0, 1.0);\n}\nt = clamp(t, 0.0, 1.0);\nrr = clamp(t * 3.0, 0.0, 1.0);\nrg = clamp(t * 3.0 - 1.0, 0.0, 1.0);\nrb = clamp(t * 3.0 - 2.0, 0.0, 1.0);\nofr = clamp(mix(cr, rr, ramp), 0.0, 1.0);\nofg = clamp(mix(cg, rg, ramp), 0.0, 1.0);\nofb = clamp(mix(cb, rb, ramp), 0.0, 1.0);\nkb = sol.x * (1.0 - hz1.z);\nspf = sol.w > 15.5;\ncr1 = mix(ofr, mix(0.045, 0.62, spf), kb);\ncg1 = mix(ofg, mix(0.045, 0.64, spf), kb);\ncb1 = mix(ofb, mix(0.05, 0.70, spf), kb);\ncr1 = cr1 * (1.0 - hz2.w) + hz2.x;\ncg1 = cg1 * (1.0 - hz2.w) + hz2.y;\ncb1 = cb1 * (1.0 - hz2.w) + hz2.z;\nde0 = (sqrt(dot(d0, d0)) - p0.z) / 0.006;\nde1 = (sqrt(dot(d1, d1)) - p1.z) / 0.006;\nde2 = (sqrt(dot(d2, d2)) - p2.z) / 0.006;\nde3 = (sqrt(dot(d3, d3)) - p3.z) / 0.006;\nrg0 = exp(0.0 - de0 * de0) * (0.35 + 0.65 * q0.w);\nrg1 = exp(0.0 - de1 * de1) * (0.35 + 0.65 * q1.w);\nrg2 = exp(0.0 - de2 * de2) * (0.35 + 0.65 * q2.w);\nrg3 = exp(0.0 - de3 * de3) * (0.35 + 0.65 * q3.w);\ngk = clamp((rg0 + rg1 + rg2 + rg3) * guides, 0.0, 1.0) * 0.85;\nout1 = vec(mix(cr1, clamp(rg0 + rg3, 0.0, 1.0), gk), mix(cg1, clamp(rg1 + rg3, 0.0, 1.0), gk), mix(cb1, clamp(rg2, 0.0, 1.0), gk), 1.0);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-13",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 12,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-14",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-13",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          3
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          4
         ],
         "source": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          5
         ],
         "source": [
          "obj-6",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          6
         ],
         "source": [
          "obj-7",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          7
         ],
         "source": [
          "obj-8",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          8
         ],
         "source": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          9
         ],
         "source": [
          "obj-10",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          10
         ],
         "source": [
          "obj-11",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-13",
          11
         ],
         "source": [
          "obj-12",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-14",
          0
         ],
         "source": [
          "obj-13",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-45",
     "patching_rect": [
      330,
      1040,
      200,
      22
     ],
     "numinlets": 12,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture S_state",
     "outlettype": [
      ""
     ],
     "id": "obj-46",
     "patching_rect": [
      130,
      130,
      164,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 3",
         "outlettype": [
          ""
         ],
         "id": "obj-3",
         "patching_rect": [
          350,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param R(0.46);\nParam hs(1.0);\n\npx = 1.0 / dim;\ns0 = sample(in1, norm);\np0 = sample(in2, vec(0.25, 0.5));\nq0 = sample(in2, vec(0.75, 0.5));\nax = max(p0.z, 0.0005);\nbx = max(p0.w, 0.0005);\ncs = cos(q0.z);\nsn = sin(q0.z);\nnn = max(q0.w, 1.0);\nhzc = 0.0;\nhzl = 0.0;\nhzr = 0.0;\nhzb = 0.0;\nhzt = 0.0;\nhvx = 0.0;\nhvy = 0.0;\nfor (k = 0; k < 48; k += 1) {\n  hu = (k + 0.5) / 48.0;\n  ha = sample(in3, vec(hu, 0.125));\n  hrr = ha.z * hs * (ha.w > 0.3);\n  hr2 = hrr * hrr;\n  hdx = norm.x - ha.x;\n  hdy = norm.y - ha.y;\n  hec = (hdx + (0.0) * px.x) * (hdx + (0.0) * px.x) + (hdy + (0.0) * px.y) * (hdy + (0.0) * px.y);\n  hhc = (hec < hr2) * (hrr > 0.0005);\n  hzc = max(hzc, hhc);\n  hel = (hdx + (-1.0) * px.x) * (hdx + (-1.0) * px.x) + (hdy + (0.0) * px.y) * (hdy + (0.0) * px.y);\n  hhl = (hel < hr2) * (hrr > 0.0005);\n  hzl = max(hzl, hhl);\n  her = (hdx + (1.0) * px.x) * (hdx + (1.0) * px.x) + (hdy + (0.0) * px.y) * (hdy + (0.0) * px.y);\n  hhr = (her < hr2) * (hrr > 0.0005);\n  hzr = max(hzr, hhr);\n  heb = (hdx + (0.0) * px.x) * (hdx + (0.0) * px.x) + (hdy + (-1.0) * px.y) * (hdy + (-1.0) * px.y);\n  hhb = (heb < hr2) * (hrr > 0.0005);\n  hzb = max(hzb, hhb);\n  het = (hdx + (0.0) * px.x) * (hdx + (0.0) * px.x) + (hdy + (1.0) * px.y) * (hdy + (1.0) * px.y);\n  hht = (het < hr2) * (hrr > 0.0005);\n  hzt = max(hzt, hht);\n  if (hhc > 0.5) {\n    hv = sample(in3, vec(hu, 0.875));\n    hvx = hv.x;\n    hvy = hv.y;\n  }\n}\nxc = norm.x + (0.0) * px.x - p0.x;\nyc = norm.y + (0.0) * px.y - p0.y;\nuc = xc * cs + yc * sn;\nvc = 0.0 - xc * sn + yc * cs;\nec = exp(nn * log(max(abs(uc) / ax, 0.00001))) + exp(nn * log(max(abs(vc) / bx, 0.00001)));\nic = (ec < 1.0) * (p0.z > 0.001);\nwxc = norm.x + (0.0) * px.x - 0.5;\nwyc = norm.y + (0.0) * px.y - 0.5;\nwc = (wxc * wxc + wyc * wyc) > (R * R);\nsc = clamp(ic + wc + hzc, 0.0, 1.0);\nxl = norm.x + (-1.0) * px.x - p0.x;\nyl = norm.y + (0.0) * px.y - p0.y;\nul = xl * cs + yl * sn;\nvl = 0.0 - xl * sn + yl * cs;\nel = exp(nn * log(max(abs(ul) / ax, 0.00001))) + exp(nn * log(max(abs(vl) / bx, 0.00001)));\nil = (el < 1.0) * (p0.z > 0.001);\nwxl = norm.x + (-1.0) * px.x - 0.5;\nwyl = norm.y + (0.0) * px.y - 0.5;\nwl = (wxl * wxl + wyl * wyl) > (R * R);\nsl = clamp(il + wl + hzl, 0.0, 1.0);\nxr = norm.x + (1.0) * px.x - p0.x;\nyr = norm.y + (0.0) * px.y - p0.y;\nur = xr * cs + yr * sn;\nvr = 0.0 - xr * sn + yr * cs;\ner = exp(nn * log(max(abs(ur) / ax, 0.00001))) + exp(nn * log(max(abs(vr) / bx, 0.00001)));\nir = (er < 1.0) * (p0.z > 0.001);\nwxr = norm.x + (1.0) * px.x - 0.5;\nwyr = norm.y + (0.0) * px.y - 0.5;\nwr = (wxr * wxr + wyr * wyr) > (R * R);\nsr = clamp(ir + wr + hzr, 0.0, 1.0);\nxb = norm.x + (0.0) * px.x - p0.x;\nyb = norm.y + (-1.0) * px.y - p0.y;\nub = xb * cs + yb * sn;\nvb = 0.0 - xb * sn + yb * cs;\neb = exp(nn * log(max(abs(ub) / ax, 0.00001))) + exp(nn * log(max(abs(vb) / bx, 0.00001)));\nib = (eb < 1.0) * (p0.z > 0.001);\nwxb = norm.x + (0.0) * px.x - 0.5;\nwyb = norm.y + (-1.0) * px.y - 0.5;\nwb = (wxb * wxb + wyb * wyb) > (R * R);\nsb = clamp(ib + wb + hzb, 0.0, 1.0);\nxt = norm.x + (0.0) * px.x - p0.x;\nyt = norm.y + (1.0) * px.y - p0.y;\nut = xt * cs + yt * sn;\nvt = 0.0 - xt * sn + yt * cs;\net = exp(nn * log(max(abs(ut) / ax, 0.00001))) + exp(nn * log(max(abs(vt) / bx, 0.00001)));\nit = (et < 1.0) * (p0.z > 0.001);\nwxt = norm.x + (0.0) * px.x - 0.5;\nwyt = norm.y + (1.0) * px.y - 0.5;\nwt = (wxt * wxt + wyt * wyt) > (R * R);\nst = clamp(it + wt + hzt, 0.0, 1.0);\ncode = sl + 2.0 * sr + 4.0 * sb + 8.0 * st + 16.0 * ic;\nout1 = vec(sc, q0.x * ic + hvx, q0.y * ic + hvy, code + s0.x * 0.0);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-4",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 3,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-5",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-4",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-5",
          0
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-47",
     "patching_rect": [
      130,
      160,
      200,
      22
     ],
     "numinlets": 3,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t s s",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-48",
     "patching_rect": [
      130,
      190,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture S_state",
     "outlettype": [
      ""
     ],
     "id": "obj-49",
     "patching_rect": [
      130,
      215,
      164,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture S_state",
     "outlettype": [
      ""
     ],
     "id": "obj-50",
     "patching_rect": [
      660,
      560,
      164,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture C_state",
     "outlettype": [
      ""
     ],
     "id": "obj-51",
     "patching_rect": [
      820,
      560,
      164,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture MT",
     "outlettype": [
      ""
     ],
     "id": "obj-52",
     "patching_rect": [
      660,
      600,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture ET",
     "outlettype": [
      ""
     ],
     "id": "obj-53",
     "patching_rect": [
      820,
      600,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture ST",
     "outlettype": [
      ""
     ],
     "id": "obj-54",
     "patching_rect": [
      980,
      600,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture S_disp",
     "outlettype": [
      ""
     ],
     "id": "obj-55",
     "patching_rect": [
      1140,
      560,
      157,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "outlettype": [
      ""
     ],
     "id": "obj-56",
     "patching_rect": [
      660,
      500,
      66,
      22
     ],
     "numinlets": 0,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 600",
     "outlettype": [
      ""
     ],
     "id": "obj-57",
     "patching_rect": [
      660,
      530,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-58",
     "patching_rect": [
      760,
      500,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      238,
      40,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "init",
     "id": "obj-59",
     "patching_rect": [
      790,
      502,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      238,
      24,
      50,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_force",
     "outlettype": [
      ""
     ],
     "id": "obj-60",
     "patching_rect": [
      230,
      540,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_sim",
     "outlettype": [
      ""
     ],
     "id": "obj-61",
     "patching_rect": [
      190,
      160,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_force",
     "outlettype": [
      ""
     ],
     "id": "obj-62",
     "patching_rect": [
      230,
      185,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_reset",
     "outlettype": [
      ""
     ],
     "id": "obj-63",
     "patching_rect": [
      310,
      185,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_sim",
     "outlettype": [
      ""
     ],
     "id": "obj-64",
     "patching_rect": [
      270,
      210,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_therm",
     "outlettype": [
      ""
     ],
     "id": "obj-65",
     "patching_rect": [
      270,
      590,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_sim",
     "outlettype": [
      ""
     ],
     "id": "obj-66",
     "patching_rect": [
      190,
      740,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_reset",
     "outlettype": [
      ""
     ],
     "id": "obj-67",
     "patching_rect": [
      270,
      765,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_sim",
     "outlettype": [
      ""
     ],
     "id": "obj-68",
     "patching_rect": [
      190,
      890,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_reset",
     "outlettype": [
      ""
     ],
     "id": "obj-69",
     "patching_rect": [
      270,
      915,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_hf",
     "outlettype": [
      ""
     ],
     "id": "obj-70",
     "patching_rect": [
      230,
      865,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_view",
     "outlettype": [
      ""
     ],
     "id": "obj-71",
     "patching_rect": [
      270,
      1040,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_base",
     "outlettype": [
      ""
     ],
     "id": "obj-72",
     "patching_rect": [
      800,
      300,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_base",
     "outlettype": [
      ""
     ],
     "id": "obj-73",
     "patching_rect": [
      230,
      1065,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_pot",
     "outlettype": [
      ""
     ],
     "id": "obj-74",
     "patching_rect": [
      70,
      160,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name HP @type float32 @dim 48 4 @filter nearest @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-75",
     "patching_rect": [
      1700,
      230,
      605,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name H1 @type float32 @dim 512 512 @filter linear @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-76",
     "patching_rect": [
      1700,
      255,
      619,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name S_disp @type float32 @dim 256 256 @filter linear",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-77",
     "patching_rect": [
      1700,
      330,
      556,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name H2 @type float32 @dim 512 512 @filter linear @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-78",
     "patching_rect": [
      1700,
      280,
      619,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.matrix cd_hp 4 float32 48 4",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-79",
     "patching_rect": [
      1960,
      230,
      227,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32 @dim 512 512",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "hh = 0.0;\nocc = 0.0;\nfp = 0.0;\nfor (k = 0; k < 48; k += 1) {\n  hu = (k + 0.5) / 48.0;\n  a = sample(in1, vec(hu, 0.125));\n  c = sample(in1, vec(hu, 0.625));\n  d = norm - vec(a.x, a.y);\n  r = max(a.z, 0.0005);\n  q = dot(d, d) / (r * r);\n  hh = hh + c.x * exp(0.0 - q * 1.5) * a.w;\n  occ = max(occ, exp(0.0 - q / 3.5) * c.y * a.w);\n  fp = max(fp, (q < 1.0) * a.w);\n}\nout1 = vec(hh, occ, fp, 0.0);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-2",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 1,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-3",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-80",
     "patching_rect": [
      1030,
      160,
      200,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32 @dim 512 512",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param hdecal(1.0);\nParam hstain(0.25);\n\ncr = 0.0;\ncg = 0.0;\ncb = 0.0;\ncv = 0.0;\nfor (k = 0; k < 48; k += 1) {\n  hu = (k + 0.5) / 48.0;\n  a = sample(in1, vec(hu, 0.125));\n  b = sample(in1, vec(hu, 0.375));\n  c = sample(in1, vec(hu, 0.625));\n  d = norm - vec(a.x, a.y);\n  r = max(a.z, 0.0005);\n  q = dot(d, d) / (r * r);\n  core = (q < 1.0) * a.w * hdecal;\n  halo = exp(0.0 - q / 5.0) * c.z * a.w * hstain;\n  m = clamp(max(core, halo), 0.0, 1.0);\n  cr = cr * (1.0 - m) + b.x * m;\n  cg = cg * (1.0 - m) + b.y * m;\n  cb = cb * (1.0 - m) + b.z * m;\n  cv = cv + m * (1.0 - cv);\n}\nout1 = vec(cr, cg, cb, cv);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-2",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 1,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-3",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-2",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-81",
     "patching_rect": [
      1290,
      160,
      200,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32 @dim 64 64",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 3",
         "outlettype": [
          ""
         ],
         "id": "obj-3",
         "patching_rect": [
          350,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param bh(0.25);\nParam slosh(0.3);\n\no = 0.00390625;\ns = 0.25 * (sample(in1, norm + vec(o, o)) + sample(in1, norm + vec(0.0 - o, o)) + sample(in1, norm + vec(o, 0.0 - o)) + sample(in1, norm - vec(o, o)));\nc = 0.25 * (sample(in2, norm + vec(o, o)) + sample(in2, norm + vec(0.0 - o, o)) + sample(in2, norm + vec(o, 0.0 - o)) + sample(in2, norm - vec(o, o)));\nq = sample(in3, norm);\nh = min(c.x + c.y + c.z + c.w, 2.0) + bh + slosh * clamp(s.z, -3.0, 3.0);\nspf = (q.w > 15.5) * q.x;\nout1 = vec(s.x, s.y, h, spf);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-4",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 3,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-5",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-4",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          2
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-5",
          0
         ],
         "source": [
          "obj-4",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-82",
     "patching_rect": [
      1030,
      330,
      200,
      22
     ],
     "numinlets": 3,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32 @dim 256 256",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param slosh(0.3);\n\ns = sample(in1, norm);\ndh = 0.0;\nfor (k = 0; k < 48; k += 1) {\n  hu = (k + 0.5) / 48.0;\n  a = sample(in2, vec(hu, 0.125));\n  g = sample(in2, vec(hu, 0.875));\n  d = norm - vec(a.x, a.y);\n  r = max(a.z * 1.15, 0.0005);\n  q = dot(d, d) / (r * r);\n  dh = dh + g.w * (1.0 - 0.5 * q) * exp(0.0 - 0.5 * q) * (q < 36.0);\n}\nout1 = vec(s.x, s.y, clamp(s.z, -3.0, 3.0) + dh / max(slosh, 0.05), s.w);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-3",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 2,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-4",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          0
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-83",
     "patching_rect": [
      1550,
      160,
      200,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t s",
     "outlettype": [
      ""
     ],
     "id": "obj-84",
     "patching_rect": [
      1550,
      210,
      40,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t s",
     "outlettype": [
      ""
     ],
     "id": "obj-85",
     "patching_rect": [
      1030,
      210,
      40,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t s",
     "outlettype": [
      ""
     ],
     "id": "obj-86",
     "patching_rect": [
      1290,
      210,
      40,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture HP",
     "outlettype": [
      ""
     ],
     "id": "obj-87",
     "patching_rect": [
      1030,
      120,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture H1",
     "outlettype": [
      ""
     ],
     "id": "obj-88",
     "patching_rect": [
      1030,
      560,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture H2",
     "outlettype": [
      ""
     ],
     "id": "obj-89",
     "patching_rect": [
      1170,
      560,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "js herbs.js",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-90",
     "patching_rect": [
      1030,
      460,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-91",
     "patching_rect": [
      1030,
      420,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture S_state",
     "outlettype": [
      ""
     ],
     "id": "obj-92",
     "patching_rect": [
      1090,
      390,
      164,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name HE @type float32 @dim 48 4 @filter nearest @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-93",
     "patching_rect": [
      1700,
      305,
      605,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.matrix cd_he 4 float32 48 4",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-94",
     "patching_rect": [
      1960,
      305,
      227,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b b b",
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "id": "obj-95",
     "patching_rect": [
      1030,
      500,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 4
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture S_state",
     "outlettype": [
      ""
     ],
     "id": "obj-96",
     "patching_rect": [
      1550,
      120,
      164,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.asyncread cauldron",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-97",
     "patching_rect": [
      1290,
      400,
      185,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name E1 @type float32 @dim 256 256 @filter linear @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-98",
     "patching_rect": [
      1700,
      330,
      619,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name E2 @type float32 @dim 256 256 @filter linear @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-99",
     "patching_rect": [
      1700,
      355,
      619,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name E3 @type float32 @dim 256 256 @filter linear @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-100",
     "patching_rect": [
      1700,
      380,
      619,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32 @dim 256 256",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param fxamt(1.0);\n\ns0 = 0.0;\ns1 = 0.0;\ns2 = 0.0;\ns3 = 0.0;\nfor (k = 0; k < 48; k += 1) {\n  hu = (k + 0.5) / 48.0;\n  a = sample(in1, vec(hu, 0.125));\n  f0 = sample(in2, vec(hu, 0.125));\n  f1 = sample(in2, vec(hu, 0.375));\n  f2 = sample(in2, vec(hu, 0.625));\n  d = norm - vec(a.x, a.y);\n  r = max(a.z * f2.w, 0.0005);\n  q = dot(d, d) / (r * r);\n  w = exp(0.0 - q) * a.w * fxamt;\n  rg = sqrt(q) * exp(0.5 - q) * a.w * fxamt;\n  dl = sqrt(dot(d, d)) + 0.00001;\n  ux = d.x / dl;\n  uy = d.y / dl;\n  s0 = s0 + w * f0.x;\n  s1 = s1 + w * f0.y;\n  s2 = s2 + w * f0.z;\n  s3 = s3 + w * f0.w;\n}\nout1 = vec(s0, s1, s2, s3);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-3",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 2,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-4",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          0
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-101",
     "patching_rect": [
      1550,
      160,
      200,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32 @dim 256 256",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param fxamt(1.0);\n\ns0 = 0.0;\ns1 = 0.0;\ns2 = 0.0;\ns3 = 0.0;\nfor (k = 0; k < 48; k += 1) {\n  hu = (k + 0.5) / 48.0;\n  a = sample(in1, vec(hu, 0.125));\n  f0 = sample(in2, vec(hu, 0.125));\n  f1 = sample(in2, vec(hu, 0.375));\n  f2 = sample(in2, vec(hu, 0.625));\n  d = norm - vec(a.x, a.y);\n  r = max(a.z * f2.w, 0.0005);\n  q = dot(d, d) / (r * r);\n  w = exp(0.0 - q) * a.w * fxamt;\n  rg = sqrt(q) * exp(0.5 - q) * a.w * fxamt;\n  dl = sqrt(dot(d, d)) + 0.00001;\n  ux = d.x / dl;\n  uy = d.y / dl;\n  s0 = s0 + rg * (f1.y * ux - f1.x * uy);\n  s1 = s1 + rg * (f1.y * uy + f1.x * ux);\n  s2 = s2 + w * f1.z;\n  s3 = s3 + w * f1.w;\n}\nout1 = vec(s0, s1, s2, s3);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-3",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 2,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-4",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          0
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-102",
     "patching_rect": [
      1810,
      160,
      200,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.pix cauldron @type float32 @dim 256 256",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "jit.gen",
      "rect": [
       60,
       80,
       820,
       560
      ],
      "openinpresentation": 0,
      "default_fontsize": 12.0,
      "default_fontface": 0,
      "default_fontname": "Arial",
      "gridonopen": 1,
      "gridsize": [
       15.0,
       15.0
      ],
      "gridsnaponopen": 1,
      "objectsnaponopen": 1,
      "statusbarvisible": 2,
      "toolbarvisible": 1,
      "tallnewobj": 0,
      "boxanimatetime": 200,
      "enablehscroll": 1,
      "enablevscroll": 1,
      "devicewidth": 0.0,
      "description": "",
      "digest": "",
      "tags": "",
      "style": "",
      "subpatcher_template": "",
      "boxes": [
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 1",
         "outlettype": [
          ""
         ],
         "id": "obj-1",
         "patching_rect": [
          30,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "in 2",
         "outlettype": [
          ""
         ],
         "id": "obj-2",
         "patching_rect": [
          190,
          20,
          40,
          22
         ],
         "numinlets": 0,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "codebox",
         "code": "Param fxamt(1.0);\n\ns0 = 0.0;\ns1 = 0.0;\ns2 = 0.0;\ns3 = 0.0;\nfor (k = 0; k < 48; k += 1) {\n  hu = (k + 0.5) / 48.0;\n  a = sample(in1, vec(hu, 0.125));\n  f0 = sample(in2, vec(hu, 0.125));\n  f1 = sample(in2, vec(hu, 0.375));\n  f2 = sample(in2, vec(hu, 0.625));\n  d = norm - vec(a.x, a.y);\n  r = max(a.z * f2.w, 0.0005);\n  q = dot(d, d) / (r * r);\n  w = exp(0.0 - q) * a.w * fxamt;\n  rg = sqrt(q) * exp(0.5 - q) * a.w * fxamt;\n  dl = sqrt(dot(d, d)) + 0.00001;\n  ux = d.x / dl;\n  uy = d.y / dl;\n  ca = cos(f2.y);\n  sa = sin(f2.y);\n  s0 = s0 + w * f2.x * ca * ca;\n  s1 = s1 + w * f2.x * ca * sa;\n  s2 = s2 + w * f2.x * sa * sa;\n  s3 = s3 + w * f2.z;\n}\nout1 = vec(s0, s1, s2, s3);\n",
         "outlettype": [
          ""
         ],
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0,
         "id": "obj-3",
         "patching_rect": [
          30,
          70,
          760,
          420
         ],
         "numinlets": 2,
         "numoutlets": 1
        }
       },
       {
        "box": {
         "maxclass": "newobj",
         "text": "out 1",
         "outlettype": [],
         "id": "obj-4",
         "patching_rect": [
          30,
          510,
          45,
          22
         ],
         "numinlets": 1,
         "numoutlets": 0
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "destination": [
          "obj-3",
          0
         ],
         "source": [
          "obj-1",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-3",
          1
         ],
         "source": [
          "obj-2",
          0
         ]
        }
       },
       {
        "patchline": {
         "destination": [
          "obj-4",
          0
         ],
         "source": [
          "obj-3",
          0
         ]
        }
       }
      ]
     },
     "id": "obj-103",
     "patching_rect": [
      2070,
      160,
      200,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t s",
     "outlettype": [
      ""
     ],
     "id": "obj-104",
     "patching_rect": [
      1550,
      210,
      40,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_es",
     "outlettype": [
      ""
     ],
     "id": "obj-105",
     "patching_rect": [
      1480,
      160,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t s",
     "outlettype": [
      ""
     ],
     "id": "obj-106",
     "patching_rect": [
      1810,
      210,
      40,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_es",
     "outlettype": [
      ""
     ],
     "id": "obj-107",
     "patching_rect": [
      1740,
      160,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t s",
     "outlettype": [
      ""
     ],
     "id": "obj-108",
     "patching_rect": [
      2070,
      210,
      40,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_es",
     "outlettype": [
      ""
     ],
     "id": "obj-109",
     "patching_rect": [
      2000,
      160,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture HE",
     "outlettype": [
      ""
     ],
     "id": "obj-110",
     "patching_rect": [
      1170,
      120,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture E1",
     "outlettype": [
      ""
     ],
     "id": "obj-111",
     "patching_rect": [
      1550,
      560,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture E2",
     "outlettype": [
      ""
     ],
     "id": "obj-112",
     "patching_rect": [
      1690,
      560,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "jit_gl_texture E3",
     "outlettype": [
      ""
     ],
     "id": "obj-113",
     "patching_rect": [
      1830,
      560,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_herbs",
     "outlettype": [
      ""
     ],
     "id": "obj-114",
     "patching_rect": [
      960,
      460,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_rb",
     "outlettype": [
      ""
     ],
     "id": "obj-115",
     "patching_rect": [
      960,
      330,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_dent",
     "outlettype": [
      ""
     ],
     "id": "obj-116",
     "patching_rect": [
      1490,
      160,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_hs2",
     "outlettype": [
      ""
     ],
     "id": "obj-117",
     "patching_rect": [
      1220,
      160,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_hsolid",
     "outlettype": [
      ""
     ],
     "id": "obj-118",
     "patching_rect": [
      0,
      160,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "outlettype": [
      ""
     ],
     "id": "obj-119",
     "patching_rect": [
      1330,
      460,
      66,
      22
     ],
     "numinlets": 0,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "planes argb",
     "outlettype": [
      ""
     ],
     "id": "obj-120",
     "patching_rect": [
      1330,
      490,
      87,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "param sim 256",
     "outlettype": [
      ""
     ],
     "id": "obj-121",
     "patching_rect": [
      1410,
      490,
      101,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "0 solid(pot wall + spoon)  1 emit  2 advect  3 rheology(4 substances + base liquid)  4 viscous x12  5 div  6 pressure x30  7 grad  8 thermal  9 warp-map  10 composition  11 view",
     "id": "obj-122",
     "patching_rect": [
      330,
      140,
      1000,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "NON-NEWTONIAN CAULDRON   |   4 emitters pour substances, the spoon stirs, the base liquid fills the pot   |   toggle 'pad Y up' if pads feel inverted",
     "id": "obj-123",
     "patching_rect": [
      20,
      2,
      904,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      10,
      3,
      1200,
      18
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "step",
     "id": "obj-124",
     "patching_rect": [
      62,
      530,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      62,
      24,
      40,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-125",
     "patching_rect": [
      62,
      548,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      62,
      40,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "CLEAR",
     "id": "obj-126",
     "patching_rect": [
      20,
      170,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      114,
      24,
      50,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-127",
     "patching_rect": [
      20,
      190,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      114,
      40,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-128",
     "patching_rect": [
      20,
      220,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "param reset 1",
     "outlettype": [
      ""
     ],
     "id": "obj-129",
     "patching_rect": [
      20,
      250,
      101,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "param reset 0",
     "outlettype": [
      ""
     ],
     "id": "obj-130",
     "patching_rect": [
      130,
      280,
      101,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 300",
     "outlettype": [
      ""
     ],
     "id": "obj-131",
     "patching_rect": [
      130,
      250,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_reset",
     "outlettype": [],
     "id": "obj-132",
     "patching_rect": [
      20,
      310,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 1",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-133",
     "patching_rect": [
      60,
      48,
      45,
      22
     ],
     "numinlets": 2,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "onebang",
     "outlettype": [
      ""
     ],
     "id": "obj-134",
     "patching_rect": [
      60,
      78,
      59,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "reload",
     "id": "obj-135",
     "patching_rect": [
      176,
      530,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      176,
      24,
      50,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-136",
     "patching_rect": [
      176,
      548,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      176,
      40,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pad Y up",
     "id": "obj-137",
     "patching_rect": [
      300,
      530,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      300,
      24,
      60,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-138",
     "patching_rect": [
      300,
      548,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      300,
      40,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1",
     "outlettype": [
      ""
     ],
     "id": "obj-139",
     "patching_rect": [
      330,
      548,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_padflip",
     "outlettype": [],
     "id": "obj-140",
     "patching_rect": [
      300,
      578,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "outlettype": [
      ""
     ],
     "id": "obj-141",
     "patching_rect": [
      610,
      150,
      66,
      22
     ],
     "numinlets": 0,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "read presets.json",
     "outlettype": [
      ""
     ],
     "id": "obj-142",
     "patching_rect": [
      610,
      175,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 500",
     "outlettype": [
      ""
     ],
     "id": "obj-143",
     "patching_rect": [
      610,
      210,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 350",
     "outlettype": [
      ""
     ],
     "id": "obj-144",
     "patching_rect": [
      760,
      530,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "1",
     "outlettype": [
      ""
     ],
     "id": "obj-145",
     "patching_rect": [
      760,
      560,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "view",
     "id": "obj-146",
     "patching_rect": [
      500,
      530,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      500,
      24,
      60,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "material",
      ",",
      "viscosity",
      ",",
      "yielded(plug)",
      ",",
      "shear",
      ",",
      "temperature",
      ",",
      "velocity",
      ",",
      "pressure",
      ",",
      "substance",
      ",",
      "composition",
      ",",
      "mat colours",
      ",",
      "emitters",
      ",",
      "herb fx"
     ],
     "id": "obj-147",
     "patching_rect": [
      700,
      1050,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "presentation": 1,
     "presentation_rect": [
      500,
      40,
      150,
      22
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param mode",
     "outlettype": [
      ""
     ],
     "id": "obj-148",
     "patching_rect": [
      700,
      1080,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-149",
     "patching_rect": [
      700,
      1108,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "7",
     "outlettype": [
      ""
     ],
     "id": "obj-150",
     "patching_rect": [
      860,
      1050,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "counter 0 719",
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "id": "obj-151",
     "patching_rect": [
      20,
      1225,
      101,
      22
     ],
     "numinlets": 4,
     "numoutlets": 4
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "* 0.00872665",
     "outlettype": [
      ""
     ],
     "id": "obj-152",
     "patching_rect": [
      20,
      1250,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "mode": 0,
     "border": 1,
     "bordercolor": [
      0.55,
      0.56,
      0.6,
      1.0
     ],
     "bgcolor": [
      0.86,
      0.87,
      0.91,
      1.0
     ],
     "rounded": 6,
     "background": 1,
     "presentation": 1,
     "presentation_rect": [
      10,
      70,
      295,
      200
     ],
     "id": "obj-153",
     "patching_rect": [
      4010,
      70,
      295,
      200
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "EMITTER 0",
     "id": "obj-154",
     "patching_rect": [
      20,
      1290,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      74,
      200,
      16
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "pictslider",
     "outlettype": [
      "int",
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-155",
     "patching_rect": [
      20,
      1312,
      110,
      110
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      18,
      94,
      112,
      112
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "position",
     "id": "obj-156",
     "patching_rect": [
      20,
      1424,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      208,
      80,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 37 37",
     "outlettype": [
      ""
     ],
     "id": "obj-157",
     "patching_rect": [
      20,
      1426,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "/ 127.",
     "outlettype": [
      ""
     ],
     "id": "obj-158",
     "patching_rect": [
      20,
      1452,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "/ 127.",
     "outlettype": [
      ""
     ],
     "id": "obj-159",
     "patching_rect": [
      80,
      1452,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*(1-$i2)+(1.-$f1)*$i2",
     "outlettype": [
      ""
     ],
     "id": "obj-160",
     "patching_rect": [
      80,
      1480,
      213,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_padflip",
     "outlettype": [
      ""
     ],
     "id": "obj-161",
     "patching_rect": [
      180,
      1456,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-162",
     "patching_rect": [
      20,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-163",
     "patching_rect": [
      180,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-164",
     "patching_rect": [
      150,
      1580,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0.",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-165",
     "patching_rect": [
      150,
      1606,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*cos($f2*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-166",
     "patching_rect": [
      150,
      1632,
      199,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*sin($f2*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-167",
     "patching_rect": [
      150,
      1658,
      199,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-168",
     "patching_rect": [
      20,
      1540,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-169",
     "patching_rect": [
      20,
      1570,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-170",
     "patching_rect": [
      340,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "radius",
     "id": "obj-171",
     "patching_rect": [
      150,
      1312,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      136,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.045",
     "outlettype": [
      ""
     ],
     "id": "obj-172",
     "patching_rect": [
      150,
      1330,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.005,
     "maximum": 0.3,
     "id": "obj-173",
     "patching_rect": [
      150,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      136,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-174",
     "patching_rect": [
      20,
      1600,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pour",
     "id": "obj-175",
     "patching_rect": [
      220,
      1312,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      192,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.025",
     "outlettype": [
      ""
     ],
     "id": "obj-176",
     "patching_rect": [
      220,
      1330,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-177",
     "patching_rect": [
      220,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      192,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-178",
     "patching_rect": [
      180,
      1540,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "heat",
     "id": "obj-179",
     "patching_rect": [
      290,
      1312,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      248,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-180",
     "patching_rect": [
      290,
      1330,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-181",
     "patching_rect": [
      290,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      248,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "push",
     "id": "obj-182",
     "patching_rect": [
      150,
      1362,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      136,
      142,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-183",
     "patching_rect": [
      150,
      1380,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3.0,
     "id": "obj-184",
     "patching_rect": [
      150,
      1402,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      136,
      157,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "angle",
     "id": "obj-185",
     "patching_rect": [
      220,
      1362,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      192,
      142,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0",
     "outlettype": [
      ""
     ],
     "id": "obj-186",
     "patching_rect": [
      220,
      1380,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-187",
     "patching_rect": [
      220,
      1402,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      192,
      157,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-188",
     "patching_rect": [
      290,
      1400,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      136,
      192,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "on",
     "id": "obj-189",
     "patching_rect": [
      290,
      1380,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      164,
      197,
      30,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1",
     "outlettype": [
      ""
     ],
     "id": "obj-190",
     "patching_rect": [
      290,
      1426,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-191",
     "patching_rect": [
      180,
      1570,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-192",
     "patching_rect": [
      330,
      1400,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      200,
      192,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "orbit",
     "id": "obj-193",
     "patching_rect": [
      330,
      1380,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      228,
      197,
      60,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.5+0.30*cos($f1+0.0000)",
     "outlettype": [
      ""
     ],
     "id": "obj-194",
     "patching_rect": [
      290,
      1440,
      213,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.5+0.30*sin($f1+0.0000)",
     "outlettype": [
      ""
     ],
     "id": "obj-195",
     "patching_rect": [
      290,
      1470,
      213,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-196",
     "patching_rect": [
      350,
      1440,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-197",
     "patching_rect": [
      350,
      1470,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "substance",
     "id": "obj-198",
     "patching_rect": [
      20,
      1440,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      224,
      120,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "slime_green",
      ",",
      "violet_goo",
      ",",
      "ember",
      ",",
      "pearl",
      ",",
      "brew_base",
      ",",
      "chocolate",
      ",",
      "ganache",
      ",",
      "caramel",
      ",",
      "milk",
      ",",
      "nougat",
      ",",
      "test_newtonian",
      ",",
      "milk_chocolate"
     ],
     "id": "obj-199",
     "patching_rect": [
      420,
      1722,
      130,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "presentation": 1,
     "presentation_rect": [
      18,
      240,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend get",
     "outlettype": [
      ""
     ],
     "id": "obj-200",
     "patching_rect": [
      420,
      1750,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dict cd_presets",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-201",
     "patching_rect": [
      420,
      1776,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dict.unpack tau_y: K: n: m: eta_min: eta_max: Ea: drag: col_r: col_g: col_b: spec: gloss: rim: wrap: glow: level: slope_y: damp:",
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
      ""
     ],
     "id": "obj-202",
     "patching_rect": [
      420,
      1802,
      220,
      22
     ],
     "numinlets": 1,
     "numoutlets": 20
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0",
     "outlettype": [
      ""
     ],
     "id": "obj-203",
     "patching_rect": [
      560,
      1722,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-204",
     "patching_rect": [
      420,
      1835,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-205",
     "patching_rect": [
      420,
      1859,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-206",
     "patching_rect": [
      420,
      1883,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-207",
     "patching_rect": [
      420,
      1907,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-208",
     "patching_rect": [
      420,
      1931,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-209",
     "patching_rect": [
      420,
      1955,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-210",
     "patching_rect": [
      420,
      1979,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-211",
     "patching_rect": [
      420,
      2003,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 2 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-212",
     "patching_rect": [
      420,
      2027,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 2 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-213",
     "patching_rect": [
      420,
      2051,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 2 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-214",
     "patching_rect": [
      420,
      2075,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 2 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-215",
     "patching_rect": [
      420,
      2099,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 3 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-216",
     "patching_rect": [
      420,
      2123,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 3 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-217",
     "patching_rect": [
      420,
      2147,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 3 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-218",
     "patching_rect": [
      420,
      2171,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 3 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-219",
     "patching_rect": [
      420,
      2195,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 4 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-220",
     "patching_rect": [
      420,
      2219,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 4 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-221",
     "patching_rect": [
      420,
      2243,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 4 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-222",
     "patching_rect": [
      420,
      2267,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "mode": 0,
     "border": 1,
     "bordercolor": [
      0.55,
      0.56,
      0.6,
      1.0
     ],
     "bgcolor": [
      0.86,
      0.87,
      0.91,
      1.0
     ],
     "rounded": 6,
     "background": 1,
     "presentation": 1,
     "presentation_rect": [
      315,
      70,
      295,
      200
     ],
     "id": "obj-223",
     "patching_rect": [
      4315,
      70,
      295,
      200
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "EMITTER 1",
     "id": "obj-224",
     "patching_rect": [
      440,
      1290,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      323,
      74,
      200,
      16
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "pictslider",
     "outlettype": [
      "int",
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-225",
     "patching_rect": [
      440,
      1312,
      110,
      110
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      323,
      94,
      112,
      112
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "position",
     "id": "obj-226",
     "patching_rect": [
      440,
      1424,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      323,
      208,
      80,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 90 37",
     "outlettype": [
      ""
     ],
     "id": "obj-227",
     "patching_rect": [
      440,
      1426,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "/ 127.",
     "outlettype": [
      ""
     ],
     "id": "obj-228",
     "patching_rect": [
      440,
      1452,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "/ 127.",
     "outlettype": [
      ""
     ],
     "id": "obj-229",
     "patching_rect": [
      500,
      1452,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*(1-$i2)+(1.-$f1)*$i2",
     "outlettype": [
      ""
     ],
     "id": "obj-230",
     "patching_rect": [
      500,
      1480,
      213,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_padflip",
     "outlettype": [
      ""
     ],
     "id": "obj-231",
     "patching_rect": [
      600,
      1456,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 2 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-232",
     "patching_rect": [
      440,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 2 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-233",
     "patching_rect": [
      600,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-234",
     "patching_rect": [
      570,
      1580,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0.",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-235",
     "patching_rect": [
      570,
      1606,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*cos($f2*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-236",
     "patching_rect": [
      570,
      1632,
      199,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*sin($f2*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-237",
     "patching_rect": [
      570,
      1658,
      199,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 3 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-238",
     "patching_rect": [
      440,
      1540,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 3 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-239",
     "patching_rect": [
      440,
      1570,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 2 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-240",
     "patching_rect": [
      760,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "radius",
     "id": "obj-241",
     "patching_rect": [
      570,
      1312,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      441,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.045",
     "outlettype": [
      ""
     ],
     "id": "obj-242",
     "patching_rect": [
      570,
      1330,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.005,
     "maximum": 0.3,
     "id": "obj-243",
     "patching_rect": [
      570,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      441,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 2 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-244",
     "patching_rect": [
      440,
      1600,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pour",
     "id": "obj-245",
     "patching_rect": [
      640,
      1312,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      497,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.025",
     "outlettype": [
      ""
     ],
     "id": "obj-246",
     "patching_rect": [
      640,
      1330,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-247",
     "patching_rect": [
      640,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      497,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 3 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-248",
     "patching_rect": [
      600,
      1540,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "heat",
     "id": "obj-249",
     "patching_rect": [
      710,
      1312,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      553,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-250",
     "patching_rect": [
      710,
      1330,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-251",
     "patching_rect": [
      710,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      553,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "push",
     "id": "obj-252",
     "patching_rect": [
      570,
      1362,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      441,
      142,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-253",
     "patching_rect": [
      570,
      1380,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3.0,
     "id": "obj-254",
     "patching_rect": [
      570,
      1402,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      441,
      157,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "angle",
     "id": "obj-255",
     "patching_rect": [
      640,
      1362,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      497,
      142,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 180",
     "outlettype": [
      ""
     ],
     "id": "obj-256",
     "patching_rect": [
      640,
      1380,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-257",
     "patching_rect": [
      640,
      1402,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      497,
      157,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-258",
     "patching_rect": [
      710,
      1400,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      441,
      192,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "on",
     "id": "obj-259",
     "patching_rect": [
      710,
      1380,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      469,
      197,
      30,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1",
     "outlettype": [
      ""
     ],
     "id": "obj-260",
     "patching_rect": [
      710,
      1426,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 3 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-261",
     "patching_rect": [
      600,
      1570,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-262",
     "patching_rect": [
      750,
      1400,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      505,
      192,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "orbit",
     "id": "obj-263",
     "patching_rect": [
      750,
      1380,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      533,
      197,
      60,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.5+0.30*cos($f1+1.5708)",
     "outlettype": [
      ""
     ],
     "id": "obj-264",
     "patching_rect": [
      710,
      1440,
      213,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.5+0.30*sin($f1+1.5708)",
     "outlettype": [
      ""
     ],
     "id": "obj-265",
     "patching_rect": [
      710,
      1470,
      213,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-266",
     "patching_rect": [
      770,
      1440,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-267",
     "patching_rect": [
      770,
      1470,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "substance",
     "id": "obj-268",
     "patching_rect": [
      440,
      1440,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      323,
      224,
      120,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "slime_green",
      ",",
      "violet_goo",
      ",",
      "ember",
      ",",
      "pearl",
      ",",
      "brew_base",
      ",",
      "chocolate",
      ",",
      "ganache",
      ",",
      "caramel",
      ",",
      "milk",
      ",",
      "nougat",
      ",",
      "test_newtonian",
      ",",
      "milk_chocolate"
     ],
     "id": "obj-269",
     "patching_rect": [
      840,
      1722,
      130,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "presentation": 1,
     "presentation_rect": [
      323,
      240,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend get",
     "outlettype": [
      ""
     ],
     "id": "obj-270",
     "patching_rect": [
      840,
      1750,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dict cd_presets",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-271",
     "patching_rect": [
      840,
      1776,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dict.unpack tau_y: K: n: m: eta_min: eta_max: Ea: drag: col_r: col_g: col_b: spec: gloss: rim: wrap: glow: level: slope_y: damp:",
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
      ""
     ],
     "id": "obj-272",
     "patching_rect": [
      840,
      1802,
      220,
      22
     ],
     "numinlets": 1,
     "numoutlets": 20
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "1",
     "outlettype": [
      ""
     ],
     "id": "obj-273",
     "patching_rect": [
      980,
      1722,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 5 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-274",
     "patching_rect": [
      840,
      1835,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 5 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-275",
     "patching_rect": [
      840,
      1859,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 5 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-276",
     "patching_rect": [
      840,
      1883,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 5 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-277",
     "patching_rect": [
      840,
      1907,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 6 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-278",
     "patching_rect": [
      840,
      1931,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 6 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-279",
     "patching_rect": [
      840,
      1955,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 6 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-280",
     "patching_rect": [
      840,
      1979,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 6 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-281",
     "patching_rect": [
      840,
      2003,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 7 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-282",
     "patching_rect": [
      840,
      2027,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 7 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-283",
     "patching_rect": [
      840,
      2051,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 7 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-284",
     "patching_rect": [
      840,
      2075,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 7 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-285",
     "patching_rect": [
      840,
      2099,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 8 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-286",
     "patching_rect": [
      840,
      2123,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 8 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-287",
     "patching_rect": [
      840,
      2147,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 8 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-288",
     "patching_rect": [
      840,
      2171,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 8 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-289",
     "patching_rect": [
      840,
      2195,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 9 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-290",
     "patching_rect": [
      840,
      2219,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 9 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-291",
     "patching_rect": [
      840,
      2243,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 9 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-292",
     "patching_rect": [
      840,
      2267,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "mode": 0,
     "border": 1,
     "bordercolor": [
      0.55,
      0.56,
      0.6,
      1.0
     ],
     "bgcolor": [
      0.86,
      0.87,
      0.91,
      1.0
     ],
     "rounded": 6,
     "background": 1,
     "presentation": 1,
     "presentation_rect": [
      620,
      70,
      295,
      200
     ],
     "id": "obj-293",
     "patching_rect": [
      4620,
      70,
      295,
      200
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "EMITTER 2",
     "id": "obj-294",
     "patching_rect": [
      860,
      1290,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      628,
      74,
      200,
      16
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "pictslider",
     "outlettype": [
      "int",
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-295",
     "patching_rect": [
      860,
      1312,
      110,
      110
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      628,
      94,
      112,
      112
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "position",
     "id": "obj-296",
     "patching_rect": [
      860,
      1424,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      628,
      208,
      80,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 37 90",
     "outlettype": [
      ""
     ],
     "id": "obj-297",
     "patching_rect": [
      860,
      1426,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "/ 127.",
     "outlettype": [
      ""
     ],
     "id": "obj-298",
     "patching_rect": [
      860,
      1452,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "/ 127.",
     "outlettype": [
      ""
     ],
     "id": "obj-299",
     "patching_rect": [
      920,
      1452,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*(1-$i2)+(1.-$f1)*$i2",
     "outlettype": [
      ""
     ],
     "id": "obj-300",
     "patching_rect": [
      920,
      1480,
      213,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_padflip",
     "outlettype": [
      ""
     ],
     "id": "obj-301",
     "patching_rect": [
      1020,
      1456,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 4 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-302",
     "patching_rect": [
      860,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 4 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-303",
     "patching_rect": [
      1020,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-304",
     "patching_rect": [
      990,
      1580,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0.",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-305",
     "patching_rect": [
      990,
      1606,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*cos($f2*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-306",
     "patching_rect": [
      990,
      1632,
      199,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*sin($f2*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-307",
     "patching_rect": [
      990,
      1658,
      199,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 5 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-308",
     "patching_rect": [
      860,
      1540,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 5 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-309",
     "patching_rect": [
      860,
      1570,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 4 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-310",
     "patching_rect": [
      1180,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "radius",
     "id": "obj-311",
     "patching_rect": [
      990,
      1312,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      746,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.045",
     "outlettype": [
      ""
     ],
     "id": "obj-312",
     "patching_rect": [
      990,
      1330,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.005,
     "maximum": 0.3,
     "id": "obj-313",
     "patching_rect": [
      990,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      746,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 4 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-314",
     "patching_rect": [
      860,
      1600,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pour",
     "id": "obj-315",
     "patching_rect": [
      1060,
      1312,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      802,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.02",
     "outlettype": [
      ""
     ],
     "id": "obj-316",
     "patching_rect": [
      1060,
      1330,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-317",
     "patching_rect": [
      1060,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      802,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 5 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-318",
     "patching_rect": [
      1020,
      1540,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "heat",
     "id": "obj-319",
     "patching_rect": [
      1130,
      1312,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      858,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.03",
     "outlettype": [
      ""
     ],
     "id": "obj-320",
     "patching_rect": [
      1130,
      1330,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-321",
     "patching_rect": [
      1130,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      858,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "push",
     "id": "obj-322",
     "patching_rect": [
      990,
      1362,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      746,
      142,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-323",
     "patching_rect": [
      990,
      1380,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3.0,
     "id": "obj-324",
     "patching_rect": [
      990,
      1402,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      746,
      157,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "angle",
     "id": "obj-325",
     "patching_rect": [
      1060,
      1362,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      802,
      142,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 90",
     "outlettype": [
      ""
     ],
     "id": "obj-326",
     "patching_rect": [
      1060,
      1380,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-327",
     "patching_rect": [
      1060,
      1402,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      802,
      157,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-328",
     "patching_rect": [
      1130,
      1400,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      746,
      192,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "on",
     "id": "obj-329",
     "patching_rect": [
      1130,
      1380,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      774,
      197,
      30,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1",
     "outlettype": [
      ""
     ],
     "id": "obj-330",
     "patching_rect": [
      1130,
      1426,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 5 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-331",
     "patching_rect": [
      1020,
      1570,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-332",
     "patching_rect": [
      1170,
      1400,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      810,
      192,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "orbit",
     "id": "obj-333",
     "patching_rect": [
      1170,
      1380,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      838,
      197,
      60,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.5+0.30*cos($f1+3.1416)",
     "outlettype": [
      ""
     ],
     "id": "obj-334",
     "patching_rect": [
      1130,
      1440,
      213,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.5+0.30*sin($f1+3.1416)",
     "outlettype": [
      ""
     ],
     "id": "obj-335",
     "patching_rect": [
      1130,
      1470,
      213,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-336",
     "patching_rect": [
      1190,
      1440,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-337",
     "patching_rect": [
      1190,
      1470,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "substance",
     "id": "obj-338",
     "patching_rect": [
      860,
      1440,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      628,
      224,
      120,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "slime_green",
      ",",
      "violet_goo",
      ",",
      "ember",
      ",",
      "pearl",
      ",",
      "brew_base",
      ",",
      "chocolate",
      ",",
      "ganache",
      ",",
      "caramel",
      ",",
      "milk",
      ",",
      "nougat",
      ",",
      "test_newtonian",
      ",",
      "milk_chocolate"
     ],
     "id": "obj-339",
     "patching_rect": [
      1260,
      1722,
      130,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "presentation": 1,
     "presentation_rect": [
      628,
      240,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend get",
     "outlettype": [
      ""
     ],
     "id": "obj-340",
     "patching_rect": [
      1260,
      1750,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dict cd_presets",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-341",
     "patching_rect": [
      1260,
      1776,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dict.unpack tau_y: K: n: m: eta_min: eta_max: Ea: drag: col_r: col_g: col_b: spec: gloss: rim: wrap: glow: level: slope_y: damp:",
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
      ""
     ],
     "id": "obj-342",
     "patching_rect": [
      1260,
      1802,
      220,
      22
     ],
     "numinlets": 1,
     "numoutlets": 20
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "2",
     "outlettype": [
      ""
     ],
     "id": "obj-343",
     "patching_rect": [
      1400,
      1722,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 10 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-344",
     "patching_rect": [
      1260,
      1835,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 10 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-345",
     "patching_rect": [
      1260,
      1859,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 10 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-346",
     "patching_rect": [
      1260,
      1883,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 10 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-347",
     "patching_rect": [
      1260,
      1907,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 11 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-348",
     "patching_rect": [
      1260,
      1931,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 11 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-349",
     "patching_rect": [
      1260,
      1955,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 11 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-350",
     "patching_rect": [
      1260,
      1979,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 11 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-351",
     "patching_rect": [
      1260,
      2003,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 12 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-352",
     "patching_rect": [
      1260,
      2027,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 12 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-353",
     "patching_rect": [
      1260,
      2051,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 12 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-354",
     "patching_rect": [
      1260,
      2075,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 12 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-355",
     "patching_rect": [
      1260,
      2099,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 13 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-356",
     "patching_rect": [
      1260,
      2123,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 13 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-357",
     "patching_rect": [
      1260,
      2147,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 13 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-358",
     "patching_rect": [
      1260,
      2171,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 13 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-359",
     "patching_rect": [
      1260,
      2195,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 14 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-360",
     "patching_rect": [
      1260,
      2219,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 14 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-361",
     "patching_rect": [
      1260,
      2243,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 14 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-362",
     "patching_rect": [
      1260,
      2267,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "mode": 0,
     "border": 1,
     "bordercolor": [
      0.55,
      0.56,
      0.6,
      1.0
     ],
     "bgcolor": [
      0.86,
      0.87,
      0.91,
      1.0
     ],
     "rounded": 6,
     "background": 1,
     "presentation": 1,
     "presentation_rect": [
      925,
      70,
      295,
      200
     ],
     "id": "obj-363",
     "patching_rect": [
      4925,
      70,
      295,
      200
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "EMITTER 3",
     "id": "obj-364",
     "patching_rect": [
      1280,
      1290,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      933,
      74,
      200,
      16
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "pictslider",
     "outlettype": [
      "int",
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-365",
     "patching_rect": [
      1280,
      1312,
      110,
      110
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      933,
      94,
      112,
      112
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "position",
     "id": "obj-366",
     "patching_rect": [
      1280,
      1424,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      933,
      208,
      80,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 90 90",
     "outlettype": [
      ""
     ],
     "id": "obj-367",
     "patching_rect": [
      1280,
      1426,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "/ 127.",
     "outlettype": [
      ""
     ],
     "id": "obj-368",
     "patching_rect": [
      1280,
      1452,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "/ 127.",
     "outlettype": [
      ""
     ],
     "id": "obj-369",
     "patching_rect": [
      1340,
      1452,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*(1-$i2)+(1.-$f1)*$i2",
     "outlettype": [
      ""
     ],
     "id": "obj-370",
     "patching_rect": [
      1340,
      1480,
      213,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_padflip",
     "outlettype": [
      ""
     ],
     "id": "obj-371",
     "patching_rect": [
      1440,
      1456,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 6 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-372",
     "patching_rect": [
      1280,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 6 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-373",
     "patching_rect": [
      1440,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-374",
     "patching_rect": [
      1410,
      1580,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0.",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-375",
     "patching_rect": [
      1410,
      1606,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*cos($f2*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-376",
     "patching_rect": [
      1410,
      1632,
      199,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*sin($f2*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-377",
     "patching_rect": [
      1410,
      1658,
      199,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 7 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-378",
     "patching_rect": [
      1280,
      1540,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 7 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-379",
     "patching_rect": [
      1280,
      1570,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 6 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-380",
     "patching_rect": [
      1600,
      1510,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "radius",
     "id": "obj-381",
     "patching_rect": [
      1410,
      1312,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1051,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.045",
     "outlettype": [
      ""
     ],
     "id": "obj-382",
     "patching_rect": [
      1410,
      1330,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.005,
     "maximum": 0.3,
     "id": "obj-383",
     "patching_rect": [
      1410,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      1051,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 6 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-384",
     "patching_rect": [
      1280,
      1600,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pour",
     "id": "obj-385",
     "patching_rect": [
      1480,
      1312,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1107,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.025",
     "outlettype": [
      ""
     ],
     "id": "obj-386",
     "patching_rect": [
      1480,
      1330,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-387",
     "patching_rect": [
      1480,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      1107,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 7 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-388",
     "patching_rect": [
      1440,
      1540,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "heat",
     "id": "obj-389",
     "patching_rect": [
      1550,
      1312,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1163,
      94,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-390",
     "patching_rect": [
      1550,
      1330,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-391",
     "patching_rect": [
      1550,
      1352,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      1163,
      109,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "push",
     "id": "obj-392",
     "patching_rect": [
      1410,
      1362,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1051,
      142,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-393",
     "patching_rect": [
      1410,
      1380,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3.0,
     "id": "obj-394",
     "patching_rect": [
      1410,
      1402,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      1051,
      157,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "angle",
     "id": "obj-395",
     "patching_rect": [
      1480,
      1362,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1107,
      142,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess -90",
     "outlettype": [
      ""
     ],
     "id": "obj-396",
     "patching_rect": [
      1480,
      1380,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-397",
     "patching_rect": [
      1480,
      1402,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      1107,
      157,
      52,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-398",
     "patching_rect": [
      1550,
      1400,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      1051,
      192,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "on",
     "id": "obj-399",
     "patching_rect": [
      1550,
      1380,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1079,
      197,
      30,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1",
     "outlettype": [
      ""
     ],
     "id": "obj-400",
     "patching_rect": [
      1550,
      1426,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 7 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-401",
     "patching_rect": [
      1440,
      1570,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-402",
     "patching_rect": [
      1590,
      1400,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      1115,
      192,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "orbit",
     "id": "obj-403",
     "patching_rect": [
      1590,
      1380,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1143,
      197,
      60,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.5+0.30*cos($f1+4.7124)",
     "outlettype": [
      ""
     ],
     "id": "obj-404",
     "patching_rect": [
      1550,
      1440,
      213,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.5+0.30*sin($f1+4.7124)",
     "outlettype": [
      ""
     ],
     "id": "obj-405",
     "patching_rect": [
      1550,
      1470,
      213,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-406",
     "patching_rect": [
      1610,
      1440,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-407",
     "patching_rect": [
      1610,
      1470,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "substance",
     "id": "obj-408",
     "patching_rect": [
      1280,
      1440,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      933,
      224,
      120,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "slime_green",
      ",",
      "violet_goo",
      ",",
      "ember",
      ",",
      "pearl",
      ",",
      "brew_base",
      ",",
      "chocolate",
      ",",
      "ganache",
      ",",
      "caramel",
      ",",
      "milk",
      ",",
      "nougat",
      ",",
      "test_newtonian",
      ",",
      "milk_chocolate"
     ],
     "id": "obj-409",
     "patching_rect": [
      1680,
      1722,
      130,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "presentation": 1,
     "presentation_rect": [
      933,
      240,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend get",
     "outlettype": [
      ""
     ],
     "id": "obj-410",
     "patching_rect": [
      1680,
      1750,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dict cd_presets",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-411",
     "patching_rect": [
      1680,
      1776,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dict.unpack tau_y: K: n: m: eta_min: eta_max: Ea: drag: col_r: col_g: col_b: spec: gloss: rim: wrap: glow: level: slope_y: damp:",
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
      ""
     ],
     "id": "obj-412",
     "patching_rect": [
      1680,
      1802,
      220,
      22
     ],
     "numinlets": 1,
     "numoutlets": 20
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "3",
     "outlettype": [
      ""
     ],
     "id": "obj-413",
     "patching_rect": [
      1820,
      1722,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 15 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-414",
     "patching_rect": [
      1680,
      1835,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 15 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-415",
     "patching_rect": [
      1680,
      1859,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 15 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-416",
     "patching_rect": [
      1680,
      1883,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 15 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-417",
     "patching_rect": [
      1680,
      1907,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 16 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-418",
     "patching_rect": [
      1680,
      1931,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 16 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-419",
     "patching_rect": [
      1680,
      1955,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 16 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-420",
     "patching_rect": [
      1680,
      1979,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 16 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-421",
     "patching_rect": [
      1680,
      2003,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 17 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-422",
     "patching_rect": [
      1680,
      2027,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 17 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-423",
     "patching_rect": [
      1680,
      2051,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 17 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-424",
     "patching_rect": [
      1680,
      2075,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 17 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-425",
     "patching_rect": [
      1680,
      2099,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 18 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-426",
     "patching_rect": [
      1680,
      2123,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 18 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-427",
     "patching_rect": [
      1680,
      2147,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 18 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-428",
     "patching_rect": [
      1680,
      2171,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 18 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-429",
     "patching_rect": [
      1680,
      2195,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 19 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-430",
     "patching_rect": [
      1680,
      2219,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 19 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-431",
     "patching_rect": [
      1680,
      2243,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 19 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-432",
     "patching_rect": [
      1680,
      2267,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "mode": 0,
     "border": 1,
     "bordercolor": [
      0.55,
      0.56,
      0.6,
      1.0
     ],
     "bgcolor": [
      0.86,
      0.89,
      0.88,
      1.0
     ],
     "rounded": 6,
     "background": 1,
     "presentation": 1,
     "presentation_rect": [
      630,
      276,
      610,
      190
     ],
     "id": "obj-433",
     "patching_rect": [
      4630,
      276,
      610,
      190
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "POT + BASE LIQUID",
     "id": "obj-434",
     "patching_rect": [
      700,
      1500,
      112,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      638,
      280,
      300,
      16
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0.46 0.7",
     "outlettype": [
      ""
     ],
     "id": "obj-435",
     "patching_rect": [
      1000,
      1600,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0.",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-436",
     "patching_rect": [
      1000,
      1630,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pot radius",
     "id": "obj-437",
     "patching_rect": [
      700,
      1520,
      70,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      640,
      300,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.46",
     "outlettype": [
      ""
     ],
     "id": "obj-438",
     "patching_rect": [
      700,
      1540,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.2,
     "maximum": 0.49,
     "id": "obj-439",
     "patching_rect": [
      700,
      1564,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      640,
      315,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param R",
     "outlettype": [
      ""
     ],
     "id": "obj-440",
     "patching_rect": [
      700,
      1590,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_pot",
     "outlettype": [],
     "id": "obj-441",
     "patching_rect": [
      700,
      1616,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_mesh",
     "outlettype": [],
     "id": "obj-442",
     "patching_rect": [
      770,
      1616,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-443",
     "patching_rect": [
      840,
      1616,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "base thick",
     "id": "obj-444",
     "patching_rect": [
      800,
      1520,
      70,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      706,
      300,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.25",
     "outlettype": [
      ""
     ],
     "id": "obj-445",
     "patching_rect": [
      800,
      1540,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 2.0,
     "id": "obj-446",
     "patching_rect": [
      800,
      1564,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      706,
      315,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param bh",
     "outlettype": [
      ""
     ],
     "id": "obj-447",
     "patching_rect": [
      800,
      1590,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_base",
     "outlettype": [],
     "id": "obj-448",
     "patching_rect": [
      800,
      1616,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_mesh",
     "outlettype": [],
     "id": "obj-449",
     "patching_rect": [
      870,
      1616,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_rb",
     "outlettype": [],
     "id": "obj-450",
     "patching_rect": [
      940,
      1616,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-451",
     "patching_rect": [
      1010,
      1616,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "slosh",
     "id": "obj-452",
     "patching_rect": [
      900,
      1520,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      772,
      300,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.3",
     "outlettype": [
      ""
     ],
     "id": "obj-453",
     "patching_rect": [
      900,
      1540,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3.0,
     "id": "obj-454",
     "patching_rect": [
      900,
      1564,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      772,
      315,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param slosh",
     "outlettype": [
      ""
     ],
     "id": "obj-455",
     "patching_rect": [
      900,
      1590,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-456",
     "patching_rect": [
      900,
      1616,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_mesh",
     "outlettype": [],
     "id": "obj-457",
     "patching_rect": [
      970,
      1616,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_rb",
     "outlettype": [],
     "id": "obj-458",
     "patching_rect": [
      1040,
      1616,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-459",
     "patching_rect": [
      1110,
      1616,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_dent",
     "outlettype": [],
     "id": "obj-460",
     "patching_rect": [
      1180,
      1616,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pot depth",
     "id": "obj-461",
     "patching_rect": [
      1000,
      1520,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      838,
      300,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.7",
     "outlettype": [
      ""
     ],
     "id": "obj-462",
     "patching_rect": [
      1000,
      1540,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.2,
     "maximum": 1.5,
     "id": "obj-463",
     "patching_rect": [
      1000,
      1564,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      838,
      315,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param pdepth",
     "outlettype": [
      ""
     ],
     "id": "obj-464",
     "patching_rect": [
      1000,
      1590,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-465",
     "patching_rect": [
      1000,
      1616,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "marble",
     "id": "obj-466",
     "patching_rect": [
      700,
      1700,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      640,
      348,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.35",
     "outlettype": [
      ""
     ],
     "id": "obj-467",
     "patching_rect": [
      700,
      1720,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-468",
     "patching_rect": [
      700,
      1744,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      640,
      363,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param warp_amt",
     "outlettype": [
      ""
     ],
     "id": "obj-469",
     "patching_rect": [
      700,
      1770,
      164,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-470",
     "patching_rect": [
      700,
      1796,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "rings",
     "id": "obj-471",
     "patching_rect": [
      800,
      1700,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      706,
      348,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 10.0",
     "outlettype": [
      ""
     ],
     "id": "obj-472",
     "patching_rect": [
      800,
      1720,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 1.0,
     "maximum": 40.0,
     "id": "obj-473",
     "patching_rect": [
      800,
      1744,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      706,
      363,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param chk",
     "outlettype": [
      ""
     ],
     "id": "obj-474",
     "patching_rect": [
      800,
      1770,
      129,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-475",
     "patching_rect": [
      800,
      1796,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "guides",
     "id": "obj-476",
     "patching_rect": [
      900,
      1700,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      772,
      348,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-477",
     "patching_rect": [
      900,
      1720,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-478",
     "patching_rect": [
      900,
      1744,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      772,
      363,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param guides",
     "outlettype": [
      ""
     ],
     "id": "obj-479",
     "patching_rect": [
      900,
      1770,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-480",
     "patching_rect": [
      900,
      1796,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "base liquid substance",
     "id": "obj-481",
     "patching_rect": [
      700,
      1900,
      136,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      640,
      398,
      200,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "slime_green",
      ",",
      "violet_goo",
      ",",
      "ember",
      ",",
      "pearl",
      ",",
      "brew_base",
      ",",
      "chocolate",
      ",",
      "ganache",
      ",",
      "caramel",
      ",",
      "milk",
      ",",
      "nougat",
      ",",
      "test_newtonian",
      ",",
      "milk_chocolate"
     ],
     "id": "obj-482",
     "patching_rect": [
      1100,
      1922,
      130,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "presentation": 1,
     "presentation_rect": [
      640,
      413,
      170,
      22
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend get",
     "outlettype": [
      ""
     ],
     "id": "obj-483",
     "patching_rect": [
      1100,
      1950,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dict cd_presets",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-484",
     "patching_rect": [
      1100,
      1976,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "dict.unpack tau_y: K: n: m: eta_min: eta_max: Ea: drag: col_r: col_g: col_b: spec: gloss: rim: wrap: glow: level: slope_y: damp:",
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
      ""
     ],
     "id": "obj-485",
     "patching_rect": [
      1100,
      2002,
      220,
      22
     ],
     "numinlets": 1,
     "numoutlets": 20
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "4",
     "outlettype": [
      ""
     ],
     "id": "obj-486",
     "patching_rect": [
      1240,
      1922,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 20 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-487",
     "patching_rect": [
      1100,
      2035,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 20 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-488",
     "patching_rect": [
      1100,
      2059,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 20 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-489",
     "patching_rect": [
      1100,
      2083,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 20 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-490",
     "patching_rect": [
      1100,
      2107,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 21 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-491",
     "patching_rect": [
      1100,
      2131,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 21 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-492",
     "patching_rect": [
      1100,
      2155,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 21 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-493",
     "patching_rect": [
      1100,
      2179,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 21 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-494",
     "patching_rect": [
      1100,
      2203,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 22 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-495",
     "patching_rect": [
      1100,
      2227,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 22 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-496",
     "patching_rect": [
      1100,
      2251,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 22 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-497",
     "patching_rect": [
      1100,
      2275,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 22 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-498",
     "patching_rect": [
      1100,
      2299,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 23 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-499",
     "patching_rect": [
      1100,
      2323,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 23 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-500",
     "patching_rect": [
      1100,
      2347,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 23 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-501",
     "patching_rect": [
      1100,
      2371,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 23 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-502",
     "patching_rect": [
      1100,
      2395,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 24 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-503",
     "patching_rect": [
      1100,
      2419,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 24 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-504",
     "patching_rect": [
      1100,
      2443,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 24 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-505",
     "patching_rect": [
      1100,
      2467,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "emitters pour into the base liquid; the spoon stirs it; marble/rings show the stirring as swirls",
     "id": "obj-506",
     "patching_rect": [
      700,
      1950,
      586,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      640,
      440,
      590,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 250",
     "outlettype": [
      ""
     ],
     "id": "obj-507",
     "patching_rect": [
      280,
      578,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "mode": 0,
     "border": 1,
     "bordercolor": [
      0.55,
      0.56,
      0.6,
      1.0
     ],
     "bgcolor": [
      0.89,
      0.88,
      0.84,
      1.0
     ],
     "rounded": 6,
     "background": 1,
     "presentation": 1,
     "presentation_rect": [
      10,
      276,
      610,
      190
     ],
     "id": "obj-508",
     "patching_rect": [
      4010,
      276,
      610,
      190
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "STIRRING SPOON  (superellipse blade: |u/length|^n + |v/width|^n < 1)",
     "id": "obj-509",
     "patching_rect": [
      20,
      1800,
      418,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      280,
      500,
      16
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "pictslider",
     "outlettype": [
      "int",
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-510",
     "patching_rect": [
      20,
      1830,
      110,
      110
     ],
     "numinlets": 2,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      18,
      300,
      112,
      112
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "manual pos (auto off)",
     "id": "obj-511",
     "patching_rect": [
      20,
      1942,
      136,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      414,
      120,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 64 64",
     "outlettype": [
      ""
     ],
     "id": "obj-512",
     "patching_rect": [
      20,
      1966,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "/ 127.",
     "outlettype": [
      ""
     ],
     "id": "obj-513",
     "patching_rect": [
      20,
      1992,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "/ 127.",
     "outlettype": [
      ""
     ],
     "id": "obj-514",
     "patching_rect": [
      80,
      1992,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*(1-$i2)+(1.-$f1)*$i2",
     "outlettype": [
      ""
     ],
     "id": "obj-515",
     "patching_rect": [
      80,
      2020,
      213,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_padflip",
     "outlettype": [
      ""
     ],
     "id": "obj-516",
     "patching_rect": [
      180,
      1996,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-517",
     "patching_rect": [
      20,
      2050,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-518",
     "patching_rect": [
      180,
      2050,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-519",
     "patching_rect": [
      340,
      2050,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-520",
     "patching_rect": [
      500,
      2050,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 1 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-521",
     "patching_rect": [
      20,
      2080,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 2 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-522",
     "patching_rect": [
      180,
      2080,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 3 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-523",
     "patching_rect": [
      340,
      2080,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 1 0 plane 0 val 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-524",
     "patching_rect": [
      500,
      2080,
      150,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0.5 0.5 0. 0.12 0.035 1. 0.9 55. 0",
     "outlettype": [
      ""
     ],
     "id": "obj-525",
     "patching_rect": [
      720,
      1830,
      276,
      22
     ],
     "numinlets": 9,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0. 0. 0. 0. 0. 0",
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
     "id": "obj-526",
     "patching_rect": [
      720,
      1860,
      234,
      22
     ],
     "numinlets": 1,
     "numoutlets": 9
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "length",
     "id": "obj-527",
     "patching_rect": [
      150,
      1852,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      150,
      300,
      64,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.12",
     "outlettype": [
      ""
     ],
     "id": "obj-528",
     "patching_rect": [
      150,
      1870,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.01,
     "maximum": 0.3,
     "id": "obj-529",
     "patching_rect": [
      150,
      1892,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      150,
      315,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "width",
     "id": "obj-530",
     "patching_rect": [
      230,
      1852,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      216,
      300,
      64,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.035",
     "outlettype": [
      ""
     ],
     "id": "obj-531",
     "patching_rect": [
      230,
      1870,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.01,
     "maximum": 0.2,
     "id": "obj-532",
     "patching_rect": [
      230,
      1892,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      216,
      315,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "roundness",
     "id": "obj-533",
     "patching_rect": [
      310,
      1852,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      282,
      300,
      64,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 2.5",
     "outlettype": [
      ""
     ],
     "id": "obj-534",
     "patching_rect": [
      310,
      1870,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 1.0,
     "maximum": 12.0,
     "id": "obj-535",
     "patching_rect": [
      310,
      1892,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      282,
      315,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "blade angle",
     "id": "obj-536",
     "patching_rect": [
      390,
      1852,
      76,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      348,
      300,
      64,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 70.0",
     "outlettype": [
      ""
     ],
     "id": "obj-537",
     "patching_rect": [
      390,
      1870,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-538",
     "patching_rect": [
      390,
      1892,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      348,
      315,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dip",
     "id": "obj-539",
     "patching_rect": [
      470,
      1852,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      414,
      300,
      64,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-540",
     "patching_rect": [
      470,
      1870,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-541",
     "patching_rect": [
      470,
      1892,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      414,
      315,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "stir radius",
     "id": "obj-542",
     "patching_rect": [
      150,
      1902,
      76,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      150,
      348,
      64,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.22",
     "outlettype": [
      ""
     ],
     "id": "obj-543",
     "patching_rect": [
      150,
      1920,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 0.42,
     "id": "obj-544",
     "patching_rect": [
      150,
      1942,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      150,
      363,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "stir deg/fr",
     "id": "obj-545",
     "patching_rect": [
      230,
      1902,
      76,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      216,
      348,
      64,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-546",
     "patching_rect": [
      230,
      1920,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": -6.0,
     "maximum": 6.0,
     "id": "obj-547",
     "patching_rect": [
      230,
      1942,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      216,
      363,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "wobble",
     "id": "obj-548",
     "patching_rect": [
      310,
      1902,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      282,
      348,
      64,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.06",
     "outlettype": [
      ""
     ],
     "id": "obj-549",
     "patching_rect": [
      310,
      1920,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 0.5,
     "id": "obj-550",
     "patching_rect": [
      310,
      1942,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      282,
      363,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "handle len",
     "id": "obj-551",
     "patching_rect": [
      150,
      1952,
      70,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      150,
      396,
      64,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.9",
     "outlettype": [
      ""
     ],
     "id": "obj-552",
     "patching_rect": [
      150,
      1970,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.1,
     "maximum": 2.0,
     "id": "obj-553",
     "patching_rect": [
      150,
      1992,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      150,
      411,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "handle tilt",
     "id": "obj-554",
     "patching_rect": [
      230,
      1952,
      76,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      216,
      396,
      64,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 55.0",
     "outlettype": [
      ""
     ],
     "id": "obj-555",
     "patching_rect": [
      230,
      1970,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 10.0,
     "maximum": 80.0,
     "id": "obj-556",
     "patching_rect": [
      230,
      1992,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      216,
      411,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0.12 1.",
     "outlettype": [
      ""
     ],
     "id": "obj-557",
     "patching_rect": [
      720,
      1950,
      87,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0.035 1.",
     "outlettype": [
      ""
     ],
     "id": "obj-558",
     "patching_rect": [
      820,
      1950,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0.",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-559",
     "patching_rect": [
      720,
      1980,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0.",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-560",
     "patching_rect": [
      820,
      1980,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*$f2*($f2>0.05)",
     "outlettype": [
      ""
     ],
     "id": "obj-561",
     "patching_rect": [
      720,
      2010,
      171,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*$f2*($f2>0.05)",
     "outlettype": [
      ""
     ],
     "id": "obj-562",
     "patching_rect": [
      820,
      2010,
      171,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-563",
     "patching_rect": [
      390,
      1942,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      348,
      365,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "follow",
     "id": "obj-564",
     "patching_rect": [
      390,
      1902,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      348,
      348,
      60,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1",
     "outlettype": [
      ""
     ],
     "id": "obj-565",
     "patching_rect": [
      400,
      1920,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-566",
     "patching_rect": [
      470,
      1942,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      414,
      365,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "auto stir",
     "id": "obj-567",
     "patching_rect": [
      470,
      1902,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      414,
      348,
      60,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1",
     "outlettype": [
      ""
     ],
     "id": "obj-568",
     "patching_rect": [
      480,
      1920,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "shape preset",
     "id": "obj-569",
     "patching_rect": [
      310,
      1952,
      82,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      282,
      396,
      100,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "spoon",
      ",",
      "ladle",
      ",",
      "paddle",
      ",",
      "spatula",
      ",",
      "rod"
     ],
     "id": "obj-570",
     "patching_rect": [
      310,
      1942,
      110,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "presentation": 1,
     "presentation_rect": [
      282,
      411,
      120,
      22
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0 1 2 3 4",
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-571",
     "patching_rect": [
      310,
      1970,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 6
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.12 0.05 2.0 70.0",
     "outlettype": [
      ""
     ],
     "id": "obj-572",
     "patching_rect": [
      310,
      2000,
      136,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "id": "obj-573",
     "patching_rect": [
      310,
      2026,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 4
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.07 0.07 2.0 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-574",
     "patching_rect": [
      380,
      2000,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "id": "obj-575",
     "patching_rect": [
      380,
      2026,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 4
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.14 0.04 4.0 90.0",
     "outlettype": [
      ""
     ],
     "id": "obj-576",
     "patching_rect": [
      450,
      2000,
      136,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "id": "obj-577",
     "patching_rect": [
      450,
      2026,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 4
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.12 0.08 8.0 70.0",
     "outlettype": [
      ""
     ],
     "id": "obj-578",
     "patching_rect": [
      520,
      2000,
      136,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "id": "obj-579",
     "patching_rect": [
      520,
      2026,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 4
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.02 0.02 2.0 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-580",
     "patching_rect": [
      590,
      2000,
      129,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "id": "obj-581",
     "patching_rect": [
      590,
      2026,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 4
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "f",
     "outlettype": [
      ""
     ],
     "id": "obj-582",
     "patching_rect": [
      20,
      2130,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($f1+$f2)-360.*floor(($f1+$f2)/360.)",
     "outlettype": [
      ""
     ],
     "id": "obj-583",
     "patching_rect": [
      60,
      2130,
      297,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0. 0.22 0.06",
     "outlettype": [
      ""
     ],
     "id": "obj-584",
     "patching_rect": [
      20,
      2160,
      122,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0.",
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-585",
     "patching_rect": [
      20,
      2190,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.5+$f2*(1+$f3*sin(3*$f1*0.0174533))*cos($f1*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-586",
     "patching_rect": [
      20,
      2220,
      430,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.5+$f2*(1+$f3*sin(3*$f1*0.0174533))*sin($f1*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-587",
     "patching_rect": [
      320,
      2220,
      430,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 70. 0. 1. 1. 1",
     "outlettype": [
      ""
     ],
     "id": "obj-588",
     "patching_rect": [
      20,
      2260,
      136,
      22
     ],
     "numinlets": 5,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0. 0",
     "outlettype": [
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-589",
     "patching_rect": [
      20,
      2290,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 5
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1+$f4*$f5*($f2+($f3>=0.)*180.-90.)",
     "outlettype": [
      ""
     ],
     "id": "obj-590",
     "patching_rect": [
      20,
      2320,
      297,
      22
     ],
     "numinlets": 5,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*0.0174533",
     "outlettype": [
      ""
     ],
     "id": "obj-591",
     "patching_rect": [
      20,
      2350,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "f 0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-592",
     "patching_rect": [
      340,
      2130,
      45,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "f 0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-593",
     "patching_rect": [
      400,
      2160,
      45,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-594",
     "patching_rect": [
      620,
      2190,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-595",
     "patching_rect": [
      720,
      2190,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t f f",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-596",
     "patching_rect": [
      540,
      2130,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "- 0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-597",
     "patching_rect": [
      540,
      2155,
      45,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "* 256.",
     "outlettype": [
      ""
     ],
     "id": "obj-598",
     "patching_rect": [
      590,
      2155,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "clip -3. 3.",
     "outlettype": [
      ""
     ],
     "id": "obj-599",
     "patching_rect": [
      540,
      2180,
      87,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "slide 4 4",
     "outlettype": [
      ""
     ],
     "id": "obj-600",
     "patching_rect": [
      610,
      2180,
      73,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t f f",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-601",
     "patching_rect": [
      540,
      2220,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "- 0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-602",
     "patching_rect": [
      540,
      2245,
      45,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "* 256.",
     "outlettype": [
      ""
     ],
     "id": "obj-603",
     "patching_rect": [
      590,
      2245,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "clip -3. 3.",
     "outlettype": [
      ""
     ],
     "id": "obj-604",
     "patching_rect": [
      540,
      2270,
      87,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "slide 4 4",
     "outlettype": [
      ""
     ],
     "id": "obj-605",
     "patching_rect": [
      610,
      2270,
      73,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "mode": 0,
     "border": 1,
     "bordercolor": [
      0.55,
      0.56,
      0.6,
      1.0
     ],
     "bgcolor": [
      0.87,
      0.89,
      0.86,
      1.0
     ],
     "rounded": 6,
     "background": 1,
     "presentation": 1,
     "presentation_rect": [
      10,
      472,
      1230,
      64
     ],
     "id": "obj-606",
     "patching_rect": [
      4010,
      472,
      1230,
      64
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "DYNAMICS / MIXING",
     "id": "obj-607",
     "patching_rect": [
      700,
      740,
      112,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      473,
      300,
      14
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dt",
     "id": "obj-608",
     "patching_rect": [
      700,
      760,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-609",
     "patching_rect": [
      700,
      780,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 2.0,
     "id": "obj-610",
     "patching_rect": [
      700,
      804,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      18,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param dt",
     "outlettype": [
      ""
     ],
     "id": "obj-611",
     "patching_rect": [
      700,
      830,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_sim",
     "outlettype": [],
     "id": "obj-612",
     "patching_rect": [
      700,
      856,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "visc a",
     "id": "obj-613",
     "patching_rect": [
      800,
      760,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      98,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-614",
     "patching_rect": [
      800,
      780,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 2.0,
     "id": "obj-615",
     "patching_rect": [
      800,
      804,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      98,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param a",
     "outlettype": [
      ""
     ],
     "id": "obj-616",
     "patching_rect": [
      800,
      830,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_visc",
     "outlettype": [],
     "id": "obj-617",
     "patching_rect": [
      800,
      856,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "buoy",
     "id": "obj-618",
     "patching_rect": [
      900,
      760,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      178,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-619",
     "patching_rect": [
      900,
      780,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-620",
     "patching_rect": [
      900,
      804,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      178,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param buoy",
     "outlettype": [
      ""
     ],
     "id": "obj-621",
     "patching_rect": [
      900,
      830,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_force",
     "outlettype": [],
     "id": "obj-622",
     "patching_rect": [
      900,
      856,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "diffuse T",
     "id": "obj-623",
     "patching_rect": [
      1000,
      760,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      258,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.05",
     "outlettype": [
      ""
     ],
     "id": "obj-624",
     "patching_rect": [
      1000,
      780,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 0.5,
     "id": "obj-625",
     "patching_rect": [
      1000,
      804,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      258,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param kd",
     "outlettype": [
      ""
     ],
     "id": "obj-626",
     "patching_rect": [
      1000,
      830,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_therm",
     "outlettype": [],
     "id": "obj-627",
     "patching_rect": [
      1000,
      856,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "cool",
     "id": "obj-628",
     "patching_rect": [
      1100,
      760,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      338,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.004",
     "outlettype": [
      ""
     ],
     "id": "obj-629",
     "patching_rect": [
      1100,
      780,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 0.1,
     "id": "obj-630",
     "patching_rect": [
      1100,
      804,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      338,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param cool",
     "outlettype": [
      ""
     ],
     "id": "obj-631",
     "patching_rect": [
      1100,
      830,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_therm",
     "outlettype": [],
     "id": "obj-632",
     "patching_rect": [
      1100,
      856,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "shear heat",
     "id": "obj-633",
     "patching_rect": [
      1200,
      760,
      70,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      418,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-634",
     "patching_rect": [
      1200,
      780,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "id": "obj-635",
     "patching_rect": [
      1200,
      804,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      418,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param sheat",
     "outlettype": [
      ""
     ],
     "id": "obj-636",
     "patching_rect": [
      1200,
      830,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_therm",
     "outlettype": [],
     "id": "obj-637",
     "patching_rect": [
      1200,
      856,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "mix diff",
     "id": "obj-638",
     "patching_rect": [
      1300,
      760,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      498,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.02",
     "outlettype": [
      ""
     ],
     "id": "obj-639",
     "patching_rect": [
      1300,
      780,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 0.5,
     "id": "obj-640",
     "patching_rect": [
      1300,
      804,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      498,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param mixdiff",
     "outlettype": [
      ""
     ],
     "id": "obj-641",
     "patching_rect": [
      1300,
      830,
      157,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_hf",
     "outlettype": [],
     "id": "obj-642",
     "patching_rect": [
      1300,
      856,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "sharpen",
     "id": "obj-643",
     "patching_rect": [
      1400,
      760,
      52,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      578,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-644",
     "patching_rect": [
      1400,
      780,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 0.5,
     "id": "obj-645",
     "patching_rect": [
      1400,
      804,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      578,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param sharpen",
     "outlettype": [
      ""
     ],
     "id": "obj-646",
     "patching_rect": [
      1400,
      830,
      157,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_hf",
     "outlettype": [],
     "id": "obj-647",
     "patching_rect": [
      1400,
      856,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "decay",
     "id": "obj-648",
     "patching_rect": [
      700,
      895,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      658,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.003",
     "outlettype": [
      ""
     ],
     "id": "obj-649",
     "patching_rect": [
      700,
      915,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 0.1,
     "id": "obj-650",
     "patching_rect": [
      700,
      939,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      658,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param decay",
     "outlettype": [
      ""
     ],
     "id": "obj-651",
     "patching_rect": [
      700,
      965,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_hf",
     "outlettype": [],
     "id": "obj-652",
     "patching_rect": [
      700,
      991,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "grip",
     "id": "obj-653",
     "patching_rect": [
      800,
      895,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      738,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-654",
     "patching_rect": [
      800,
      915,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-655",
     "patching_rect": [
      800,
      939,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      738,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param grip",
     "outlettype": [
      ""
     ],
     "id": "obj-656",
     "patching_rect": [
      800,
      965,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_force",
     "outlettype": [],
     "id": "obj-657",
     "patching_rect": [
      800,
      991,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "react 0+1>2",
     "id": "obj-658",
     "patching_rect": [
      900,
      895,
      76,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      818,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-659",
     "patching_rect": [
      900,
      915,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-660",
     "patching_rect": [
      900,
      939,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      818,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param react",
     "outlettype": [
      ""
     ],
     "id": "obj-661",
     "patching_rect": [
      900,
      965,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_hf",
     "outlettype": [],
     "id": "obj-662",
     "patching_rect": [
      900,
      991,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "react T",
     "id": "obj-663",
     "patching_rect": [
      1000,
      895,
      52,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      898,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-664",
     "patching_rect": [
      1000,
      915,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 20.0,
     "id": "obj-665",
     "patching_rect": [
      1000,
      939,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      898,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param react_t",
     "outlettype": [
      ""
     ],
     "id": "obj-666",
     "patching_rect": [
      1000,
      965,
      157,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_hf",
     "outlettype": [],
     "id": "obj-667",
     "patching_rect": [
      1000,
      991,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "max speed",
     "id": "obj-668",
     "patching_rect": [
      1100,
      895,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      978,
      488,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 3.0",
     "outlettype": [
      ""
     ],
     "id": "obj-669",
     "patching_rect": [
      1100,
      915,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 10.0,
     "id": "obj-670",
     "patching_rect": [
      1100,
      939,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      978,
      503,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param vmax",
     "outlettype": [
      ""
     ],
     "id": "obj-671",
     "patching_rect": [
      1100,
      965,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_force",
     "outlettype": [],
     "id": "obj-672",
     "patching_rect": [
      1100,
      991,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "mode": 0,
     "border": 1,
     "bordercolor": [
      0.55,
      0.56,
      0.6,
      1.0
     ],
     "bgcolor": [
      0.89,
      0.87,
      0.86,
      1.0
     ],
     "rounded": 6,
     "background": 1,
     "presentation": 1,
     "presentation_rect": [
      10,
      540,
      1230,
      64
     ],
     "id": "obj-673",
     "patching_rect": [
      4010,
      540,
      1230,
      64
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "LOOK (substance view)",
     "id": "obj-674",
     "patching_rect": [
      700,
      1150,
      136,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      541,
      300,
      14
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "normals",
     "id": "obj-675",
     "patching_rect": [
      870,
      1170,
      52,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      556,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 6.0",
     "outlettype": [
      ""
     ],
     "id": "obj-676",
     "patching_rect": [
      870,
      1190,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "id": "obj-677",
     "patching_rect": [
      870,
      1214,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      18,
      571,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param hscale",
     "outlettype": [
      ""
     ],
     "id": "obj-678",
     "patching_rect": [
      870,
      1240,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-679",
     "patching_rect": [
      870,
      1266,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "edge band",
     "id": "obj-680",
     "patching_rect": [
      955,
      1170,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      98,
      556,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.04",
     "outlettype": [
      ""
     ],
     "id": "obj-681",
     "patching_rect": [
      955,
      1190,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "id": "obj-682",
     "patching_rect": [
      955,
      1214,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      98,
      571,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param edge",
     "outlettype": [
      ""
     ],
     "id": "obj-683",
     "patching_rect": [
      955,
      1240,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-684",
     "patching_rect": [
      955,
      1266,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "surf lt x",
     "id": "obj-685",
     "patching_rect": [
      1040,
      1170,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      178,
      556,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess -0.4",
     "outlettype": [
      ""
     ],
     "id": "obj-686",
     "patching_rect": [
      1040,
      1190,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-687",
     "patching_rect": [
      1040,
      1214,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      178,
      571,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param lx",
     "outlettype": [
      ""
     ],
     "id": "obj-688",
     "patching_rect": [
      1040,
      1240,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-689",
     "patching_rect": [
      1040,
      1266,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "surf lt y",
     "id": "obj-690",
     "patching_rect": [
      1125,
      1170,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      258,
      556,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.6",
     "outlettype": [
      ""
     ],
     "id": "obj-691",
     "patching_rect": [
      1125,
      1190,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-692",
     "patching_rect": [
      1125,
      1214,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      258,
      571,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param ly",
     "outlettype": [
      ""
     ],
     "id": "obj-693",
     "patching_rect": [
      1125,
      1240,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-694",
     "patching_rect": [
      1125,
      1266,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "surf lt z",
     "id": "obj-695",
     "patching_rect": [
      1210,
      1170,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      338,
      556,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.7",
     "outlettype": [
      ""
     ],
     "id": "obj-696",
     "patching_rect": [
      1210,
      1190,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-697",
     "patching_rect": [
      1210,
      1214,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      338,
      571,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param lz",
     "outlettype": [
      ""
     ],
     "id": "obj-698",
     "patching_rect": [
      1210,
      1240,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-699",
     "patching_rect": [
      1210,
      1266,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "exposure",
     "id": "obj-700",
     "patching_rect": [
      1295,
      1170,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      418,
      556,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 2.4",
     "outlettype": [
      ""
     ],
     "id": "obj-701",
     "patching_rect": [
      1295,
      1190,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 5.0,
     "id": "obj-702",
     "patching_rect": [
      1295,
      1214,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      418,
      571,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param expo",
     "outlettype": [
      ""
     ],
     "id": "obj-703",
     "patching_rect": [
      1295,
      1240,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-704",
     "patching_rect": [
      1295,
      1266,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.texture cauldron @name V_col @type float32 @dim 512 512 @filter linear @rectangle 0",
     "outlettype": [
      "jit_gl_texture",
      ""
     ],
     "id": "obj-705",
     "patching_rect": [
      1700,
      232,
      640,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.camera cauldron @tripod 0 @locklook 1 @position 0 -2.2 2.0 @lookat 0 0 -0.1 @up 0 0 1 @lens_angle 45 @near_clip 0.05 @far_clip 40",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-706",
     "patching_rect": [
      1700,
      262,
      962,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.light cauldron @name key @position 0.0 -3.2 3.0 @diffuse 1.000 0.930 0.820 1 @specular 1.000 0.930 0.820 1 @ambient 0 0 0 1",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-707",
     "patching_rect": [
      2900,
      292,
      920,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0. 0. 0. 1.",
     "outlettype": [
      ""
     ],
     "id": "obj-708",
     "patching_rect": [
      2900,
      1800,
      122,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t f f f",
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-709",
     "patching_rect": [
      2900,
      1770,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "key",
     "id": "obj-710",
     "patching_rect": [
      3000,
      1700,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      498,
      556,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-711",
     "patching_rect": [
      3000,
      1720,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3.0,
     "id": "obj-712",
     "patching_rect": [
      3000,
      1744,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      498,
      571,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param lamp",
     "outlettype": [
      ""
     ],
     "id": "obj-713",
     "patching_rect": [
      3000,
      1770,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-714",
     "patching_rect": [
      2900,
      1790,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*0.93",
     "outlettype": [
      ""
     ],
     "id": "obj-715",
     "patching_rect": [
      2990,
      1790,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*0.82",
     "outlettype": [
      ""
     ],
     "id": "obj-716",
     "patching_rect": [
      3080,
      1790,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend diffuse",
     "outlettype": [
      ""
     ],
     "id": "obj-717",
     "patching_rect": [
      2900,
      1830,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend specular",
     "outlettype": [
      ""
     ],
     "id": "obj-718",
     "patching_rect": [
      3000,
      1830,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.light cauldron @name fill @position -2.5 1.5 1.8 @diffuse 0.248 0.293 0.405 1 @specular 0.248 0.293 0.405 1 @ambient 0 0 0 1",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-719",
     "patching_rect": [
      2900,
      322,
      927,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0. 0. 0. 1.",
     "outlettype": [
      ""
     ],
     "id": "obj-720",
     "patching_rect": [
      2900,
      1860,
      122,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t f f f",
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-721",
     "patching_rect": [
      2900,
      1830,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "fill",
     "id": "obj-722",
     "patching_rect": [
      3000,
      1850,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      578,
      556,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.45",
     "outlettype": [
      ""
     ],
     "id": "obj-723",
     "patching_rect": [
      3000,
      1870,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3.0,
     "id": "obj-724",
     "patching_rect": [
      3000,
      1894,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      578,
      571,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param lamp",
     "outlettype": [
      ""
     ],
     "id": "obj-725",
     "patching_rect": [
      3000,
      1920,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*0.55",
     "outlettype": [
      ""
     ],
     "id": "obj-726",
     "patching_rect": [
      2900,
      1850,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*0.65",
     "outlettype": [
      ""
     ],
     "id": "obj-727",
     "patching_rect": [
      2990,
      1850,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*0.9",
     "outlettype": [
      ""
     ],
     "id": "obj-728",
     "patching_rect": [
      3080,
      1850,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend diffuse",
     "outlettype": [
      ""
     ],
     "id": "obj-729",
     "patching_rect": [
      2900,
      1890,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend specular",
     "outlettype": [
      ""
     ],
     "id": "obj-730",
     "patching_rect": [
      3000,
      1890,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.light cauldron @name rim @position 0.0 2.8 1.2 @diffuse 0.595 0.630 0.700 1 @specular 0.595 0.630 0.700 1 @ambient 0 0 0 1",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-731",
     "patching_rect": [
      2900,
      352,
      913,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0. 0. 0. 1.",
     "outlettype": [
      ""
     ],
     "id": "obj-732",
     "patching_rect": [
      2900,
      1920,
      122,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t f f f",
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-733",
     "patching_rect": [
      2900,
      1890,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "rim",
     "id": "obj-734",
     "patching_rect": [
      3000,
      2000,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      658,
      556,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.7",
     "outlettype": [
      ""
     ],
     "id": "obj-735",
     "patching_rect": [
      3000,
      2020,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3.0,
     "id": "obj-736",
     "patching_rect": [
      3000,
      2044,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      658,
      571,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param lamp",
     "outlettype": [
      ""
     ],
     "id": "obj-737",
     "patching_rect": [
      3000,
      2070,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*0.85",
     "outlettype": [
      ""
     ],
     "id": "obj-738",
     "patching_rect": [
      2900,
      1910,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*0.9",
     "outlettype": [
      ""
     ],
     "id": "obj-739",
     "patching_rect": [
      2990,
      1910,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-740",
     "patching_rect": [
      3080,
      1910,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend diffuse",
     "outlettype": [
      ""
     ],
     "id": "obj-741",
     "patching_rect": [
      2900,
      1950,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend specular",
     "outlettype": [
      ""
     ],
     "id": "obj-742",
     "patching_rect": [
      3000,
      1950,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t f f f",
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-743",
     "patching_rect": [
      3200,
      1770,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0. 0. 0. 1.",
     "outlettype": [
      ""
     ],
     "id": "obj-744",
     "patching_rect": [
      3200,
      1800,
      122,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend ambient",
     "outlettype": [
      ""
     ],
     "id": "obj-745",
     "patching_rect": [
      3200,
      1830,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "ambient",
     "id": "obj-746",
     "patching_rect": [
      3200,
      1700,
      52,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      738,
      556,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.28",
     "outlettype": [
      ""
     ],
     "id": "obj-747",
     "patching_rect": [
      3200,
      1720,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.5,
     "id": "obj-748",
     "patching_rect": [
      3200,
      1744,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      738,
      571,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param amb",
     "outlettype": [
      ""
     ],
     "id": "obj-749",
     "patching_rect": [
      3200,
      1770,
      129,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t f f",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-750",
     "patching_rect": [
      3300,
      1770,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak position 0. -3.2 3.0",
     "outlettype": [
      ""
     ],
     "id": "obj-751",
     "patching_rect": [
      3300,
      1830,
      178,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "key az",
     "id": "obj-752",
     "patching_rect": [
      3300,
      1700,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      818,
      556,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-753",
     "patching_rect": [
      3300,
      1720,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": -360.0,
     "maximum": 360.0,
     "id": "obj-754",
     "patching_rect": [
      3300,
      1744,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      818,
      571,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param kaz",
     "outlettype": [
      ""
     ],
     "id": "obj-755",
     "patching_rect": [
      3300,
      1770,
      129,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 3.2*sin($f1*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-756",
     "patching_rect": [
      3300,
      1800,
      199,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0-3.2*cos($f1*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-757",
     "patching_rect": [
      3400,
      1800,
      213,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.gridshape cauldron @shape plane @dim 160 160 @shader csurf @texture C_state V_col S_disp @lighting_enable 0 @enable 0",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-758",
     "patching_rect": [
      1700,
      322,
      878,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.shader cauldron @name csurf @file cauldron_surface.jxs",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-759",
     "patching_rect": [
      1900,
      322,
      437,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cd_mesh",
     "outlettype": [
      ""
     ],
     "id": "obj-760",
     "patching_rect": [
      1640,
      322,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "2.5D",
     "id": "obj-761",
     "patching_rect": [
      670,
      530,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      670,
      24,
      40,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-762",
     "patching_rect": [
      1700,
      380,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      670,
      40,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1",
     "outlettype": [
      ""
     ],
     "id": "obj-763",
     "patching_rect": [
      1740,
      380,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-764",
     "patching_rect": [
      1700,
      410,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 1-$i1",
     "outlettype": [
      ""
     ],
     "id": "obj-765",
     "patching_rect": [
      1820,
      410,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-766",
     "patching_rect": [
      1820,
      440,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "3D y flip",
     "id": "obj-767",
     "patching_rect": [
      720,
      530,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      720,
      24,
      60,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-768",
     "patching_rect": [
      1900,
      380,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      720,
      40,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "relief",
     "id": "obj-769",
     "patching_rect": [
      1700,
      470,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      790,
      24,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.25",
     "outlettype": [
      ""
     ],
     "id": "obj-770",
     "patching_rect": [
      1700,
      490,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "id": "obj-771",
     "patching_rect": [
      1700,
      514,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      790,
      39,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param hscale",
     "outlettype": [
      ""
     ],
     "id": "obj-772",
     "patching_rect": [
      1700,
      540,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_mesh",
     "outlettype": [],
     "id": "obj-773",
     "patching_rect": [
      1700,
      566,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-774",
     "patching_rect": [
      1770,
      566,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "mode": 0,
     "border": 1,
     "bordercolor": [
      0.55,
      0.56,
      0.6,
      1.0
     ],
     "bgcolor": [
      0.86,
      0.87,
      0.92,
      1.0
     ],
     "rounded": 6,
     "background": 1,
     "presentation": 1,
     "presentation_rect": [
      10,
      608,
      1230,
      68
     ],
     "id": "obj-775",
     "patching_rect": [
      4010,
      608,
      1230,
      68
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "CAMERA   menu: sliders = presets + turntable   |   walk / fly / orbit (camrig): drag = look or orbit, WASD/arrows move, Q/E down/up, shift sprints, wheel = speed/zoom, Tab next mode, F home, -/= speed",
     "id": "obj-776",
     "patching_rect": [
      1700,
      1900,
      1210,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      610,
      1210,
      14
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 50. 0. 2.6 45. 0. 0. -0.1",
     "outlettype": [
      ""
     ],
     "id": "obj-777",
     "patching_rect": [
      1700,
      2000,
      213,
      22
     ],
     "numinlets": 7,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-778",
     "patching_rect": [
      1700,
      2030,
      199,
      22
     ],
     "numinlets": 1,
     "numoutlets": 7
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "ease ms",
     "id": "obj-779",
     "patching_rect": [
      2600,
      1920,
      52,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      880,
      626,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 150.0",
     "outlettype": [
      ""
     ],
     "id": "obj-780",
     "patching_rect": [
      2600,
      1940,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3000.0,
     "id": "obj-781",
     "patching_rect": [
      2600,
      1964,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      880,
      641,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param ease",
     "outlettype": [
      ""
     ],
     "id": "obj-782",
     "patching_rect": [
      2600,
      1990,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-783",
     "patching_rect": [
      1820,
      2170,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0.",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-784",
     "patching_rect": [
      1820,
      2200,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1+$f2",
     "outlettype": [
      ""
     ],
     "id": "obj-785",
     "patching_rect": [
      1820,
      2230,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0. 150.",
     "outlettype": [
      ""
     ],
     "id": "obj-786",
     "patching_rect": [
      1820,
      2100,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "line 0.0 20",
     "outlettype": [
      ""
     ],
     "id": "obj-787",
     "patching_rect": [
      1820,
      2130,
      87,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "azimuth",
     "id": "obj-788",
     "patching_rect": [
      1820,
      1950,
      52,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      258,
      626,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-789",
     "patching_rect": [
      1820,
      1970,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": -360.0,
     "maximum": 360.0,
     "id": "obj-790",
     "patching_rect": [
      1820,
      1994,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      258,
      641,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param cam_az",
     "outlettype": [
      ""
     ],
     "id": "obj-791",
     "patching_rect": [
      1820,
      2020,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0. 150.",
     "outlettype": [
      ""
     ],
     "id": "obj-792",
     "patching_rect": [
      1700,
      2100,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "line 50.0 20",
     "outlettype": [
      ""
     ],
     "id": "obj-793",
     "patching_rect": [
      1700,
      2130,
      94,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "tilt",
     "id": "obj-794",
     "patching_rect": [
      1700,
      1950,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      178,
      626,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 50.0",
     "outlettype": [
      ""
     ],
     "id": "obj-795",
     "patching_rect": [
      1700,
      1970,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 8.0,
     "maximum": 89.0,
     "id": "obj-796",
     "patching_rect": [
      1700,
      1994,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      178,
      641,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param cam_tilt",
     "outlettype": [
      ""
     ],
     "id": "obj-797",
     "patching_rect": [
      1700,
      2020,
      164,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0. 150.",
     "outlettype": [
      ""
     ],
     "id": "obj-798",
     "patching_rect": [
      1940,
      2100,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "line 2.6 20",
     "outlettype": [
      ""
     ],
     "id": "obj-799",
     "patching_rect": [
      1940,
      2130,
      87,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "distance",
     "id": "obj-800",
     "patching_rect": [
      1940,
      1950,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      338,
      626,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 2.6",
     "outlettype": [
      ""
     ],
     "id": "obj-801",
     "patching_rect": [
      1940,
      1970,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.8,
     "maximum": 8.0,
     "id": "obj-802",
     "patching_rect": [
      1940,
      1994,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      338,
      641,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param cam_dist",
     "outlettype": [
      ""
     ],
     "id": "obj-803",
     "patching_rect": [
      1940,
      2020,
      164,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0. 150.",
     "outlettype": [
      ""
     ],
     "id": "obj-804",
     "patching_rect": [
      2060,
      2100,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "line 45.0 20",
     "outlettype": [
      ""
     ],
     "id": "obj-805",
     "patching_rect": [
      2060,
      2130,
      94,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "fov",
     "id": "obj-806",
     "patching_rect": [
      2060,
      1950,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      418,
      626,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 45.0",
     "outlettype": [
      ""
     ],
     "id": "obj-807",
     "patching_rect": [
      2060,
      1970,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 15.0,
     "maximum": 90.0,
     "id": "obj-808",
     "patching_rect": [
      2060,
      1994,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      418,
      641,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param cam_fov",
     "outlettype": [
      ""
     ],
     "id": "obj-809",
     "patching_rect": [
      2060,
      2020,
      157,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0. 150.",
     "outlettype": [
      ""
     ],
     "id": "obj-810",
     "patching_rect": [
      2180,
      2100,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "line 0.0 20",
     "outlettype": [
      ""
     ],
     "id": "obj-811",
     "patching_rect": [
      2180,
      2130,
      87,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pan x",
     "id": "obj-812",
     "patching_rect": [
      2180,
      1950,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      498,
      626,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-813",
     "patching_rect": [
      2180,
      1970,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": -1.5,
     "maximum": 1.5,
     "id": "obj-814",
     "patching_rect": [
      2180,
      1994,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      498,
      641,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param cam_tx",
     "outlettype": [
      ""
     ],
     "id": "obj-815",
     "patching_rect": [
      2180,
      2020,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0. 150.",
     "outlettype": [
      ""
     ],
     "id": "obj-816",
     "patching_rect": [
      2300,
      2100,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "line 0.0 20",
     "outlettype": [
      ""
     ],
     "id": "obj-817",
     "patching_rect": [
      2300,
      2130,
      87,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pan y",
     "id": "obj-818",
     "patching_rect": [
      2300,
      1950,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      578,
      626,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-819",
     "patching_rect": [
      2300,
      1970,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": -1.5,
     "maximum": 1.5,
     "id": "obj-820",
     "patching_rect": [
      2300,
      1994,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      578,
      641,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param cam_ty",
     "outlettype": [
      ""
     ],
     "id": "obj-821",
     "patching_rect": [
      2300,
      2020,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pack 0. 150.",
     "outlettype": [
      ""
     ],
     "id": "obj-822",
     "patching_rect": [
      2420,
      2100,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "line -0.1 20",
     "outlettype": [
      ""
     ],
     "id": "obj-823",
     "patching_rect": [
      2420,
      2130,
      94,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "height",
     "id": "obj-824",
     "patching_rect": [
      2420,
      1950,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      658,
      626,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess -0.1",
     "outlettype": [
      ""
     ],
     "id": "obj-825",
     "patching_rect": [
      2420,
      1970,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": -1.0,
     "maximum": 1.5,
     "id": "obj-826",
     "patching_rect": [
      2420,
      1994,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      658,
      641,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param cam_tz",
     "outlettype": [
      ""
     ],
     "id": "obj-827",
     "patching_rect": [
      2420,
      2020,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-828",
     "patching_rect": [
      1800,
      2300,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      738,
      642,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "turntable",
     "id": "obj-829",
     "patching_rect": [
      1800,
      2280,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      738,
      626,
      66,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "turn deg/fr",
     "id": "obj-830",
     "patching_rect": [
      2100,
      1950,
      76,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      808,
      626,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.3",
     "outlettype": [
      ""
     ],
     "id": "obj-831",
     "patching_rect": [
      2100,
      1970,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": -3.0,
     "maximum": 3.0,
     "id": "obj-832",
     "patching_rect": [
      2100,
      1994,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      808,
      641,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param turn",
     "outlettype": [
      ""
     ],
     "id": "obj-833",
     "patching_rect": [
      2100,
      2020,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-834",
     "patching_rect": [
      1800,
      2330,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "f",
     "outlettype": [
      ""
     ],
     "id": "obj-835",
     "patching_rect": [
      1800,
      2360,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($f1+$f2)-360.*floor(($f1+$f2)/360.)",
     "outlettype": [
      ""
     ],
     "id": "obj-836",
     "patching_rect": [
      1840,
      2360,
      297,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "view preset",
     "id": "obj-837",
     "patching_rect": [
      1800,
      2400,
      76,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      626,
      100,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "three-quarter",
      ",",
      "top-down",
      ",",
      "low side",
      ",",
      "close-up",
      ",",
      "over the rim",
      ",",
      "wide"
     ],
     "id": "obj-838",
     "patching_rect": [
      1800,
      2420,
      130,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "presentation": 1,
     "presentation_rect": [
      18,
      642,
      130,
      22
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0 1 2 3 4 5",
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-839",
     "patching_rect": [
      1800,
      2450,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 7
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "50.0 0.0 2.6 45.0 0.0 0.0 -0.1",
     "outlettype": [
      ""
     ],
     "id": "obj-840",
     "patching_rect": [
      1800,
      2480,
      220,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-841",
     "patching_rect": [
      1800,
      2510,
      199,
      22
     ],
     "numinlets": 1,
     "numoutlets": 7
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "89.0 0.0 3.0 40.0 0.0 0.0 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-842",
     "patching_rect": [
      1960,
      2480,
      213,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-843",
     "patching_rect": [
      1960,
      2510,
      199,
      22
     ],
     "numinlets": 1,
     "numoutlets": 7
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "76.0 30.0 2.4 50.0 0.0 0.0 0.05",
     "outlettype": [
      ""
     ],
     "id": "obj-844",
     "patching_rect": [
      2120,
      2480,
      227,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-845",
     "patching_rect": [
      2120,
      2510,
      199,
      22
     ],
     "numinlets": 1,
     "numoutlets": 7
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "55.0 0.0 1.4 38.0 0.0 0.0 0.05",
     "outlettype": [
      ""
     ],
     "id": "obj-846",
     "patching_rect": [
      2280,
      2480,
      220,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-847",
     "patching_rect": [
      2280,
      2510,
      199,
      22
     ],
     "numinlets": 1,
     "numoutlets": 7
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "35.0 20.0 1.9 55.0 0.0 0.0 0.1",
     "outlettype": [
      ""
     ],
     "id": "obj-848",
     "patching_rect": [
      2440,
      2480,
      220,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-849",
     "patching_rect": [
      2440,
      2510,
      199,
      22
     ],
     "numinlets": 1,
     "numoutlets": 7
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "60.0 -25.0 4.2 35.0 0.0 0.0 -0.2",
     "outlettype": [
      ""
     ],
     "id": "obj-850",
     "patching_rect": [
      2600,
      2480,
      234,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-851",
     "patching_rect": [
      2600,
      2510,
      199,
      22
     ],
     "numinlets": 1,
     "numoutlets": 7
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "reset",
     "id": "obj-852",
     "patching_rect": [
      1800,
      2560,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      960,
      626,
      40,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-853",
     "patching_rect": [
      1800,
      2580,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      960,
      642,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "50.0 0.0 2.6 45.0 0.0 0.0 -0.1",
     "outlettype": [
      ""
     ],
     "id": "obj-854",
     "patching_rect": [
      1840,
      2580,
      220,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack 0. 0. 0. 0. 0. 0. 0.",
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "id": "obj-855",
     "patching_rect": [
      1840,
      2610,
      199,
      22
     ],
     "numinlets": 1,
     "numoutlets": 7
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0",
     "outlettype": [
      ""
     ],
     "id": "obj-856",
     "patching_rect": [
      2000,
      2580,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "v8 camrig.js",
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-857",
     "patching_rect": [
      1700,
      2700,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "js camrig_zup.js",
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-858",
     "patching_rect": [
      1700,
      2760,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "key",
     "outlettype": [
      "int",
      "int",
      "int",
      "int"
     ],
     "id": "obj-859",
     "patching_rect": [
      1900,
      2640,
      40,
      22
     ],
     "numinlets": 1,
     "numoutlets": 4
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "keyup",
     "outlettype": [
      "int",
      "int",
      "int",
      "int"
     ],
     "id": "obj-860",
     "patching_rect": [
      1980,
      2640,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 4
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend keydown",
     "outlettype": [
      ""
     ],
     "id": "obj-861",
     "patching_rect": [
      1900,
      2670,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend keyup",
     "outlettype": [
      ""
     ],
     "id": "obj-862",
     "patching_rect": [
      1980,
      2670,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "modifiers 20",
     "outlettype": [
      "int",
      "int",
      "int",
      "int",
      "int",
      "int"
     ],
     "id": "obj-863",
     "patching_rect": [
      2080,
      2640,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 6
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "change",
     "outlettype": [
      ""
     ],
     "id": "obj-864",
     "patching_rect": [
      2080,
      2670,
      52,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend sprint",
     "outlettype": [
      ""
     ],
     "id": "obj-865",
     "patching_rect": [
      2080,
      2700,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "outlettype": [
      ""
     ],
     "id": "obj-866",
     "patching_rect": [
      2200,
      2610,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "sendwindow idlemouse 1, sendwindow mousewheel 1",
     "outlettype": [
      ""
     ],
     "id": "obj-867",
     "patching_rect": [
      2200,
      2640,
      339,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "viewsize 880 700, lens 45, clip 0.05 40",
     "outlettype": [
      ""
     ],
     "id": "obj-868",
     "patching_rect": [
      2460,
      2640,
      283,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "delay 600",
     "outlettype": [
      ""
     ],
     "id": "obj-869",
     "patching_rect": [
      2200,
      2670,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "init",
     "outlettype": [
      ""
     ],
     "id": "obj-870",
     "patching_rect": [
      2200,
      2700,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "sliders",
      ",",
      "walk",
      ",",
      "fly",
      ",",
      "orbit"
     ],
     "id": "obj-871",
     "patching_rect": [
      2400,
      2700,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "presentation": 1,
     "presentation_rect": [
      1000,
      642,
      54,
      22
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "camera",
     "id": "obj-872",
     "patching_rect": [
      2400,
      2650,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1000,
      626,
      54,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0",
     "outlettype": [
      ""
     ],
     "id": "obj-873",
     "patching_rect": [
      2400,
      2670,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b i",
     "outlettype": [
      "",
      ""
     ],
     "id": "obj-874",
     "patching_rect": [
      2400,
      2730,
      45,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $i1==0",
     "outlettype": [
      ""
     ],
     "id": "obj-875",
     "patching_rect": [
      2400,
      2760,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $i1>0",
     "outlettype": [
      ""
     ],
     "id": "obj-876",
     "patching_rect": [
      2500,
      2760,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend locklook",
     "outlettype": [
      ""
     ],
     "id": "obj-877",
     "patching_rect": [
      2400,
      2790,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-878",
     "patching_rect": [
      2500,
      2790,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 1 2 3",
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "id": "obj-879",
     "patching_rect": [
      2600,
      2760,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 4
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "mode walk",
     "outlettype": [
      ""
     ],
     "id": "obj-880",
     "patching_rect": [
      2600,
      2790,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "mode fly",
     "outlettype": [
      ""
     ],
     "id": "obj-881",
     "patching_rect": [
      2670,
      2790,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "mode orbit",
     "outlettype": [
      ""
     ],
     "id": "obj-882",
     "patching_rect": [
      2740,
      2790,
      80,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-883",
     "patching_rect": [
      2400,
      2820,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-884",
     "patching_rect": [
      2500,
      2820,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-885",
     "patching_rect": [
      2600,
      2820,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "gate 1",
     "outlettype": [
      ""
     ],
     "id": "obj-886",
     "patching_rect": [
      2700,
      2820,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.12-$f1-0.3",
     "outlettype": [
      ""
     ],
     "id": "obj-887",
     "patching_rect": [
      2800,
      2730,
      129,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend floor",
     "outlettype": [
      ""
     ],
     "id": "obj-888",
     "patching_rect": [
      2800,
      2760,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 2.2*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-889",
     "patching_rect": [
      2900,
      2730,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend pot",
     "outlettype": [
      ""
     ],
     "id": "obj-890",
     "patching_rect": [
      2900,
      2760,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lens",
     "outlettype": [
      ""
     ],
     "id": "obj-891",
     "patching_rect": [
      3000,
      2730,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.01,
     "maximum": 20.0,
     "id": "obj-892",
     "patching_rect": [
      3100,
      2700,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      1058,
      642,
      48,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 2.0",
     "outlettype": [
      ""
     ],
     "id": "obj-893",
     "patching_rect": [
      3100,
      2670,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend movespeed",
     "outlettype": [
      ""
     ],
     "id": "obj-894",
     "patching_rect": [
      3100,
      2730,
      129,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "move",
     "id": "obj-895",
     "patching_rect": [
      3100,
      2650,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1058,
      626,
      50,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.01,
     "maximum": 2.0,
     "id": "obj-896",
     "patching_rect": [
      3200,
      2700,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      1110,
      642,
      48,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.25",
     "outlettype": [
      ""
     ],
     "id": "obj-897",
     "patching_rect": [
      3200,
      2670,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend looksens",
     "outlettype": [
      ""
     ],
     "id": "obj-898",
     "patching_rect": [
      3200,
      2730,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "look",
     "id": "obj-899",
     "patching_rect": [
      3200,
      2650,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1110,
      626,
      50,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.2,
     "maximum": 5.0,
     "id": "obj-900",
     "patching_rect": [
      3300,
      2700,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      1161,
      642,
      48,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.65",
     "outlettype": [
      ""
     ],
     "id": "obj-901",
     "patching_rect": [
      3300,
      2670,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend eyeheight",
     "outlettype": [
      ""
     ],
     "id": "obj-902",
     "patching_rect": [
      3300,
      2730,
      129,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "eye",
     "id": "obj-903",
     "patching_rect": [
      3300,
      2650,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1161,
      626,
      50,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f4+$f3*sin($f1*0.0174533)*sin($f2*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-904",
     "patching_rect": [
      2300,
      2000,
      360,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f4-$f3*sin($f1*0.0174533)*cos($f2*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-905",
     "patching_rect": [
      2500,
      2000,
      360,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f3+$f2*cos($f1*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-906",
     "patching_rect": [
      2700,
      2000,
      227,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak position 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-907",
     "patching_rect": [
      2500,
      2050,
      157,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak lookat 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-908",
     "patching_rect": [
      2900,
      2050,
      143,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend lens_angle",
     "outlettype": [
      ""
     ],
     "id": "obj-909",
     "patching_rect": [
      3100,
      2050,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param camaz",
     "outlettype": [
      ""
     ],
     "id": "obj-910",
     "patching_rect": [
      3100,
      2100,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-911",
     "patching_rect": [
      3100,
      2130,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.gridshape cauldron @shape opencylinder @dim 48 8 @color 0.07 0.07 0.08 1 @lighting_enable 1 @smooth_shading 1 @enable 0",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-912",
     "patching_rect": [
      2300,
      800,
      892,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak position 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-913",
     "patching_rect": [
      2300,
      850,
      157,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-914",
     "patching_rect": [
      2400,
      880,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-916",
     "patching_rect": [
      2520,
      880,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.12-$f1*0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-918",
     "patching_rect": [
      2640,
      880,
      129,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak scale 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-919",
     "patching_rect": [
      2300,
      850,
      136,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 2.1*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-920",
     "patching_rect": [
      2400,
      880,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 2.1*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-921",
     "patching_rect": [
      2520,
      880,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-922",
     "patching_rect": [
      2640,
      880,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.gridshape cauldron @shape opencylinder @dim 48 2 @color 0.14 0.14 0.15 1 @lighting_enable 1 @smooth_shading 1 @enable 0",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-923",
     "patching_rect": [
      2300,
      800,
      892,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak position 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-924",
     "patching_rect": [
      2300,
      850,
      157,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-925",
     "patching_rect": [
      2400,
      910,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-927",
     "patching_rect": [
      2520,
      910,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.12-0.02",
     "outlettype": [
      ""
     ],
     "id": "obj-929",
     "patching_rect": [
      2640,
      910,
      108,
      22
     ],
     "numinlets": 0,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak scale 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-930",
     "patching_rect": [
      2300,
      850,
      136,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 2.2*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-931",
     "patching_rect": [
      2400,
      910,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 2.2*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-932",
     "patching_rect": [
      2520,
      910,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.03",
     "outlettype": [
      ""
     ],
     "id": "obj-933",
     "patching_rect": [
      2640,
      910,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.gridshape cauldron @shape circle @dim 48 2 @color 0.04 0.04 0.045 1 @lighting_enable 1 @smooth_shading 1 @enable 0",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-935",
     "patching_rect": [
      2300,
      800,
      857,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak position 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-936",
     "patching_rect": [
      2300,
      850,
      157,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-937",
     "patching_rect": [
      2400,
      940,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-939",
     "patching_rect": [
      2520,
      940,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.12-$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-941",
     "patching_rect": [
      2640,
      940,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak scale 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-942",
     "patching_rect": [
      2300,
      850,
      136,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 2.1*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-943",
     "patching_rect": [
      2400,
      940,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 2.1*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-944",
     "patching_rect": [
      2520,
      940,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-945",
     "patching_rect": [
      2640,
      940,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.gridshape cauldron @shape sphere @dim 16 16 @color 0.07 0.07 0.08 1 @lighting_enable 1 @smooth_shading 1 @enable 0",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-947",
     "patching_rect": [
      2300,
      800,
      857,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak position 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-948",
     "patching_rect": [
      2300,
      850,
      157,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.0000*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-949",
     "patching_rect": [
      2400,
      970,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 1.5000*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-950",
     "patching_rect": [
      2520,
      970,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.12-$f1-0.12",
     "outlettype": [
      ""
     ],
     "id": "obj-951",
     "patching_rect": [
      2640,
      970,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak scale 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-952",
     "patching_rect": [
      2300,
      850,
      136,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.12",
     "outlettype": [
      ""
     ],
     "id": "obj-953",
     "patching_rect": [
      2400,
      970,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.12",
     "outlettype": [
      ""
     ],
     "id": "obj-955",
     "patching_rect": [
      2520,
      970,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.2",
     "outlettype": [
      ""
     ],
     "id": "obj-957",
     "patching_rect": [
      2640,
      970,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.gridshape cauldron @shape sphere @dim 16 16 @color 0.07 0.07 0.08 1 @lighting_enable 1 @smooth_shading 1 @enable 0",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-959",
     "patching_rect": [
      2300,
      800,
      857,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak position 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-960",
     "patching_rect": [
      2300,
      850,
      157,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr -1.2990*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-961",
     "patching_rect": [
      2400,
      1000,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr -0.7500*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-962",
     "patching_rect": [
      2520,
      1000,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.12-$f1-0.12",
     "outlettype": [
      ""
     ],
     "id": "obj-963",
     "patching_rect": [
      2640,
      1000,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak scale 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-964",
     "patching_rect": [
      2300,
      850,
      136,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.12",
     "outlettype": [
      ""
     ],
     "id": "obj-965",
     "patching_rect": [
      2400,
      1000,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.12",
     "outlettype": [
      ""
     ],
     "id": "obj-967",
     "patching_rect": [
      2520,
      1000,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.2",
     "outlettype": [
      ""
     ],
     "id": "obj-969",
     "patching_rect": [
      2640,
      1000,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.gridshape cauldron @shape sphere @dim 16 16 @color 0.07 0.07 0.08 1 @lighting_enable 1 @smooth_shading 1 @enable 0",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-971",
     "patching_rect": [
      2300,
      800,
      857,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak position 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-972",
     "patching_rect": [
      2300,
      850,
      157,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 1.2990*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-973",
     "patching_rect": [
      2400,
      1030,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr -0.7500*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-974",
     "patching_rect": [
      2520,
      1030,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.12-$f1-0.12",
     "outlettype": [
      ""
     ],
     "id": "obj-975",
     "patching_rect": [
      2640,
      1030,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak scale 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-976",
     "patching_rect": [
      2300,
      850,
      136,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.12",
     "outlettype": [
      ""
     ],
     "id": "obj-977",
     "patching_rect": [
      2400,
      1030,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.12",
     "outlettype": [
      ""
     ],
     "id": "obj-979",
     "patching_rect": [
      2520,
      1030,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.2",
     "outlettype": [
      ""
     ],
     "id": "obj-981",
     "patching_rect": [
      2640,
      1030,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.gridshape cauldron @shape circle @dim 32 2 @color 0.09 0.075 0.06 1 @lighting_enable 1 @smooth_shading 1 @enable 0",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-983",
     "patching_rect": [
      2300,
      800,
      857,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak position 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-984",
     "patching_rect": [
      2300,
      850,
      157,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-985",
     "patching_rect": [
      2400,
      1060,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-987",
     "patching_rect": [
      2520,
      1060,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.12-$f1-0.3",
     "outlettype": [
      ""
     ],
     "id": "obj-989",
     "patching_rect": [
      2640,
      1060,
      129,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak scale 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-990",
     "patching_rect": [
      2300,
      850,
      136,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "4.0",
     "outlettype": [
      ""
     ],
     "id": "obj-991",
     "patching_rect": [
      2400,
      1060,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "4.0",
     "outlettype": [
      ""
     ],
     "id": "obj-993",
     "patching_rect": [
      2520,
      1060,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-995",
     "patching_rect": [
      2640,
      1060,
      40,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-997",
     "patching_rect": [
      2300,
      800,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-998",
     "patching_rect": [
      2300,
      800,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-999",
     "patching_rect": [
      2300,
      800,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-1000",
     "patching_rect": [
      2300,
      800,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-1001",
     "patching_rect": [
      2300,
      800,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-1002",
     "patching_rect": [
      2300,
      800,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-1003",
     "patching_rect": [
      2300,
      800,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "outlettype": [
      ""
     ],
     "id": "obj-1004",
     "patching_rect": [
      2200,
      800,
      66,
      22
     ],
     "numinlets": 0,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.gridshape cauldron @shape sphere @dim 24 24 @color 0.78 0.79 0.84 1 @lighting_enable 1 @smooth_shading 1 @enable 0",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-1005",
     "patching_rect": [
      2300,
      1200,
      857,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "jit.gl.gridshape cauldron @shape cylinder @dim 16 4 @color 0.55 0.38 0.2 1 @lighting_enable 1 @smooth_shading 1 @enable 0",
     "outlettype": [
      "jit_matrix",
      ""
     ],
     "id": "obj-1006",
     "patching_rect": [
      2300,
      1230,
      857,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-1007",
     "patching_rect": [
      2300,
      1260,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend enable",
     "outlettype": [
      ""
     ],
     "id": "obj-1008",
     "patching_rect": [
      2300,
      1260,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 2*$f1-1",
     "outlettype": [
      ""
     ],
     "id": "obj-1009",
     "patching_rect": [
      2300,
      1300,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr (2*($f1+$f2*(1-2*$f1))-1)",
     "outlettype": [
      ""
     ],
     "id": "obj-1010",
     "patching_rect": [
      2400,
      1300,
      220,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.07+(1-$f1)*0.6",
     "outlettype": [
      ""
     ],
     "id": "obj-1011",
     "patching_rect": [
      2500,
      1300,
      157,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak position 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-1012",
     "patching_rect": [
      2400,
      1340,
      157,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 2*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-1013",
     "patching_rect": [
      2300,
      1380,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 2*$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-1014",
     "patching_rect": [
      2400,
      1380,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak scale 0. 0. 0.04",
     "outlettype": [
      ""
     ],
     "id": "obj-1015",
     "patching_rect": [
      2400,
      1420,
      150,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr ($f1*(1-2*$f2))",
     "outlettype": [
      ""
     ],
     "id": "obj-1016",
     "patching_rect": [
      2600,
      1380,
      150,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak rotatexyz 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-1017",
     "patching_rect": [
      2600,
      1420,
      164,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1>=5.",
     "outlettype": [
      ""
     ],
     "id": "obj-1018",
     "patching_rect": [
      2700,
      1380,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0 1",
     "outlettype": [
      "",
      "",
      ""
     ],
     "id": "obj-1019",
     "patching_rect": [
      2700,
      1410,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "shape sphere",
     "outlettype": [
      ""
     ],
     "id": "obj-1020",
     "patching_rect": [
      2700,
      1440,
      94,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "shape cube",
     "outlettype": [
      ""
     ],
     "id": "obj-1021",
     "patching_rect": [
      2800,
      1440,
      80,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr (2*$f1-1)-cos(($f2*(1-2*$f6))*0.0174533)*(1.4*$f3+cos($f5*0.0174533)*$f4*0.5)",
     "outlettype": [
      ""
     ],
     "id": "obj-1022",
     "patching_rect": [
      2300,
      1480,
      584,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr (2*($f1+$f6*(1-2*$f1))-1)-sin(($f2*(1-2*$f6))*0.0174533)*(1.4*$f3+cos($f5*0.0174533)*$f4*0.5)",
     "outlettype": [
      ""
     ],
     "id": "obj-1023",
     "patching_rect": [
      2500,
      1480,
      696,
      22
     ],
     "numinlets": 6,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0.07+(1-$f1)*0.6+sin($f3*0.0174533)*$f2*0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-1024",
     "patching_rect": [
      2700,
      1480,
      346,
      22
     ],
     "numinlets": 3,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak position 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-1025",
     "patching_rect": [
      2500,
      1520,
      157,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr $f1*0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-1026",
     "patching_rect": [
      2300,
      1560,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak scale 0.03 0.03 0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-1027",
     "patching_rect": [
      2400,
      1600,
      171,
      22
     ],
     "numinlets": 4,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 90-$f1",
     "outlettype": [
      ""
     ],
     "id": "obj-1028",
     "patching_rect": [
      2300,
      1640,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr sin(($f1*(1-2*$f2))*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-1029",
     "patching_rect": [
      2500,
      1640,
      255,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "expr 0-cos(($f1*(1-2*$f2))*0.0174533)",
     "outlettype": [
      ""
     ],
     "id": "obj-1030",
     "patching_rect": [
      2700,
      1640,
      269,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak rotate 0. 0. 0. 0.",
     "outlettype": [
      ""
     ],
     "id": "obj-1031",
     "patching_rect": [
      2500,
      1680,
      164,
      22
     ],
     "numinlets": 5,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "mode": 0,
     "border": 1,
     "bordercolor": [
      0.55,
      0.56,
      0.6,
      1.0
     ],
     "bgcolor": [
      0.9,
      0.88,
      0.84,
      1.0
     ],
     "rounded": 6,
     "background": 1,
     "presentation": 1,
     "presentation_rect": [
      10,
      684,
      1230,
      172
     ],
     "id": "obj-1032",
     "patching_rect": [
      4010,
      684,
      1230,
      172
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "HERB RACK",
     "id": "obj-1033",
     "patching_rect": [
      400,
      3000,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      686,
      80,
      14
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1034",
     "patching_rect": [
      400,
      3020,
      400,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      100,
      686,
      420,
      14
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1035",
     "patching_rect": [
      400,
      3040,
      400,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      520,
      686,
      470,
      14
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0,
     "varname": "herb_sel"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1036",
     "patching_rect": [
      400,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_0",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      18,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1037",
     "patching_rect": [
      400,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      47,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 0",
     "outlettype": [
      ""
     ],
     "id": "obj-1038",
     "patching_rect": [
      400,
      3160,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1039",
     "patching_rect": [
      490,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_1",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      100,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1040",
     "patching_rect": [
      490,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      129,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 1",
     "outlettype": [
      ""
     ],
     "id": "obj-1041",
     "patching_rect": [
      490,
      3160,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1042",
     "patching_rect": [
      580,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_2",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      182,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1043",
     "patching_rect": [
      580,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      211,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 2",
     "outlettype": [
      ""
     ],
     "id": "obj-1044",
     "patching_rect": [
      580,
      3160,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1045",
     "patching_rect": [
      670,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_3",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      264,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1046",
     "patching_rect": [
      670,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      293,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 3",
     "outlettype": [
      ""
     ],
     "id": "obj-1047",
     "patching_rect": [
      670,
      3160,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1048",
     "patching_rect": [
      760,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_4",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      346,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1049",
     "patching_rect": [
      760,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      375,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 4",
     "outlettype": [
      ""
     ],
     "id": "obj-1050",
     "patching_rect": [
      760,
      3160,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1051",
     "patching_rect": [
      850,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_5",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      428,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1052",
     "patching_rect": [
      850,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      457,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 5",
     "outlettype": [
      ""
     ],
     "id": "obj-1053",
     "patching_rect": [
      850,
      3160,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1054",
     "patching_rect": [
      940,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_6",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      510,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1055",
     "patching_rect": [
      940,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      539,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 6",
     "outlettype": [
      ""
     ],
     "id": "obj-1056",
     "patching_rect": [
      940,
      3160,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1057",
     "patching_rect": [
      1030,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_7",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      592,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1058",
     "patching_rect": [
      1030,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      621,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 7",
     "outlettype": [
      ""
     ],
     "id": "obj-1059",
     "patching_rect": [
      1030,
      3160,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1060",
     "patching_rect": [
      1120,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_8",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      674,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1061",
     "patching_rect": [
      1120,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      703,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 8",
     "outlettype": [
      ""
     ],
     "id": "obj-1062",
     "patching_rect": [
      1120,
      3160,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1063",
     "patching_rect": [
      1210,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_9",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      756,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1064",
     "patching_rect": [
      1210,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      785,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 9",
     "outlettype": [
      ""
     ],
     "id": "obj-1065",
     "patching_rect": [
      1210,
      3160,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1066",
     "patching_rect": [
      1300,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_10",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      838,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1067",
     "patching_rect": [
      1300,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      867,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 10",
     "outlettype": [
      ""
     ],
     "id": "obj-1068",
     "patching_rect": [
      1300,
      3160,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1069",
     "patching_rect": [
      1390,
      3100,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "varname": "herb_lbl_11",
     "bgcolor": [
      0.82,
      0.83,
      0.86,
      1.0
     ],
     "fontsize": 11.0,
     "textjustification": 1,
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      920,
      704,
      79,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1070",
     "patching_rect": [
      1390,
      3130,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      949,
      726,
      20,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "select 11",
     "outlettype": [
      ""
     ],
     "id": "obj-1071",
     "patching_rect": [
      1390,
      3160,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1072",
     "patching_rect": [
      700,
      3200,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      1012,
      704,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pinch",
     "id": "obj-1073",
     "patching_rect": [
      730,
      3200,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1040,
      708,
      56,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "add pinch",
     "outlettype": [
      ""
     ],
     "id": "obj-1074",
     "patching_rect": [
      700,
      3240,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1075",
     "patching_rect": [
      800,
      3200,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      1104,
      704,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "shake",
     "id": "obj-1076",
     "patching_rect": [
      830,
      3200,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1132,
      708,
      56,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "add shake",
     "outlettype": [
      ""
     ],
     "id": "obj-1077",
     "patching_rect": [
      800,
      3240,
      73,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-1078",
     "patching_rect": [
      700,
      3260,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      1012,
      732,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "pour",
     "id": "obj-1079",
     "patching_rect": [
      730,
      3260,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1040,
      736,
      56,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "pour $1",
     "outlettype": [
      ""
     ],
     "id": "obj-1080",
     "patching_rect": [
      700,
      3290,
      59,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1081",
     "patching_rect": [
      800,
      3260,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      1104,
      732,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "clear",
     "id": "obj-1082",
     "patching_rect": [
      830,
      3260,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1132,
      736,
      56,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "clear",
     "outlettype": [
      ""
     ],
     "id": "obj-1083",
     "patching_rect": [
      800,
      3300,
      45,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1084",
     "patching_rect": [
      700,
      3330,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      1012,
      760,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "reload",
     "id": "obj-1085",
     "patching_rect": [
      730,
      3330,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1040,
      764,
      56,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "reload",
     "outlettype": [
      ""
     ],
     "id": "obj-1086",
     "patching_rect": [
      700,
      3370,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "outlettype": [
      "int"
     ],
     "parameter_enable": 0,
     "id": "obj-1087",
     "patching_rect": [
      800,
      3330,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      1104,
      760,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "shelf",
     "id": "obj-1088",
     "patching_rect": [
      830,
      3330,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1132,
      764,
      56,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "shelf $1",
     "outlettype": [
      ""
     ],
     "id": "obj-1089",
     "patching_rect": [
      800,
      3360,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1",
     "outlettype": [
      ""
     ],
     "id": "obj-1090",
     "patching_rect": [
      860,
      3330,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "amount",
     "id": "obj-1091",
     "patching_rect": [
      400,
      3400,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1092",
     "patching_rect": [
      400,
      3420,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.1,
     "maximum": 6.0,
     "id": "obj-1093",
     "patching_rect": [
      400,
      3444,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      18,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param amount",
     "outlettype": [
      ""
     ],
     "id": "obj-1094",
     "patching_rect": [
      400,
      3470,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1095",
     "patching_rect": [
      400,
      3496,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "spread",
     "id": "obj-1096",
     "patching_rect": [
      500,
      3400,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      98,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.05",
     "outlettype": [
      ""
     ],
     "id": "obj-1097",
     "patching_rect": [
      500,
      3420,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 0.3,
     "id": "obj-1098",
     "patching_rect": [
      500,
      3444,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      98,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param spread",
     "outlettype": [
      ""
     ],
     "id": "obj-1099",
     "patching_rect": [
      500,
      3470,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1100",
     "patching_rect": [
      500,
      3496,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "drop x",
     "id": "obj-1101",
     "patching_rect": [
      600,
      3400,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      178,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-1102",
     "patching_rect": [
      600,
      3420,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.1,
     "maximum": 0.9,
     "id": "obj-1103",
     "patching_rect": [
      600,
      3444,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      178,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param dropx",
     "outlettype": [
      ""
     ],
     "id": "obj-1104",
     "patching_rect": [
      600,
      3470,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1105",
     "patching_rect": [
      600,
      3496,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "drop y",
     "id": "obj-1106",
     "patching_rect": [
      700,
      3400,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      258,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.5",
     "outlettype": [
      ""
     ],
     "id": "obj-1107",
     "patching_rect": [
      700,
      3420,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.1,
     "maximum": 0.9,
     "id": "obj-1108",
     "patching_rect": [
      700,
      3444,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      258,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param dropy",
     "outlettype": [
      ""
     ],
     "id": "obj-1109",
     "patching_rect": [
      700,
      3470,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1110",
     "patching_rect": [
      700,
      3496,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "drop h",
     "id": "obj-1111",
     "patching_rect": [
      800,
      3400,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      338,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.55",
     "outlettype": [
      ""
     ],
     "id": "obj-1112",
     "patching_rect": [
      800,
      3420,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.1,
     "maximum": 1.5,
     "id": "obj-1113",
     "patching_rect": [
      800,
      3444,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      338,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param droph",
     "outlettype": [
      ""
     ],
     "id": "obj-1114",
     "patching_rect": [
      800,
      3470,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1115",
     "patching_rect": [
      800,
      3496,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "herb size",
     "id": "obj-1116",
     "patching_rect": [
      900,
      3400,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      418,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1117",
     "patching_rect": [
      900,
      3420,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.3,
     "maximum": 3.0,
     "id": "obj-1118",
     "patching_rect": [
      900,
      3444,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      418,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param sizex",
     "outlettype": [
      ""
     ],
     "id": "obj-1119",
     "patching_rect": [
      900,
      3470,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1120",
     "patching_rect": [
      900,
      3496,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "gravity",
     "id": "obj-1121",
     "patching_rect": [
      1000,
      3400,
      52,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      498,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1122",
     "patching_rect": [
      1000,
      3420,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3.0,
     "id": "obj-1123",
     "patching_rect": [
      1000,
      3444,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      498,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param grav",
     "outlettype": [
      ""
     ],
     "id": "obj-1124",
     "patching_rect": [
      1000,
      3470,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1125",
     "patching_rect": [
      1000,
      3496,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "carry",
     "id": "obj-1126",
     "patching_rect": [
      1100,
      3400,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      578,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1127",
     "patching_rect": [
      1100,
      3420,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3.0,
     "id": "obj-1128",
     "patching_rect": [
      1100,
      3444,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      578,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param carry",
     "outlettype": [
      ""
     ],
     "id": "obj-1129",
     "patching_rect": [
      1100,
      3470,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1130",
     "patching_rect": [
      1100,
      3496,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "bump",
     "id": "obj-1131",
     "patching_rect": [
      400,
      3535,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      658,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1132",
     "patching_rect": [
      400,
      3555,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 3.0,
     "id": "obj-1133",
     "patching_rect": [
      400,
      3579,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      658,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param hbump",
     "outlettype": [
      ""
     ],
     "id": "obj-1134",
     "patching_rect": [
      400,
      3605,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-1135",
     "patching_rect": [
      400,
      3631,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1136",
     "patching_rect": [
      470,
      3631,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "occlude",
     "id": "obj-1137",
     "patching_rect": [
      500,
      3535,
      52,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      738,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.8",
     "outlettype": [
      ""
     ],
     "id": "obj-1138",
     "patching_rect": [
      500,
      3555,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.5,
     "id": "obj-1139",
     "patching_rect": [
      500,
      3579,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      738,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param hocc",
     "outlettype": [
      ""
     ],
     "id": "obj-1140",
     "patching_rect": [
      500,
      3605,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_view",
     "outlettype": [],
     "id": "obj-1141",
     "patching_rect": [
      500,
      3631,
      73,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "stain",
     "id": "obj-1142",
     "patching_rect": [
      600,
      3535,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      818,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.25",
     "outlettype": [
      ""
     ],
     "id": "obj-1143",
     "patching_rect": [
      600,
      3555,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-1144",
     "patching_rect": [
      600,
      3579,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      818,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param hstain",
     "outlettype": [
      ""
     ],
     "id": "obj-1145",
     "patching_rect": [
      600,
      3605,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_hs2",
     "outlettype": [],
     "id": "obj-1146",
     "patching_rect": [
      600,
      3631,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "herb push",
     "id": "obj-1147",
     "patching_rect": [
      700,
      3535,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      898,
      754,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1148",
     "patching_rect": [
      700,
      3555,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 2.0,
     "id": "obj-1149",
     "patching_rect": [
      700,
      3579,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      898,
      769,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param hs",
     "outlettype": [
      ""
     ],
     "id": "obj-1150",
     "patching_rect": [
      700,
      3605,
      122,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_hsolid",
     "outlettype": [],
     "id": "obj-1151",
     "patching_rect": [
      700,
      3631,
      87,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "KEYED MIXING EFFECTS  (each herb gets a random mix / blend / viscosity / swirl / tensor profile; view menu > herb fx shows the field)",
     "id": "obj-1152",
     "patching_rect": [
      400,
      3790,
      808,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      796,
      760,
      14
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "fx amount",
     "id": "obj-1153",
     "patching_rect": [
      400,
      3900,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      18,
      812,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1154",
     "patching_rect": [
      400,
      3920,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 2.0,
     "id": "obj-1155",
     "patching_rect": [
      400,
      3944,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      18,
      827,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param fxamt",
     "outlettype": [
      ""
     ],
     "id": "obj-1156",
     "patching_rect": [
      400,
      3970,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_es",
     "outlettype": [],
     "id": "obj-1157",
     "patching_rect": [
      400,
      3996,
      59,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "fx seed",
     "id": "obj-1158",
     "patching_rect": [
      500,
      3900,
      52,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      98,
      812,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1159",
     "patching_rect": [
      500,
      3920,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 9999.0,
     "id": "obj-1160",
     "patching_rect": [
      500,
      3944,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      98,
      827,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param fxseed",
     "outlettype": [
      ""
     ],
     "id": "obj-1161",
     "patching_rect": [
      500,
      3970,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1162",
     "patching_rect": [
      500,
      3996,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "melt 0/1",
     "id": "obj-1163",
     "patching_rect": [
      600,
      3960,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      790,
      812,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 0.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1164",
     "patching_rect": [
      600,
      3980,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-1165",
     "patching_rect": [
      600,
      4004,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      790,
      827,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param melt",
     "outlettype": [
      ""
     ],
     "id": "obj-1166",
     "patching_rect": [
      600,
      4030,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1167",
     "patching_rect": [
      600,
      4056,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "melt sec",
     "id": "obj-1168",
     "patching_rect": [
      700,
      3960,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      856,
      812,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 12.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1169",
     "patching_rect": [
      700,
      3980,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.5,
     "maximum": 120.0,
     "id": "obj-1170",
     "patching_rect": [
      700,
      4004,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      856,
      827,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param meltsec",
     "outlettype": [
      ""
     ],
     "id": "obj-1171",
     "patching_rect": [
      700,
      4030,
      157,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1172",
     "patching_rect": [
      700,
      4056,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "melt amt",
     "id": "obj-1173",
     "patching_rect": [
      800,
      3960,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      922,
      812,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1174",
     "patching_rect": [
      800,
      3980,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 4.0,
     "id": "obj-1175",
     "patching_rect": [
      800,
      4004,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      922,
      827,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param meltamt",
     "outlettype": [
      ""
     ],
     "id": "obj-1176",
     "patching_rect": [
      800,
      4030,
      157,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1177",
     "patching_rect": [
      800,
      4056,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "melt into",
     "id": "obj-1178",
     "patching_rect": [
      900,
      3960,
      64,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      988,
      812,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess -1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1179",
     "patching_rect": [
      900,
      3980,
      101,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": -1.0,
     "maximum": 3.0,
     "id": "obj-1180",
     "patching_rect": [
      900,
      4004,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      988,
      827,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param meltinto",
     "outlettype": [
      ""
     ],
     "id": "obj-1181",
     "patching_rect": [
      900,
      4030,
      164,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1182",
     "patching_rect": [
      900,
      4056,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "rack arc",
     "id": "obj-1183",
     "patching_rect": [
      1000,
      3960,
      58,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1054,
      812,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 220.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1184",
     "patching_rect": [
      1000,
      3980,
      108,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 60.0,
     "maximum": 330.0,
     "id": "obj-1185",
     "patching_rect": [
      1000,
      4004,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      1054,
      827,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param shelfspan",
     "outlettype": [
      ""
     ],
     "id": "obj-1186",
     "patching_rect": [
      1000,
      4030,
      171,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1187",
     "patching_rect": [
      1000,
      4056,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "follow cam",
     "id": "obj-1188",
     "patching_rect": [
      1100,
      3960,
      70,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1120,
      812,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.0",
     "outlettype": [
      ""
     ],
     "id": "obj-1189",
     "patching_rect": [
      1100,
      3980,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 1.0,
     "id": "obj-1190",
     "patching_rect": [
      1100,
      4004,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      1120,
      827,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param shelffollow",
     "outlettype": [
      ""
     ],
     "id": "obj-1191",
     "patching_rect": [
      1100,
      4030,
      185,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1192",
     "patching_rect": [
      1100,
      4056,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "dent",
     "id": "obj-1193",
     "patching_rect": [
      1200,
      3960,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      1184,
      812,
      62,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 1.5",
     "outlettype": [
      ""
     ],
     "id": "obj-1194",
     "patching_rect": [
      1200,
      3980,
      94,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "outlettype": [
      "",
      "bang"
     ],
     "parameter_enable": 0,
     "minimum": 0.0,
     "maximum": 5.0,
     "id": "obj-1195",
     "patching_rect": [
      1200,
      4004,
      60,
      22
     ],
     "numinlets": 1,
     "numoutlets": 2,
     "presentation": 1,
     "presentation_rect": [
      1184,
      827,
      58,
      20
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param dent",
     "outlettype": [
      ""
     ],
     "id": "obj-1196",
     "patching_rect": [
      1200,
      4030,
      136,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1197",
     "patching_rect": [
      1200,
      4056,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1198",
     "patching_rect": [
      600,
      3900,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      188,
      824,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "reroll",
     "id": "obj-1199",
     "patching_rect": [
      630,
      3900,
      46,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      216,
      828,
      50,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "reroll",
     "outlettype": [
      ""
     ],
     "id": "obj-1200",
     "patching_rect": [
      600,
      3930,
      52,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1201",
     "patching_rect": [
      760,
      3900,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      330,
      824,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "prev",
     "id": "obj-1202",
     "patching_rect": [
      790,
      3900,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      358,
      828,
      36,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "prevpage",
     "outlettype": [
      ""
     ],
     "id": "obj-1203",
     "patching_rect": [
      760,
      3930,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "button",
     "outlettype": [
      "bang"
     ],
     "parameter_enable": 0,
     "id": "obj-1204",
     "patching_rect": [
      860,
      3900,
      24,
      24
     ],
     "numinlets": 1,
     "numoutlets": 1,
     "presentation": 1,
     "presentation_rect": [
      400,
      824,
      24,
      24
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "next",
     "id": "obj-1205",
     "patching_rect": [
      890,
      3900,
      40,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      428,
      828,
      36,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "nextpage",
     "outlettype": [
      ""
     ],
     "id": "obj-1206",
     "patching_rect": [
      860,
      3930,
      66,
      22
     ],
     "numinlets": 2,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "",
     "id": "obj-1207",
     "patching_rect": [
      960,
      3900,
      400,
      20
     ],
     "numinlets": 1,
     "numoutlets": 0,
     "presentation": 1,
     "presentation_rect": [
      480,
      828,
      300,
      15
     ],
     "textcolor": [
      0.1,
      0.1,
      0.15,
      1.0
     ],
     "fontsize": 11.0,
     "varname": "herb_page"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param yflip",
     "outlettype": [
      ""
     ],
     "id": "obj-1208",
     "patching_rect": [
      400,
      3800,
      143,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_herbs",
     "outlettype": [],
     "id": "obj-1209",
     "patching_rect": [
      400,
      3830,
      80,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend param hdecal",
     "outlettype": [
      ""
     ],
     "id": "obj-1210",
     "patching_rect": [
      560,
      3800,
      150,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cd_hs2",
     "outlettype": [],
     "id": "obj-1211",
     "patching_rect": [
      560,
      3830,
      66,
      22
     ],
     "numinlets": 1,
     "numoutlets": 0
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "id": "obj-1212",
     "patching_rect": [
      700,
      3800,
      140,
      22
     ],
     "numinlets": 1,
     "numoutlets": 3,
     "varname": "herb_menu"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend selectg",
     "outlettype": [
      ""
     ],
     "id": "obj-1213",
     "patching_rect": [
      700,
      3830,
      115,
      22
     ],
     "numinlets": 1,
     "numoutlets": 1
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "destination": [
      "obj-6",
      0
     ],
     "source": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-7",
      0
     ],
     "source": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-8",
      0
     ],
     "source": [
      "obj-11",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-9",
      0
     ],
     "source": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-10",
      0
     ],
     "source": [
      "obj-13",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-11",
      0
     ],
     "source": [
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-17",
      0
     ],
     "source": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-18",
      0
     ],
     "source": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-17",
      1
     ],
     "source": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-18",
      1
     ],
     "source": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-19",
      0
     ],
     "source": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-20",
      0
     ],
     "source": [
      "obj-18",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-21",
      0
     ],
     "source": [
      "obj-19",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-22",
      0
     ],
     "source": [
      "obj-20",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-25",
      0
     ],
     "source": [
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-26",
      0
     ],
     "source": [
      "obj-25",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-9",
      0
     ],
     "source": [
      "obj-26",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-10",
      0
     ],
     "source": [
      "obj-26",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-11",
      0
     ],
     "source": [
      "obj-26",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-46",
      0
     ],
     "source": [
      "obj-26",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-47",
      0
     ],
     "source": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-48",
      0
     ],
     "source": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-49",
      0
     ],
     "source": [
      "obj-48",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-27",
      0
     ],
     "source": [
      "obj-49",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-28",
      0
     ],
     "source": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-29",
      0
     ],
     "source": [
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-31",
      1
     ],
     "source": [
      "obj-29",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-30",
      0
     ],
     "source": [
      "obj-29",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-31",
      0
     ],
     "source": [
      "obj-29",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-31",
      2
     ],
     "source": [
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-36",
      1
     ],
     "source": [
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      2
     ],
     "source": [
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-32",
      0
     ],
     "source": [
      "obj-31",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-33",
      0
     ],
     "source": [
      "obj-32",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-34",
      0
     ],
     "source": [
      "obj-32",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-34",
      1
     ],
     "source": [
      "obj-33",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-35",
      0
     ],
     "source": [
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-36",
      0
     ],
     "source": [
      "obj-35",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-37",
      0
     ],
     "source": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-3",
      0
     ],
     "source": [
      "obj-37",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-38",
      0
     ],
     "source": [
      "obj-37",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-39",
      0
     ],
     "source": [
      "obj-38",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-40",
      0
     ],
     "source": [
      "obj-39",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-4",
      0
     ],
     "source": [
      "obj-40",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-41",
      0
     ],
     "source": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "source": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-43",
      0
     ],
     "source": [
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-5",
      0
     ],
     "source": [
      "obj-43",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-44",
      0
     ],
     "source": [
      "obj-43",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      0
     ],
     "source": [
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-2",
      0
     ],
     "source": [
      "obj-45",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-30",
      3
     ],
     "source": [
      "obj-48",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-31",
      3
     ],
     "source": [
      "obj-48",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-34",
      2
     ],
     "source": [
      "obj-48",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-35",
      1
     ],
     "source": [
      "obj-48",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      4
     ],
     "source": [
      "obj-48",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      6
     ],
     "source": [
      "obj-48",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-39",
      1
     ],
     "source": [
      "obj-50",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      1
     ],
     "source": [
      "obj-50",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      1
     ],
     "source": [
      "obj-55",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-30",
      1
     ],
     "source": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      3
     ],
     "source": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-30",
      2
     ],
     "source": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      2
     ],
     "source": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      4
     ],
     "source": [
      "obj-52",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-27",
      1
     ],
     "source": [
      "obj-53",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      3
     ],
     "source": [
      "obj-53",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      5
     ],
     "source": [
      "obj-53",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-47",
      1
     ],
     "source": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-57",
      0
     ],
     "source": [
      "obj-56",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-50",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-50",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-51",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-51",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-52",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-52",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-53",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-53",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-54",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-54",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-55",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-55",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-35",
      0
     ],
     "source": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-27",
      0
     ],
     "source": [
      "obj-61",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-27",
      0
     ],
     "source": [
      "obj-62",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-27",
      0
     ],
     "source": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-28",
      0
     ],
     "source": [
      "obj-64",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-36",
      0
     ],
     "source": [
      "obj-65",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-39",
      0
     ],
     "source": [
      "obj-66",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-39",
      0
     ],
     "source": [
      "obj-67",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "source": [
      "obj-68",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "source": [
      "obj-69",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      0
     ],
     "source": [
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      0
     ],
     "source": [
      "obj-71",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-30",
      0
     ],
     "source": [
      "obj-72",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      0
     ],
     "source": [
      "obj-73",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-47",
      0
     ],
     "source": [
      "obj-74",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-75",
      0
     ],
     "source": [
      "obj-79",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-84",
      0
     ],
     "source": [
      "obj-83",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-77",
      0
     ],
     "source": [
      "obj-84",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-85",
      0
     ],
     "source": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-76",
      0
     ],
     "source": [
      "obj-85",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-86",
      0
     ],
     "source": [
      "obj-81",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-78",
      0
     ],
     "source": [
      "obj-86",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-80",
      0
     ],
     "source": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-81",
      0
     ],
     "source": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-47",
      2
     ],
     "source": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      7
     ],
     "source": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-83",
      1
     ],
     "source": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      7
     ],
     "source": [
      "obj-88",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      8
     ],
     "source": [
      "obj-89",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-87",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-87",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-88",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-88",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-89",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-89",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-91",
      0
     ],
     "source": [
      "obj-26",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-92",
      0
     ],
     "source": [
      "obj-91",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-82",
      0
     ],
     "source": [
      "obj-92",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-91",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-82",
      1
     ],
     "source": [
      "obj-51",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-82",
      2
     ],
     "source": [
      "obj-48",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-93",
      0
     ],
     "source": [
      "obj-94",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-95",
      0
     ],
     "source": [
      "obj-90",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-94",
      0
     ],
     "source": [
      "obj-95",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-79",
      0
     ],
     "source": [
      "obj-95",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-87",
      0
     ],
     "source": [
      "obj-95",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-96",
      0
     ],
     "source": [
      "obj-95",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-83",
      0
     ],
     "source": [
      "obj-96",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-97",
      0
     ],
     "source": [
      "obj-82",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-97",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-104",
      0
     ],
     "source": [
      "obj-101",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-98",
      0
     ],
     "source": [
      "obj-104",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-101",
      0
     ],
     "source": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-101",
      0
     ],
     "source": [
      "obj-105",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-106",
      0
     ],
     "source": [
      "obj-102",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-99",
      0
     ],
     "source": [
      "obj-106",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-102",
      0
     ],
     "source": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-102",
      0
     ],
     "source": [
      "obj-107",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-108",
      0
     ],
     "source": [
      "obj-103",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-100",
      0
     ],
     "source": [
      "obj-108",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-103",
      0
     ],
     "source": [
      "obj-87",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-103",
      0
     ],
     "source": [
      "obj-109",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-101",
      1
     ],
     "source": [
      "obj-110",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-102",
      1
     ],
     "source": [
      "obj-110",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-103",
      1
     ],
     "source": [
      "obj-110",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-27",
      2
     ],
     "source": [
      "obj-112",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-30",
      5
     ],
     "source": [
      "obj-112",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-36",
      2
     ],
     "source": [
      "obj-112",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      10
     ],
     "source": [
      "obj-112",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-27",
      3
     ],
     "source": [
      "obj-113",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      6
     ],
     "source": [
      "obj-113",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      11
     ],
     "source": [
      "obj-113",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-30",
      4
     ],
     "source": [
      "obj-111",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-42",
      5
     ],
     "source": [
      "obj-111",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-45",
      9
     ],
     "source": [
      "obj-111",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-110",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-110",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-111",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-111",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-112",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-112",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-113",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-113",
      0
     ],
     "source": [
      "obj-58",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-114",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-82",
      0
     ],
     "source": [
      "obj-115",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-83",
      0
     ],
     "source": [
      "obj-116",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-81",
      0
     ],
     "source": [
      "obj-117",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-47",
      0
     ],
     "source": [
      "obj-118",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-120",
      0
     ],
     "source": [
      "obj-119",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-121",
      0
     ],
     "source": [
      "obj-119",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-120",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-121",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-26",
      0
     ],
     "source": [
      "obj-125",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-128",
      0
     ],
     "source": [
      "obj-127",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-129",
      0
     ],
     "source": [
      "obj-128",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-131",
      0
     ],
     "source": [
      "obj-128",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-130",
      0
     ],
     "source": [
      "obj-131",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-132",
      0
     ],
     "source": [
      "obj-129",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-132",
      0
     ],
     "source": [
      "obj-130",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-133",
      0
     ],
     "source": [
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-134",
      0
     ],
     "source": [
      "obj-133",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-128",
      0
     ],
     "source": [
      "obj-134",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-138",
      0
     ],
     "source": [
      "obj-139",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-140",
      0
     ],
     "source": [
      "obj-138",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-144",
      0
     ],
     "source": [
      "obj-57",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-145",
      0
     ],
     "source": [
      "obj-144",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-24",
      0
     ],
     "source": [
      "obj-145",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-148",
      0
     ],
     "source": [
      "obj-147",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-149",
      0
     ],
     "source": [
      "obj-148",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-150",
      0
     ],
     "source": [
      "obj-143",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-147",
      0
     ],
     "source": [
      "obj-150",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-151",
      0
     ],
     "source": [
      "obj-26",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-152",
      0
     ],
     "source": [
      "obj-151",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-155",
      0
     ],
     "source": [
      "obj-157",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-160",
      1
     ],
     "source": [
      "obj-161",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-162",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-163",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-158",
      0
     ],
     "source": [
      "obj-155",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-159",
      0
     ],
     "source": [
      "obj-155",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-162",
      5
     ],
     "source": [
      "obj-158",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-160",
      0
     ],
     "source": [
      "obj-159",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-163",
      5
     ],
     "source": [
      "obj-160",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-168",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-169",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-170",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-173",
      0
     ],
     "source": [
      "obj-172",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-170",
      5
     ],
     "source": [
      "obj-173",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-174",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-177",
      0
     ],
     "source": [
      "obj-176",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-174",
      5
     ],
     "source": [
      "obj-177",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-178",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-181",
      0
     ],
     "source": [
      "obj-180",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-178",
      5
     ],
     "source": [
      "obj-181",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-184",
      0
     ],
     "source": [
      "obj-183",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-164",
      0
     ],
     "source": [
      "obj-184",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-187",
      0
     ],
     "source": [
      "obj-186",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-164",
      1
     ],
     "source": [
      "obj-187",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-165",
      0
     ],
     "source": [
      "obj-164",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-166",
      0
     ],
     "source": [
      "obj-165",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-167",
      0
     ],
     "source": [
      "obj-165",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-166",
      1
     ],
     "source": [
      "obj-165",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-167",
      1
     ],
     "source": [
      "obj-165",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-168",
      5
     ],
     "source": [
      "obj-166",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-169",
      5
     ],
     "source": [
      "obj-167",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-188",
      0
     ],
     "source": [
      "obj-190",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-191",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-191",
      5
     ],
     "source": [
      "obj-188",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-194",
      0
     ],
     "source": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-196",
      0
     ],
     "source": [
      "obj-192",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-196",
      1
     ],
     "source": [
      "obj-194",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-162",
      5
     ],
     "source": [
      "obj-196",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-195",
      0
     ],
     "source": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-197",
      0
     ],
     "source": [
      "obj-192",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-197",
      1
     ],
     "source": [
      "obj-195",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-163",
      5
     ],
     "source": [
      "obj-197",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-200",
      0
     ],
     "source": [
      "obj-199",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-201",
      0
     ],
     "source": [
      "obj-200",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-202",
      0
     ],
     "source": [
      "obj-201",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-201",
      0
     ],
     "source": [
      "obj-142",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-203",
      0
     ],
     "source": [
      "obj-143",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-199",
      0
     ],
     "source": [
      "obj-203",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-204",
      5
     ],
     "source": [
      "obj-202",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-204",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-205",
      5
     ],
     "source": [
      "obj-202",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-205",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-206",
      5
     ],
     "source": [
      "obj-202",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-206",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-207",
      5
     ],
     "source": [
      "obj-202",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-207",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-208",
      5
     ],
     "source": [
      "obj-202",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-208",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-209",
      5
     ],
     "source": [
      "obj-202",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-209",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-210",
      5
     ],
     "source": [
      "obj-202",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-210",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-211",
      5
     ],
     "source": [
      "obj-202",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-211",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-212",
      5
     ],
     "source": [
      "obj-202",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-212",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-213",
      5
     ],
     "source": [
      "obj-202",
      9
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-213",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-214",
      5
     ],
     "source": [
      "obj-202",
      10
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-214",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-215",
      5
     ],
     "source": [
      "obj-202",
      11
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-215",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-216",
      5
     ],
     "source": [
      "obj-202",
      12
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-216",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-217",
      5
     ],
     "source": [
      "obj-202",
      13
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-217",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-218",
      5
     ],
     "source": [
      "obj-202",
      14
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-218",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-219",
      5
     ],
     "source": [
      "obj-202",
      15
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-219",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-220",
      5
     ],
     "source": [
      "obj-202",
      16
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-220",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-221",
      5
     ],
     "source": [
      "obj-202",
      17
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-221",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-222",
      5
     ],
     "source": [
      "obj-202",
      18
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-222",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-225",
      0
     ],
     "source": [
      "obj-227",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-230",
      1
     ],
     "source": [
      "obj-231",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-232",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-233",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-228",
      0
     ],
     "source": [
      "obj-225",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-229",
      0
     ],
     "source": [
      "obj-225",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-232",
      5
     ],
     "source": [
      "obj-228",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-230",
      0
     ],
     "source": [
      "obj-229",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-233",
      5
     ],
     "source": [
      "obj-230",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-238",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-239",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-240",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-243",
      0
     ],
     "source": [
      "obj-242",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-240",
      5
     ],
     "source": [
      "obj-243",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-244",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-247",
      0
     ],
     "source": [
      "obj-246",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-244",
      5
     ],
     "source": [
      "obj-247",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-248",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-251",
      0
     ],
     "source": [
      "obj-250",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-248",
      5
     ],
     "source": [
      "obj-251",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-254",
      0
     ],
     "source": [
      "obj-253",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-234",
      0
     ],
     "source": [
      "obj-254",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-257",
      0
     ],
     "source": [
      "obj-256",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-234",
      1
     ],
     "source": [
      "obj-257",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-235",
      0
     ],
     "source": [
      "obj-234",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-236",
      0
     ],
     "source": [
      "obj-235",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-237",
      0
     ],
     "source": [
      "obj-235",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-236",
      1
     ],
     "source": [
      "obj-235",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-237",
      1
     ],
     "source": [
      "obj-235",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-238",
      5
     ],
     "source": [
      "obj-236",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-239",
      5
     ],
     "source": [
      "obj-237",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-258",
      0
     ],
     "source": [
      "obj-260",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-261",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-261",
      5
     ],
     "source": [
      "obj-258",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-264",
      0
     ],
     "source": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-266",
      0
     ],
     "source": [
      "obj-262",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-266",
      1
     ],
     "source": [
      "obj-264",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-232",
      5
     ],
     "source": [
      "obj-266",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-265",
      0
     ],
     "source": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-267",
      0
     ],
     "source": [
      "obj-262",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-267",
      1
     ],
     "source": [
      "obj-265",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-233",
      5
     ],
     "source": [
      "obj-267",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-270",
      0
     ],
     "source": [
      "obj-269",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-271",
      0
     ],
     "source": [
      "obj-270",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-272",
      0
     ],
     "source": [
      "obj-271",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-273",
      0
     ],
     "source": [
      "obj-143",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-269",
      0
     ],
     "source": [
      "obj-273",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-274",
      5
     ],
     "source": [
      "obj-272",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-274",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-275",
      5
     ],
     "source": [
      "obj-272",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-275",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-276",
      5
     ],
     "source": [
      "obj-272",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-276",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-277",
      5
     ],
     "source": [
      "obj-272",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-277",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-278",
      5
     ],
     "source": [
      "obj-272",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-278",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-279",
      5
     ],
     "source": [
      "obj-272",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-279",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-280",
      5
     ],
     "source": [
      "obj-272",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-280",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-281",
      5
     ],
     "source": [
      "obj-272",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-281",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-282",
      5
     ],
     "source": [
      "obj-272",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-282",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-283",
      5
     ],
     "source": [
      "obj-272",
      9
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-283",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-284",
      5
     ],
     "source": [
      "obj-272",
      10
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-284",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-285",
      5
     ],
     "source": [
      "obj-272",
      11
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-285",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-286",
      5
     ],
     "source": [
      "obj-272",
      12
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-286",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-287",
      5
     ],
     "source": [
      "obj-272",
      13
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-287",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-288",
      5
     ],
     "source": [
      "obj-272",
      14
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-288",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-289",
      5
     ],
     "source": [
      "obj-272",
      15
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-289",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-290",
      5
     ],
     "source": [
      "obj-272",
      16
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-290",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-291",
      5
     ],
     "source": [
      "obj-272",
      17
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-291",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-292",
      5
     ],
     "source": [
      "obj-272",
      18
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-292",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-295",
      0
     ],
     "source": [
      "obj-297",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-300",
      1
     ],
     "source": [
      "obj-301",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-302",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-303",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-298",
      0
     ],
     "source": [
      "obj-295",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-299",
      0
     ],
     "source": [
      "obj-295",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-302",
      5
     ],
     "source": [
      "obj-298",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-300",
      0
     ],
     "source": [
      "obj-299",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-303",
      5
     ],
     "source": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-308",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-309",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-310",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-313",
      0
     ],
     "source": [
      "obj-312",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-310",
      5
     ],
     "source": [
      "obj-313",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-314",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-317",
      0
     ],
     "source": [
      "obj-316",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-314",
      5
     ],
     "source": [
      "obj-317",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-318",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-321",
      0
     ],
     "source": [
      "obj-320",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-318",
      5
     ],
     "source": [
      "obj-321",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-324",
      0
     ],
     "source": [
      "obj-323",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-304",
      0
     ],
     "source": [
      "obj-324",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-327",
      0
     ],
     "source": [
      "obj-326",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-304",
      1
     ],
     "source": [
      "obj-327",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-305",
      0
     ],
     "source": [
      "obj-304",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-306",
      0
     ],
     "source": [
      "obj-305",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-307",
      0
     ],
     "source": [
      "obj-305",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-306",
      1
     ],
     "source": [
      "obj-305",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-307",
      1
     ],
     "source": [
      "obj-305",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-308",
      5
     ],
     "source": [
      "obj-306",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-309",
      5
     ],
     "source": [
      "obj-307",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-328",
      0
     ],
     "source": [
      "obj-330",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-331",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-331",
      5
     ],
     "source": [
      "obj-328",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-334",
      0
     ],
     "source": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-336",
      0
     ],
     "source": [
      "obj-332",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-336",
      1
     ],
     "source": [
      "obj-334",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-302",
      5
     ],
     "source": [
      "obj-336",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-335",
      0
     ],
     "source": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-337",
      0
     ],
     "source": [
      "obj-332",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-337",
      1
     ],
     "source": [
      "obj-335",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-303",
      5
     ],
     "source": [
      "obj-337",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-340",
      0
     ],
     "source": [
      "obj-339",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-341",
      0
     ],
     "source": [
      "obj-340",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-342",
      0
     ],
     "source": [
      "obj-341",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-343",
      0
     ],
     "source": [
      "obj-143",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-339",
      0
     ],
     "source": [
      "obj-343",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-344",
      5
     ],
     "source": [
      "obj-342",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-344",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-345",
      5
     ],
     "source": [
      "obj-342",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-345",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-346",
      5
     ],
     "source": [
      "obj-342",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-346",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-347",
      5
     ],
     "source": [
      "obj-342",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-347",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-348",
      5
     ],
     "source": [
      "obj-342",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-348",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-349",
      5
     ],
     "source": [
      "obj-342",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-349",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-350",
      5
     ],
     "source": [
      "obj-342",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-350",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-351",
      5
     ],
     "source": [
      "obj-342",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-351",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-352",
      5
     ],
     "source": [
      "obj-342",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-352",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-353",
      5
     ],
     "source": [
      "obj-342",
      9
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-353",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-354",
      5
     ],
     "source": [
      "obj-342",
      10
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-354",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-355",
      5
     ],
     "source": [
      "obj-342",
      11
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-355",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-356",
      5
     ],
     "source": [
      "obj-342",
      12
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-356",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-357",
      5
     ],
     "source": [
      "obj-342",
      13
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-357",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-358",
      5
     ],
     "source": [
      "obj-342",
      14
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-358",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-359",
      5
     ],
     "source": [
      "obj-342",
      15
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-359",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-360",
      5
     ],
     "source": [
      "obj-342",
      16
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-360",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-361",
      5
     ],
     "source": [
      "obj-342",
      17
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-361",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-362",
      5
     ],
     "source": [
      "obj-342",
      18
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-362",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-365",
      0
     ],
     "source": [
      "obj-367",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-370",
      1
     ],
     "source": [
      "obj-371",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-372",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-373",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-368",
      0
     ],
     "source": [
      "obj-365",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-369",
      0
     ],
     "source": [
      "obj-365",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-372",
      5
     ],
     "source": [
      "obj-368",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-370",
      0
     ],
     "source": [
      "obj-369",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-373",
      5
     ],
     "source": [
      "obj-370",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-378",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-379",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-380",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-383",
      0
     ],
     "source": [
      "obj-382",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-380",
      5
     ],
     "source": [
      "obj-383",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-384",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-387",
      0
     ],
     "source": [
      "obj-386",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-384",
      5
     ],
     "source": [
      "obj-387",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-388",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-391",
      0
     ],
     "source": [
      "obj-390",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-388",
      5
     ],
     "source": [
      "obj-391",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-394",
      0
     ],
     "source": [
      "obj-393",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-374",
      0
     ],
     "source": [
      "obj-394",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-397",
      0
     ],
     "source": [
      "obj-396",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-374",
      1
     ],
     "source": [
      "obj-397",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-375",
      0
     ],
     "source": [
      "obj-374",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-376",
      0
     ],
     "source": [
      "obj-375",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-377",
      0
     ],
     "source": [
      "obj-375",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-376",
      1
     ],
     "source": [
      "obj-375",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-377",
      1
     ],
     "source": [
      "obj-375",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-378",
      5
     ],
     "source": [
      "obj-376",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-379",
      5
     ],
     "source": [
      "obj-377",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-398",
      0
     ],
     "source": [
      "obj-400",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-13",
      0
     ],
     "source": [
      "obj-401",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-401",
      5
     ],
     "source": [
      "obj-398",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-404",
      0
     ],
     "source": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-406",
      0
     ],
     "source": [
      "obj-402",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-406",
      1
     ],
     "source": [
      "obj-404",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-372",
      5
     ],
     "source": [
      "obj-406",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-405",
      0
     ],
     "source": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-407",
      0
     ],
     "source": [
      "obj-402",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-407",
      1
     ],
     "source": [
      "obj-405",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-373",
      5
     ],
     "source": [
      "obj-407",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-410",
      0
     ],
     "source": [
      "obj-409",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-411",
      0
     ],
     "source": [
      "obj-410",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-412",
      0
     ],
     "source": [
      "obj-411",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-413",
      0
     ],
     "source": [
      "obj-143",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-409",
      0
     ],
     "source": [
      "obj-413",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-414",
      5
     ],
     "source": [
      "obj-412",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-414",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-415",
      5
     ],
     "source": [
      "obj-412",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-415",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-416",
      5
     ],
     "source": [
      "obj-412",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-416",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-417",
      5
     ],
     "source": [
      "obj-412",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-417",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-418",
      5
     ],
     "source": [
      "obj-412",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-418",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-419",
      5
     ],
     "source": [
      "obj-412",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-419",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-420",
      5
     ],
     "source": [
      "obj-412",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-420",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-421",
      5
     ],
     "source": [
      "obj-412",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-421",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-422",
      5
     ],
     "source": [
      "obj-412",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-422",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-423",
      5
     ],
     "source": [
      "obj-412",
      9
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-423",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-424",
      5
     ],
     "source": [
      "obj-412",
      10
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-424",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-425",
      5
     ],
     "source": [
      "obj-412",
      11
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-425",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-426",
      5
     ],
     "source": [
      "obj-412",
      12
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-426",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-427",
      5
     ],
     "source": [
      "obj-412",
      13
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-427",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-428",
      5
     ],
     "source": [
      "obj-412",
      14
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-428",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-429",
      5
     ],
     "source": [
      "obj-412",
      15
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-429",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-430",
      5
     ],
     "source": [
      "obj-412",
      16
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-430",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-431",
      5
     ],
     "source": [
      "obj-412",
      17
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-431",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-432",
      5
     ],
     "source": [
      "obj-412",
      18
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-432",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-436",
      0
     ],
     "source": [
      "obj-435",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-439",
      0
     ],
     "source": [
      "obj-438",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-440",
      0
     ],
     "source": [
      "obj-439",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-441",
      0
     ],
     "source": [
      "obj-440",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-442",
      0
     ],
     "source": [
      "obj-440",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-443",
      0
     ],
     "source": [
      "obj-440",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-435",
      0
     ],
     "source": [
      "obj-439",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-446",
      0
     ],
     "source": [
      "obj-445",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-447",
      0
     ],
     "source": [
      "obj-446",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-448",
      0
     ],
     "source": [
      "obj-447",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-449",
      0
     ],
     "source": [
      "obj-447",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-450",
      0
     ],
     "source": [
      "obj-447",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-451",
      0
     ],
     "source": [
      "obj-447",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-454",
      0
     ],
     "source": [
      "obj-453",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-455",
      0
     ],
     "source": [
      "obj-454",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-456",
      0
     ],
     "source": [
      "obj-455",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-457",
      0
     ],
     "source": [
      "obj-455",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-458",
      0
     ],
     "source": [
      "obj-455",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-459",
      0
     ],
     "source": [
      "obj-455",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-460",
      0
     ],
     "source": [
      "obj-455",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-463",
      0
     ],
     "source": [
      "obj-462",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-464",
      0
     ],
     "source": [
      "obj-463",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-465",
      0
     ],
     "source": [
      "obj-464",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-435",
      1
     ],
     "source": [
      "obj-463",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-468",
      0
     ],
     "source": [
      "obj-467",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-469",
      0
     ],
     "source": [
      "obj-468",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-470",
      0
     ],
     "source": [
      "obj-469",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-473",
      0
     ],
     "source": [
      "obj-472",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-474",
      0
     ],
     "source": [
      "obj-473",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-475",
      0
     ],
     "source": [
      "obj-474",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-478",
      0
     ],
     "source": [
      "obj-477",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-479",
      0
     ],
     "source": [
      "obj-478",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-480",
      0
     ],
     "source": [
      "obj-479",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-483",
      0
     ],
     "source": [
      "obj-482",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-484",
      0
     ],
     "source": [
      "obj-483",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-485",
      0
     ],
     "source": [
      "obj-484",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-486",
      0
     ],
     "source": [
      "obj-143",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-482",
      0
     ],
     "source": [
      "obj-486",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-487",
      5
     ],
     "source": [
      "obj-485",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-487",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-488",
      5
     ],
     "source": [
      "obj-485",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-488",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-489",
      5
     ],
     "source": [
      "obj-485",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-489",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-490",
      5
     ],
     "source": [
      "obj-485",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-490",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-491",
      5
     ],
     "source": [
      "obj-485",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-491",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-492",
      5
     ],
     "source": [
      "obj-485",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-492",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-493",
      5
     ],
     "source": [
      "obj-485",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-493",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-494",
      5
     ],
     "source": [
      "obj-485",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-494",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-495",
      5
     ],
     "source": [
      "obj-485",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-495",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-496",
      5
     ],
     "source": [
      "obj-485",
      9
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-496",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-497",
      5
     ],
     "source": [
      "obj-485",
      10
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-497",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-498",
      5
     ],
     "source": [
      "obj-485",
      11
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-498",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-499",
      5
     ],
     "source": [
      "obj-485",
      12
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-499",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-500",
      5
     ],
     "source": [
      "obj-485",
      13
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-500",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-501",
      5
     ],
     "source": [
      "obj-485",
      14
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-501",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-502",
      5
     ],
     "source": [
      "obj-485",
      15
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-502",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-503",
      5
     ],
     "source": [
      "obj-485",
      16
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-503",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-504",
      5
     ],
     "source": [
      "obj-485",
      17
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-504",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-505",
      5
     ],
     "source": [
      "obj-485",
      18
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-12",
      0
     ],
     "source": [
      "obj-505",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-142",
      0
     ],
     "source": [
      "obj-136",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-507",
      0
     ],
     "source": [
      "obj-136",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-199",
      0
     ],
     "source": [
      "obj-507",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-269",
      0
     ],
     "source": [
      "obj-507",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-339",
      0
     ],
     "source": [
      "obj-507",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-409",
      0
     ],
     "source": [
      "obj-507",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-482",
      0
     ],
     "source": [
      "obj-507",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-510",
      0
     ],
     "source": [
      "obj-512",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-515",
      1
     ],
     "source": [
      "obj-516",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-513",
      0
     ],
     "source": [
      "obj-510",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-514",
      0
     ],
     "source": [
      "obj-510",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-515",
      0
     ],
     "source": [
      "obj-514",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-14",
      0
     ],
     "source": [
      "obj-517",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-14",
      0
     ],
     "source": [
      "obj-518",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-14",
      0
     ],
     "source": [
      "obj-519",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-14",
      0
     ],
     "source": [
      "obj-520",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-14",
      0
     ],
     "source": [
      "obj-521",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-14",
      0
     ],
     "source": [
      "obj-522",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-14",
      0
     ],
     "source": [
      "obj-523",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-14",
      0
     ],
     "source": [
      "obj-524",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-526",
      0
     ],
     "source": [
      "obj-525",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-529",
      0
     ],
     "source": [
      "obj-528",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-532",
      0
     ],
     "source": [
      "obj-531",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-535",
      0
     ],
     "source": [
      "obj-534",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-524",
      5
     ],
     "source": [
      "obj-535",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-538",
      0
     ],
     "source": [
      "obj-537",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-541",
      0
     ],
     "source": [
      "obj-540",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-544",
      0
     ],
     "source": [
      "obj-543",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-547",
      0
     ],
     "source": [
      "obj-546",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-550",
      0
     ],
     "source": [
      "obj-549",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-553",
      0
     ],
     "source": [
      "obj-552",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      6
     ],
     "source": [
      "obj-553",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-556",
      0
     ],
     "source": [
      "obj-555",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      7
     ],
     "source": [
      "obj-556",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-557",
      0
     ],
     "source": [
      "obj-529",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-557",
      1
     ],
     "source": [
      "obj-541",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-558",
      0
     ],
     "source": [
      "obj-532",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-558",
      1
     ],
     "source": [
      "obj-541",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-559",
      0
     ],
     "source": [
      "obj-557",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-560",
      0
     ],
     "source": [
      "obj-558",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-561",
      0
     ],
     "source": [
      "obj-559",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-561",
      1
     ],
     "source": [
      "obj-559",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-562",
      0
     ],
     "source": [
      "obj-560",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-562",
      1
     ],
     "source": [
      "obj-560",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-519",
      5
     ],
     "source": [
      "obj-561",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-520",
      5
     ],
     "source": [
      "obj-562",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      3
     ],
     "source": [
      "obj-529",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      4
     ],
     "source": [
      "obj-532",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      5
     ],
     "source": [
      "obj-541",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-563",
      0
     ],
     "source": [
      "obj-565",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-566",
      0
     ],
     "source": [
      "obj-568",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-572",
      0
     ],
     "source": [
      "obj-571",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-573",
      0
     ],
     "source": [
      "obj-572",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-529",
      0
     ],
     "source": [
      "obj-573",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-532",
      0
     ],
     "source": [
      "obj-573",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-535",
      0
     ],
     "source": [
      "obj-573",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-538",
      0
     ],
     "source": [
      "obj-573",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-574",
      0
     ],
     "source": [
      "obj-571",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-575",
      0
     ],
     "source": [
      "obj-574",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-529",
      0
     ],
     "source": [
      "obj-575",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-532",
      0
     ],
     "source": [
      "obj-575",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-535",
      0
     ],
     "source": [
      "obj-575",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-538",
      0
     ],
     "source": [
      "obj-575",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-576",
      0
     ],
     "source": [
      "obj-571",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-577",
      0
     ],
     "source": [
      "obj-576",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-529",
      0
     ],
     "source": [
      "obj-577",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-532",
      0
     ],
     "source": [
      "obj-577",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-535",
      0
     ],
     "source": [
      "obj-577",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-538",
      0
     ],
     "source": [
      "obj-577",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-578",
      0
     ],
     "source": [
      "obj-571",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-579",
      0
     ],
     "source": [
      "obj-578",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-529",
      0
     ],
     "source": [
      "obj-579",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-532",
      0
     ],
     "source": [
      "obj-579",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-535",
      0
     ],
     "source": [
      "obj-579",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-538",
      0
     ],
     "source": [
      "obj-579",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-580",
      0
     ],
     "source": [
      "obj-571",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-581",
      0
     ],
     "source": [
      "obj-580",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-529",
      0
     ],
     "source": [
      "obj-581",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-532",
      0
     ],
     "source": [
      "obj-581",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-535",
      0
     ],
     "source": [
      "obj-581",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-538",
      0
     ],
     "source": [
      "obj-581",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-571",
      0
     ],
     "source": [
      "obj-570",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-582",
      0
     ],
     "source": [
      "obj-26",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-583",
      0
     ],
     "source": [
      "obj-582",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-582",
      1
     ],
     "source": [
      "obj-583",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-583",
      1
     ],
     "source": [
      "obj-547",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-584",
      0
     ],
     "source": [
      "obj-583",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-584",
      1
     ],
     "source": [
      "obj-544",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-584",
      2
     ],
     "source": [
      "obj-550",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-585",
      0
     ],
     "source": [
      "obj-584",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-586",
      0
     ],
     "source": [
      "obj-585",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-587",
      0
     ],
     "source": [
      "obj-585",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-586",
      1
     ],
     "source": [
      "obj-585",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-587",
      1
     ],
     "source": [
      "obj-585",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-586",
      2
     ],
     "source": [
      "obj-585",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-587",
      2
     ],
     "source": [
      "obj-585",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-588",
      0
     ],
     "source": [
      "obj-538",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-588",
      1
     ],
     "source": [
      "obj-583",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-588",
      2
     ],
     "source": [
      "obj-547",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-588",
      3
     ],
     "source": [
      "obj-563",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-588",
      4
     ],
     "source": [
      "obj-566",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-589",
      0
     ],
     "source": [
      "obj-588",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-590",
      0
     ],
     "source": [
      "obj-589",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-590",
      1
     ],
     "source": [
      "obj-589",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-590",
      2
     ],
     "source": [
      "obj-589",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-590",
      3
     ],
     "source": [
      "obj-589",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-590",
      4
     ],
     "source": [
      "obj-589",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-591",
      0
     ],
     "source": [
      "obj-590",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-523",
      5
     ],
     "source": [
      "obj-591",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      2
     ],
     "source": [
      "obj-590",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-517",
      5
     ],
     "source": [
      "obj-513",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-592",
      1
     ],
     "source": [
      "obj-513",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      0
     ],
     "source": [
      "obj-513",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-518",
      5
     ],
     "source": [
      "obj-515",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-593",
      1
     ],
     "source": [
      "obj-515",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      1
     ],
     "source": [
      "obj-515",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-594",
      0
     ],
     "source": [
      "obj-566",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-594",
      1
     ],
     "source": [
      "obj-586",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-517",
      5
     ],
     "source": [
      "obj-594",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-592",
      1
     ],
     "source": [
      "obj-594",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      0
     ],
     "source": [
      "obj-594",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-595",
      0
     ],
     "source": [
      "obj-566",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-595",
      1
     ],
     "source": [
      "obj-587",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-518",
      5
     ],
     "source": [
      "obj-595",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-593",
      1
     ],
     "source": [
      "obj-595",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      1
     ],
     "source": [
      "obj-595",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-592",
      0
     ],
     "source": [
      "obj-26",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-596",
      0
     ],
     "source": [
      "obj-592",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-597",
      0
     ],
     "source": [
      "obj-596",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-597",
      1
     ],
     "source": [
      "obj-596",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-598",
      0
     ],
     "source": [
      "obj-597",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-599",
      0
     ],
     "source": [
      "obj-598",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-600",
      0
     ],
     "source": [
      "obj-599",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-521",
      5
     ],
     "source": [
      "obj-600",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-593",
      0
     ],
     "source": [
      "obj-26",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-601",
      0
     ],
     "source": [
      "obj-593",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-602",
      0
     ],
     "source": [
      "obj-601",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-602",
      1
     ],
     "source": [
      "obj-601",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-603",
      0
     ],
     "source": [
      "obj-602",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-604",
      0
     ],
     "source": [
      "obj-603",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-605",
      0
     ],
     "source": [
      "obj-604",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-522",
      5
     ],
     "source": [
      "obj-605",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-610",
      0
     ],
     "source": [
      "obj-609",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-611",
      0
     ],
     "source": [
      "obj-610",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-612",
      0
     ],
     "source": [
      "obj-611",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-615",
      0
     ],
     "source": [
      "obj-614",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-616",
      0
     ],
     "source": [
      "obj-615",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-617",
      0
     ],
     "source": [
      "obj-616",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-620",
      0
     ],
     "source": [
      "obj-619",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-621",
      0
     ],
     "source": [
      "obj-620",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-622",
      0
     ],
     "source": [
      "obj-621",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-625",
      0
     ],
     "source": [
      "obj-624",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-626",
      0
     ],
     "source": [
      "obj-625",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-627",
      0
     ],
     "source": [
      "obj-626",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-630",
      0
     ],
     "source": [
      "obj-629",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-631",
      0
     ],
     "source": [
      "obj-630",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-632",
      0
     ],
     "source": [
      "obj-631",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-635",
      0
     ],
     "source": [
      "obj-634",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-636",
      0
     ],
     "source": [
      "obj-635",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-637",
      0
     ],
     "source": [
      "obj-636",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-640",
      0
     ],
     "source": [
      "obj-639",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-641",
      0
     ],
     "source": [
      "obj-640",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-642",
      0
     ],
     "source": [
      "obj-641",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-645",
      0
     ],
     "source": [
      "obj-644",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-646",
      0
     ],
     "source": [
      "obj-645",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-647",
      0
     ],
     "source": [
      "obj-646",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-650",
      0
     ],
     "source": [
      "obj-649",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-651",
      0
     ],
     "source": [
      "obj-650",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-652",
      0
     ],
     "source": [
      "obj-651",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-655",
      0
     ],
     "source": [
      "obj-654",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-656",
      0
     ],
     "source": [
      "obj-655",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-657",
      0
     ],
     "source": [
      "obj-656",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-660",
      0
     ],
     "source": [
      "obj-659",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-661",
      0
     ],
     "source": [
      "obj-660",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-662",
      0
     ],
     "source": [
      "obj-661",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-665",
      0
     ],
     "source": [
      "obj-664",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-666",
      0
     ],
     "source": [
      "obj-665",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-667",
      0
     ],
     "source": [
      "obj-666",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-670",
      0
     ],
     "source": [
      "obj-669",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-671",
      0
     ],
     "source": [
      "obj-670",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-672",
      0
     ],
     "source": [
      "obj-671",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-677",
      0
     ],
     "source": [
      "obj-676",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-678",
      0
     ],
     "source": [
      "obj-677",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-679",
      0
     ],
     "source": [
      "obj-678",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-682",
      0
     ],
     "source": [
      "obj-681",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-683",
      0
     ],
     "source": [
      "obj-682",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-684",
      0
     ],
     "source": [
      "obj-683",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-687",
      0
     ],
     "source": [
      "obj-686",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-688",
      0
     ],
     "source": [
      "obj-687",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-689",
      0
     ],
     "source": [
      "obj-688",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-692",
      0
     ],
     "source": [
      "obj-691",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-693",
      0
     ],
     "source": [
      "obj-692",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-694",
      0
     ],
     "source": [
      "obj-693",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-697",
      0
     ],
     "source": [
      "obj-696",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-698",
      0
     ],
     "source": [
      "obj-697",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-699",
      0
     ],
     "source": [
      "obj-698",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-702",
      0
     ],
     "source": [
      "obj-701",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-703",
      0
     ],
     "source": [
      "obj-702",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-704",
      0
     ],
     "source": [
      "obj-703",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-705",
      0
     ],
     "source": [
      "obj-45",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-712",
      0
     ],
     "source": [
      "obj-711",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-713",
      0
     ],
     "source": [
      "obj-712",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-709",
      0
     ],
     "source": [
      "obj-712",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-714",
      0
     ],
     "source": [
      "obj-709",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-708",
      2
     ],
     "source": [
      "obj-714",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-715",
      0
     ],
     "source": [
      "obj-709",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-708",
      1
     ],
     "source": [
      "obj-715",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-716",
      0
     ],
     "source": [
      "obj-709",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-708",
      0
     ],
     "source": [
      "obj-716",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-717",
      0
     ],
     "source": [
      "obj-708",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-718",
      0
     ],
     "source": [
      "obj-708",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-707",
      0
     ],
     "source": [
      "obj-717",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-707",
      0
     ],
     "source": [
      "obj-718",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-724",
      0
     ],
     "source": [
      "obj-723",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-725",
      0
     ],
     "source": [
      "obj-724",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-721",
      0
     ],
     "source": [
      "obj-724",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-726",
      0
     ],
     "source": [
      "obj-721",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-720",
      2
     ],
     "source": [
      "obj-726",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-727",
      0
     ],
     "source": [
      "obj-721",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-720",
      1
     ],
     "source": [
      "obj-727",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-728",
      0
     ],
     "source": [
      "obj-721",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-720",
      0
     ],
     "source": [
      "obj-728",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-729",
      0
     ],
     "source": [
      "obj-720",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-730",
      0
     ],
     "source": [
      "obj-720",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-719",
      0
     ],
     "source": [
      "obj-729",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-719",
      0
     ],
     "source": [
      "obj-730",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-736",
      0
     ],
     "source": [
      "obj-735",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-737",
      0
     ],
     "source": [
      "obj-736",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-733",
      0
     ],
     "source": [
      "obj-736",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-738",
      0
     ],
     "source": [
      "obj-733",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-732",
      2
     ],
     "source": [
      "obj-738",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-739",
      0
     ],
     "source": [
      "obj-733",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-732",
      1
     ],
     "source": [
      "obj-739",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-740",
      0
     ],
     "source": [
      "obj-733",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-732",
      0
     ],
     "source": [
      "obj-740",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-741",
      0
     ],
     "source": [
      "obj-732",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-742",
      0
     ],
     "source": [
      "obj-732",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-731",
      0
     ],
     "source": [
      "obj-741",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-731",
      0
     ],
     "source": [
      "obj-742",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-748",
      0
     ],
     "source": [
      "obj-747",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-749",
      0
     ],
     "source": [
      "obj-748",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-743",
      0
     ],
     "source": [
      "obj-748",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-744",
      2
     ],
     "source": [
      "obj-743",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-744",
      1
     ],
     "source": [
      "obj-743",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-744",
      0
     ],
     "source": [
      "obj-743",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-745",
      0
     ],
     "source": [
      "obj-744",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-719",
      0
     ],
     "source": [
      "obj-745",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-754",
      0
     ],
     "source": [
      "obj-753",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-755",
      0
     ],
     "source": [
      "obj-754",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-750",
      0
     ],
     "source": [
      "obj-754",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-756",
      0
     ],
     "source": [
      "obj-750",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-757",
      0
     ],
     "source": [
      "obj-750",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-751",
      1
     ],
     "source": [
      "obj-756",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-751",
      2
     ],
     "source": [
      "obj-757",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-707",
      0
     ],
     "source": [
      "obj-751",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-759",
      0
     ],
     "source": [
      "obj-760",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-762",
      0
     ],
     "source": [
      "obj-763",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-764",
      0
     ],
     "source": [
      "obj-762",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-758",
      0
     ],
     "source": [
      "obj-764",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-765",
      0
     ],
     "source": [
      "obj-762",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-766",
      0
     ],
     "source": [
      "obj-765",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-2",
      0
     ],
     "source": [
      "obj-766",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-771",
      0
     ],
     "source": [
      "obj-770",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-772",
      0
     ],
     "source": [
      "obj-771",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-773",
      0
     ],
     "source": [
      "obj-772",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-774",
      0
     ],
     "source": [
      "obj-772",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-778",
      0
     ],
     "source": [
      "obj-777",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-781",
      0
     ],
     "source": [
      "obj-780",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-782",
      0
     ],
     "source": [
      "obj-781",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-784",
      0
     ],
     "source": [
      "obj-783",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-785",
      0
     ],
     "source": [
      "obj-784",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-785",
      1
     ],
     "source": [
      "obj-784",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-786",
      1
     ],
     "source": [
      "obj-781",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-787",
      0
     ],
     "source": [
      "obj-786",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-777",
      1
     ],
     "source": [
      "obj-787",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-790",
      0
     ],
     "source": [
      "obj-789",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-791",
      0
     ],
     "source": [
      "obj-790",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-783",
      0
     ],
     "source": [
      "obj-790",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-786",
      0
     ],
     "source": [
      "obj-785",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-792",
      1
     ],
     "source": [
      "obj-781",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-793",
      0
     ],
     "source": [
      "obj-792",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-777",
      0
     ],
     "source": [
      "obj-793",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-796",
      0
     ],
     "source": [
      "obj-795",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-797",
      0
     ],
     "source": [
      "obj-796",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-792",
      0
     ],
     "source": [
      "obj-796",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-798",
      1
     ],
     "source": [
      "obj-781",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-799",
      0
     ],
     "source": [
      "obj-798",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-777",
      2
     ],
     "source": [
      "obj-799",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-802",
      0
     ],
     "source": [
      "obj-801",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-803",
      0
     ],
     "source": [
      "obj-802",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-798",
      0
     ],
     "source": [
      "obj-802",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-804",
      1
     ],
     "source": [
      "obj-781",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-805",
      0
     ],
     "source": [
      "obj-804",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-777",
      3
     ],
     "source": [
      "obj-805",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-808",
      0
     ],
     "source": [
      "obj-807",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-809",
      0
     ],
     "source": [
      "obj-808",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-804",
      0
     ],
     "source": [
      "obj-808",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-810",
      1
     ],
     "source": [
      "obj-781",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-811",
      0
     ],
     "source": [
      "obj-810",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-777",
      4
     ],
     "source": [
      "obj-811",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-814",
      0
     ],
     "source": [
      "obj-813",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-815",
      0
     ],
     "source": [
      "obj-814",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-810",
      0
     ],
     "source": [
      "obj-814",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-816",
      1
     ],
     "source": [
      "obj-781",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-817",
      0
     ],
     "source": [
      "obj-816",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-777",
      5
     ],
     "source": [
      "obj-817",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-820",
      0
     ],
     "source": [
      "obj-819",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-821",
      0
     ],
     "source": [
      "obj-820",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-816",
      0
     ],
     "source": [
      "obj-820",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-822",
      1
     ],
     "source": [
      "obj-781",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-823",
      0
     ],
     "source": [
      "obj-822",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-777",
      6
     ],
     "source": [
      "obj-823",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-826",
      0
     ],
     "source": [
      "obj-825",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-827",
      0
     ],
     "source": [
      "obj-826",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-822",
      0
     ],
     "source": [
      "obj-826",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-832",
      0
     ],
     "source": [
      "obj-831",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-833",
      0
     ],
     "source": [
      "obj-832",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-834",
      0
     ],
     "source": [
      "obj-828",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-834",
      1
     ],
     "source": [
      "obj-26",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-835",
      0
     ],
     "source": [
      "obj-834",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-836",
      0
     ],
     "source": [
      "obj-835",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-835",
      1
     ],
     "source": [
      "obj-836",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-836",
      1
     ],
     "source": [
      "obj-832",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-783",
      1
     ],
     "source": [
      "obj-836",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-839",
      0
     ],
     "source": [
      "obj-838",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-840",
      0
     ],
     "source": [
      "obj-839",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-841",
      0
     ],
     "source": [
      "obj-840",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-796",
      0
     ],
     "source": [
      "obj-841",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-790",
      0
     ],
     "source": [
      "obj-841",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-802",
      0
     ],
     "source": [
      "obj-841",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-808",
      0
     ],
     "source": [
      "obj-841",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-814",
      0
     ],
     "source": [
      "obj-841",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-820",
      0
     ],
     "source": [
      "obj-841",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-826",
      0
     ],
     "source": [
      "obj-841",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-842",
      0
     ],
     "source": [
      "obj-839",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-843",
      0
     ],
     "source": [
      "obj-842",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-796",
      0
     ],
     "source": [
      "obj-843",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-790",
      0
     ],
     "source": [
      "obj-843",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-802",
      0
     ],
     "source": [
      "obj-843",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-808",
      0
     ],
     "source": [
      "obj-843",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-814",
      0
     ],
     "source": [
      "obj-843",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-820",
      0
     ],
     "source": [
      "obj-843",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-826",
      0
     ],
     "source": [
      "obj-843",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-844",
      0
     ],
     "source": [
      "obj-839",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-845",
      0
     ],
     "source": [
      "obj-844",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-796",
      0
     ],
     "source": [
      "obj-845",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-790",
      0
     ],
     "source": [
      "obj-845",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-802",
      0
     ],
     "source": [
      "obj-845",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-808",
      0
     ],
     "source": [
      "obj-845",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-814",
      0
     ],
     "source": [
      "obj-845",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-820",
      0
     ],
     "source": [
      "obj-845",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-826",
      0
     ],
     "source": [
      "obj-845",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-846",
      0
     ],
     "source": [
      "obj-839",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-847",
      0
     ],
     "source": [
      "obj-846",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-796",
      0
     ],
     "source": [
      "obj-847",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-790",
      0
     ],
     "source": [
      "obj-847",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-802",
      0
     ],
     "source": [
      "obj-847",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-808",
      0
     ],
     "source": [
      "obj-847",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-814",
      0
     ],
     "source": [
      "obj-847",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-820",
      0
     ],
     "source": [
      "obj-847",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-826",
      0
     ],
     "source": [
      "obj-847",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-848",
      0
     ],
     "source": [
      "obj-839",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-849",
      0
     ],
     "source": [
      "obj-848",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-796",
      0
     ],
     "source": [
      "obj-849",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-790",
      0
     ],
     "source": [
      "obj-849",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-802",
      0
     ],
     "source": [
      "obj-849",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-808",
      0
     ],
     "source": [
      "obj-849",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-814",
      0
     ],
     "source": [
      "obj-849",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-820",
      0
     ],
     "source": [
      "obj-849",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-826",
      0
     ],
     "source": [
      "obj-849",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-850",
      0
     ],
     "source": [
      "obj-839",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-851",
      0
     ],
     "source": [
      "obj-850",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-796",
      0
     ],
     "source": [
      "obj-851",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-790",
      0
     ],
     "source": [
      "obj-851",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-802",
      0
     ],
     "source": [
      "obj-851",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-808",
      0
     ],
     "source": [
      "obj-851",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-814",
      0
     ],
     "source": [
      "obj-851",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-820",
      0
     ],
     "source": [
      "obj-851",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-826",
      0
     ],
     "source": [
      "obj-851",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-854",
      0
     ],
     "source": [
      "obj-853",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-855",
      0
     ],
     "source": [
      "obj-854",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-856",
      0
     ],
     "source": [
      "obj-853",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-835",
      1
     ],
     "source": [
      "obj-856",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-783",
      1
     ],
     "source": [
      "obj-856",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-796",
      0
     ],
     "source": [
      "obj-855",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-790",
      0
     ],
     "source": [
      "obj-855",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-802",
      0
     ],
     "source": [
      "obj-855",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-808",
      0
     ],
     "source": [
      "obj-855",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-814",
      0
     ],
     "source": [
      "obj-855",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-820",
      0
     ],
     "source": [
      "obj-855",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-826",
      0
     ],
     "source": [
      "obj-855",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-858",
      0
     ],
     "source": [
      "obj-857",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-858",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-1",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-1",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-861",
      0
     ],
     "source": [
      "obj-859",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-861",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-862",
      0
     ],
     "source": [
      "obj-860",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-862",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-864",
      0
     ],
     "source": [
      "obj-863",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-865",
      0
     ],
     "source": [
      "obj-864",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-865",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-867",
      0
     ],
     "source": [
      "obj-866",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1",
      0
     ],
     "source": [
      "obj-867",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-868",
      0
     ],
     "source": [
      "obj-866",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-868",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-869",
      0
     ],
     "source": [
      "obj-866",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-870",
      0
     ],
     "source": [
      "obj-869",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-858",
      0
     ],
     "source": [
      "obj-870",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-871",
      0
     ],
     "source": [
      "obj-873",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-874",
      0
     ],
     "source": [
      "obj-871",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-875",
      0
     ],
     "source": [
      "obj-874",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-876",
      0
     ],
     "source": [
      "obj-874",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-877",
      0
     ],
     "source": [
      "obj-875",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-706",
      0
     ],
     "source": [
      "obj-877",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-878",
      0
     ],
     "source": [
      "obj-876",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-878",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-879",
      0
     ],
     "source": [
      "obj-874",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-880",
      0
     ],
     "source": [
      "obj-879",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-880",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-881",
      0
     ],
     "source": [
      "obj-879",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-881",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-882",
      0
     ],
     "source": [
      "obj-879",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-882",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-883",
      0
     ],
     "source": [
      "obj-875",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-884",
      0
     ],
     "source": [
      "obj-875",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-885",
      0
     ],
     "source": [
      "obj-876",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-886",
      0
     ],
     "source": [
      "obj-876",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-885",
      1
     ],
     "source": [
      "obj-858",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-706",
      0
     ],
     "source": [
      "obj-885",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-886",
      1
     ],
     "source": [
      "obj-858",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-887",
      0
     ],
     "source": [
      "obj-436",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-888",
      0
     ],
     "source": [
      "obj-887",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-858",
      0
     ],
     "source": [
      "obj-888",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-889",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-890",
      0
     ],
     "source": [
      "obj-889",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-858",
      0
     ],
     "source": [
      "obj-890",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-891",
      0
     ],
     "source": [
      "obj-808",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-891",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-892",
      0
     ],
     "source": [
      "obj-893",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-894",
      0
     ],
     "source": [
      "obj-892",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-894",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-896",
      0
     ],
     "source": [
      "obj-897",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-898",
      0
     ],
     "source": [
      "obj-896",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-898",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-900",
      0
     ],
     "source": [
      "obj-901",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-902",
      0
     ],
     "source": [
      "obj-900",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-857",
      0
     ],
     "source": [
      "obj-902",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-904",
      0
     ],
     "source": [
      "obj-778",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-904",
      1
     ],
     "source": [
      "obj-778",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-904",
      2
     ],
     "source": [
      "obj-778",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-904",
      3
     ],
     "source": [
      "obj-778",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-905",
      0
     ],
     "source": [
      "obj-778",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-905",
      1
     ],
     "source": [
      "obj-778",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-905",
      2
     ],
     "source": [
      "obj-778",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-905",
      3
     ],
     "source": [
      "obj-778",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-906",
      0
     ],
     "source": [
      "obj-778",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-906",
      1
     ],
     "source": [
      "obj-778",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-906",
      2
     ],
     "source": [
      "obj-778",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-907",
      1
     ],
     "source": [
      "obj-904",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-907",
      2
     ],
     "source": [
      "obj-905",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-907",
      3
     ],
     "source": [
      "obj-906",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-908",
      1
     ],
     "source": [
      "obj-778",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-908",
      2
     ],
     "source": [
      "obj-778",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-908",
      3
     ],
     "source": [
      "obj-778",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-909",
      0
     ],
     "source": [
      "obj-778",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-883",
      1
     ],
     "source": [
      "obj-907",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-883",
      1
     ],
     "source": [
      "obj-908",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-706",
      0
     ],
     "source": [
      "obj-883",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-706",
      0
     ],
     "source": [
      "obj-909",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-884",
      1
     ],
     "source": [
      "obj-778",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-910",
      0
     ],
     "source": [
      "obj-884",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-910",
      0
     ],
     "source": [
      "obj-886",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-911",
      0
     ],
     "source": [
      "obj-910",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-777",
      0
     ],
     "source": [
      "obj-874",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-913",
      1
     ],
     "source": [
      "obj-914",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-913",
      2
     ],
     "source": [
      "obj-916",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-918",
      0
     ],
     "source": [
      "obj-436",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-913",
      3
     ],
     "source": [
      "obj-918",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-912",
      0
     ],
     "source": [
      "obj-913",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-920",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-919",
      1
     ],
     "source": [
      "obj-920",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-921",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-919",
      2
     ],
     "source": [
      "obj-921",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-922",
      0
     ],
     "source": [
      "obj-436",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-919",
      3
     ],
     "source": [
      "obj-922",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-912",
      0
     ],
     "source": [
      "obj-919",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-924",
      1
     ],
     "source": [
      "obj-925",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-924",
      2
     ],
     "source": [
      "obj-927",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-924",
      3
     ],
     "source": [
      "obj-929",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-923",
      0
     ],
     "source": [
      "obj-924",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-931",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-930",
      1
     ],
     "source": [
      "obj-931",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-932",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-930",
      2
     ],
     "source": [
      "obj-932",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-930",
      3
     ],
     "source": [
      "obj-933",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-923",
      0
     ],
     "source": [
      "obj-930",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-936",
      1
     ],
     "source": [
      "obj-937",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-936",
      2
     ],
     "source": [
      "obj-939",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-941",
      0
     ],
     "source": [
      "obj-436",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-936",
      3
     ],
     "source": [
      "obj-941",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-935",
      0
     ],
     "source": [
      "obj-936",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-943",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-942",
      1
     ],
     "source": [
      "obj-943",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-944",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-942",
      2
     ],
     "source": [
      "obj-944",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-942",
      3
     ],
     "source": [
      "obj-945",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-935",
      0
     ],
     "source": [
      "obj-942",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-949",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-948",
      1
     ],
     "source": [
      "obj-949",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-950",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-948",
      2
     ],
     "source": [
      "obj-950",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-951",
      0
     ],
     "source": [
      "obj-436",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-948",
      3
     ],
     "source": [
      "obj-951",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-947",
      0
     ],
     "source": [
      "obj-948",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-952",
      1
     ],
     "source": [
      "obj-953",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-952",
      2
     ],
     "source": [
      "obj-955",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-952",
      3
     ],
     "source": [
      "obj-957",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-947",
      0
     ],
     "source": [
      "obj-952",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-961",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-960",
      1
     ],
     "source": [
      "obj-961",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-962",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-960",
      2
     ],
     "source": [
      "obj-962",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-963",
      0
     ],
     "source": [
      "obj-436",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-960",
      3
     ],
     "source": [
      "obj-963",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-959",
      0
     ],
     "source": [
      "obj-960",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-964",
      1
     ],
     "source": [
      "obj-965",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-964",
      2
     ],
     "source": [
      "obj-967",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-964",
      3
     ],
     "source": [
      "obj-969",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-959",
      0
     ],
     "source": [
      "obj-964",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-973",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-972",
      1
     ],
     "source": [
      "obj-973",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-974",
      0
     ],
     "source": [
      "obj-436",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-972",
      2
     ],
     "source": [
      "obj-974",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-975",
      0
     ],
     "source": [
      "obj-436",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-972",
      3
     ],
     "source": [
      "obj-975",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-971",
      0
     ],
     "source": [
      "obj-972",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-976",
      1
     ],
     "source": [
      "obj-977",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-976",
      2
     ],
     "source": [
      "obj-979",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-976",
      3
     ],
     "source": [
      "obj-981",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-971",
      0
     ],
     "source": [
      "obj-976",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-984",
      1
     ],
     "source": [
      "obj-985",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-984",
      2
     ],
     "source": [
      "obj-987",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-989",
      0
     ],
     "source": [
      "obj-436",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-984",
      3
     ],
     "source": [
      "obj-989",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-983",
      0
     ],
     "source": [
      "obj-984",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-990",
      1
     ],
     "source": [
      "obj-991",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-990",
      2
     ],
     "source": [
      "obj-993",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-990",
      3
     ],
     "source": [
      "obj-995",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-983",
      0
     ],
     "source": [
      "obj-990",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-997",
      0
     ],
     "source": [
      "obj-762",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-912",
      0
     ],
     "source": [
      "obj-997",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-998",
      0
     ],
     "source": [
      "obj-762",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-923",
      0
     ],
     "source": [
      "obj-998",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-999",
      0
     ],
     "source": [
      "obj-762",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-935",
      0
     ],
     "source": [
      "obj-999",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1000",
      0
     ],
     "source": [
      "obj-762",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-947",
      0
     ],
     "source": [
      "obj-1000",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1001",
      0
     ],
     "source": [
      "obj-762",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-959",
      0
     ],
     "source": [
      "obj-1001",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1002",
      0
     ],
     "source": [
      "obj-762",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-971",
      0
     ],
     "source": [
      "obj-1002",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1003",
      0
     ],
     "source": [
      "obj-762",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-983",
      0
     ],
     "source": [
      "obj-1003",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-914",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-916",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-925",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-927",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-933",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-937",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-939",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-945",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-953",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-955",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-957",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-965",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-967",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-969",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-977",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-979",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-981",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-985",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-987",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-991",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-993",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-995",
      0
     ],
     "source": [
      "obj-1004",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1007",
      0
     ],
     "source": [
      "obj-762",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1005",
      0
     ],
     "source": [
      "obj-1007",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1008",
      0
     ],
     "source": [
      "obj-762",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1006",
      0
     ],
     "source": [
      "obj-1008",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-525",
      8
     ],
     "source": [
      "obj-768",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1009",
      0
     ],
     "source": [
      "obj-526",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1010",
      0
     ],
     "source": [
      "obj-526",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1010",
      1
     ],
     "source": [
      "obj-526",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1011",
      0
     ],
     "source": [
      "obj-526",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1012",
      1
     ],
     "source": [
      "obj-1009",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1012",
      2
     ],
     "source": [
      "obj-1010",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1012",
      3
     ],
     "source": [
      "obj-1011",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1005",
      0
     ],
     "source": [
      "obj-1012",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1013",
      0
     ],
     "source": [
      "obj-526",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1014",
      0
     ],
     "source": [
      "obj-526",
      4
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1015",
      1
     ],
     "source": [
      "obj-1013",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1015",
      2
     ],
     "source": [
      "obj-1014",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1005",
      0
     ],
     "source": [
      "obj-1015",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1016",
      0
     ],
     "source": [
      "obj-526",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1016",
      1
     ],
     "source": [
      "obj-526",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1017",
      3
     ],
     "source": [
      "obj-1016",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1005",
      0
     ],
     "source": [
      "obj-1017",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1018",
      0
     ],
     "source": [
      "obj-535",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1019",
      0
     ],
     "source": [
      "obj-1018",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1020",
      0
     ],
     "source": [
      "obj-1019",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1021",
      0
     ],
     "source": [
      "obj-1019",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1005",
      0
     ],
     "source": [
      "obj-1020",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1005",
      0
     ],
     "source": [
      "obj-1021",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1022",
      0
     ],
     "source": [
      "obj-526",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1022",
      1
     ],
     "source": [
      "obj-526",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1022",
      2
     ],
     "source": [
      "obj-526",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1022",
      3
     ],
     "source": [
      "obj-526",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1022",
      4
     ],
     "source": [
      "obj-526",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1022",
      5
     ],
     "source": [
      "obj-526",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1023",
      0
     ],
     "source": [
      "obj-526",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1023",
      1
     ],
     "source": [
      "obj-526",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1023",
      2
     ],
     "source": [
      "obj-526",
      3
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1023",
      3
     ],
     "source": [
      "obj-526",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1023",
      4
     ],
     "source": [
      "obj-526",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1023",
      5
     ],
     "source": [
      "obj-526",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1024",
      0
     ],
     "source": [
      "obj-526",
      5
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1024",
      1
     ],
     "source": [
      "obj-526",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1024",
      2
     ],
     "source": [
      "obj-526",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1025",
      1
     ],
     "source": [
      "obj-1022",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1025",
      2
     ],
     "source": [
      "obj-1023",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1025",
      3
     ],
     "source": [
      "obj-1024",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1006",
      0
     ],
     "source": [
      "obj-1025",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1026",
      0
     ],
     "source": [
      "obj-526",
      6
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1027",
      3
     ],
     "source": [
      "obj-1026",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1006",
      0
     ],
     "source": [
      "obj-1027",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1028",
      0
     ],
     "source": [
      "obj-526",
      7
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1029",
      0
     ],
     "source": [
      "obj-526",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1029",
      1
     ],
     "source": [
      "obj-526",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1030",
      0
     ],
     "source": [
      "obj-526",
      2
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1030",
      1
     ],
     "source": [
      "obj-526",
      8
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1031",
      1
     ],
     "source": [
      "obj-1028",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1031",
      2
     ],
     "source": [
      "obj-1029",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1031",
      3
     ],
     "source": [
      "obj-1030",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1006",
      0
     ],
     "source": [
      "obj-1031",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1034",
      0
     ],
     "source": [
      "obj-90",
      1
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1038",
      0
     ],
     "source": [
      "obj-1037",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1038",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1041",
      0
     ],
     "source": [
      "obj-1040",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1041",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1044",
      0
     ],
     "source": [
      "obj-1043",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1044",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1047",
      0
     ],
     "source": [
      "obj-1046",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1047",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1050",
      0
     ],
     "source": [
      "obj-1049",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1050",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1053",
      0
     ],
     "source": [
      "obj-1052",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1053",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1056",
      0
     ],
     "source": [
      "obj-1055",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1056",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1059",
      0
     ],
     "source": [
      "obj-1058",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1059",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1062",
      0
     ],
     "source": [
      "obj-1061",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1062",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1065",
      0
     ],
     "source": [
      "obj-1064",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1065",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1068",
      0
     ],
     "source": [
      "obj-1067",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1068",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1071",
      0
     ],
     "source": [
      "obj-1070",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1071",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1074",
      0
     ],
     "source": [
      "obj-1072",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1074",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1077",
      0
     ],
     "source": [
      "obj-1075",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1077",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1080",
      0
     ],
     "source": [
      "obj-1078",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1080",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1083",
      0
     ],
     "source": [
      "obj-1081",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1083",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1086",
      0
     ],
     "source": [
      "obj-1084",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1086",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1089",
      0
     ],
     "source": [
      "obj-1087",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1089",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1087",
      0
     ],
     "source": [
      "obj-1090",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1093",
      0
     ],
     "source": [
      "obj-1092",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1094",
      0
     ],
     "source": [
      "obj-1093",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1095",
      0
     ],
     "source": [
      "obj-1094",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1098",
      0
     ],
     "source": [
      "obj-1097",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1099",
      0
     ],
     "source": [
      "obj-1098",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1100",
      0
     ],
     "source": [
      "obj-1099",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1103",
      0
     ],
     "source": [
      "obj-1102",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1104",
      0
     ],
     "source": [
      "obj-1103",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1105",
      0
     ],
     "source": [
      "obj-1104",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1108",
      0
     ],
     "source": [
      "obj-1107",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1109",
      0
     ],
     "source": [
      "obj-1108",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1110",
      0
     ],
     "source": [
      "obj-1109",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1113",
      0
     ],
     "source": [
      "obj-1112",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1114",
      0
     ],
     "source": [
      "obj-1113",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1115",
      0
     ],
     "source": [
      "obj-1114",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1118",
      0
     ],
     "source": [
      "obj-1117",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1119",
      0
     ],
     "source": [
      "obj-1118",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1120",
      0
     ],
     "source": [
      "obj-1119",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1123",
      0
     ],
     "source": [
      "obj-1122",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1124",
      0
     ],
     "source": [
      "obj-1123",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1125",
      0
     ],
     "source": [
      "obj-1124",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1128",
      0
     ],
     "source": [
      "obj-1127",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1129",
      0
     ],
     "source": [
      "obj-1128",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1130",
      0
     ],
     "source": [
      "obj-1129",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1133",
      0
     ],
     "source": [
      "obj-1132",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1134",
      0
     ],
     "source": [
      "obj-1133",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1135",
      0
     ],
     "source": [
      "obj-1134",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1136",
      0
     ],
     "source": [
      "obj-1134",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1139",
      0
     ],
     "source": [
      "obj-1138",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1140",
      0
     ],
     "source": [
      "obj-1139",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1141",
      0
     ],
     "source": [
      "obj-1140",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1144",
      0
     ],
     "source": [
      "obj-1143",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1145",
      0
     ],
     "source": [
      "obj-1144",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1146",
      0
     ],
     "source": [
      "obj-1145",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1149",
      0
     ],
     "source": [
      "obj-1148",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1150",
      0
     ],
     "source": [
      "obj-1149",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1151",
      0
     ],
     "source": [
      "obj-1150",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1155",
      0
     ],
     "source": [
      "obj-1154",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1156",
      0
     ],
     "source": [
      "obj-1155",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1157",
      0
     ],
     "source": [
      "obj-1156",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1160",
      0
     ],
     "source": [
      "obj-1159",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1161",
      0
     ],
     "source": [
      "obj-1160",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1162",
      0
     ],
     "source": [
      "obj-1161",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1165",
      0
     ],
     "source": [
      "obj-1164",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1166",
      0
     ],
     "source": [
      "obj-1165",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1167",
      0
     ],
     "source": [
      "obj-1166",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1170",
      0
     ],
     "source": [
      "obj-1169",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1171",
      0
     ],
     "source": [
      "obj-1170",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1172",
      0
     ],
     "source": [
      "obj-1171",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1175",
      0
     ],
     "source": [
      "obj-1174",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1176",
      0
     ],
     "source": [
      "obj-1175",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1177",
      0
     ],
     "source": [
      "obj-1176",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1180",
      0
     ],
     "source": [
      "obj-1179",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1181",
      0
     ],
     "source": [
      "obj-1180",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1182",
      0
     ],
     "source": [
      "obj-1181",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1185",
      0
     ],
     "source": [
      "obj-1184",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1186",
      0
     ],
     "source": [
      "obj-1185",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1187",
      0
     ],
     "source": [
      "obj-1186",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1190",
      0
     ],
     "source": [
      "obj-1189",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1191",
      0
     ],
     "source": [
      "obj-1190",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1192",
      0
     ],
     "source": [
      "obj-1191",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1195",
      0
     ],
     "source": [
      "obj-1194",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1196",
      0
     ],
     "source": [
      "obj-1195",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1197",
      0
     ],
     "source": [
      "obj-1196",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1200",
      0
     ],
     "source": [
      "obj-1198",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1200",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1203",
      0
     ],
     "source": [
      "obj-1201",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1203",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1206",
      0
     ],
     "source": [
      "obj-1204",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1206",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1208",
      0
     ],
     "source": [
      "obj-768",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1209",
      0
     ],
     "source": [
      "obj-1208",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1210",
      0
     ],
     "source": [
      "obj-765",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1211",
      0
     ],
     "source": [
      "obj-1210",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-1213",
      0
     ],
     "source": [
      "obj-1212",
      0
     ]
    }
   },
   {
    "patchline": {
     "destination": [
      "obj-90",
      0
     ],
     "source": [
      "obj-1213",
      0
     ]
    }
   }
  ],
  "dependency_cache": [],
  "autosave": 0
 }
}