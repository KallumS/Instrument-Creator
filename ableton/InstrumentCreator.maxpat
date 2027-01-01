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
   100.0,
   100.0,
   960.0,
   560.0
  ],
  "openinpresentation": 1,
  "default_fontsize": 10.0,
  "default_fontface": 0,
  "default_fontname": "Arial",
  "gridonopen": 1,
  "gridsize": [
   8.0,
   8.0
  ],
  "gridsnaponopen": 1,
  "objectsnaponopen": 1,
  "statusbarvisible": 2,
  "toolbarvisible": 1,
  "boxes": [
   {
    "box": {
     "id": "obj-1",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      20.0,
      20.0,
      50.0,
      22.0
     ],
     "outlettype": [
      "int"
     ],
     "text": "midiin"
    }
   },
   {
    "box": {
     "id": "obj-2",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      120.0,
      20.0,
      90.0,
      22.0
     ],
     "outlettype": [
      "bang",
      "int",
      "int"
     ],
     "text": "live.thisdevice"
    }
   },
   {
    "box": {
     "id": "obj-3",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 4,
     "patching_rect": [
      20.0,
      200.0,
      140.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "text": "p window",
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
       80.0,
       80.0,
       940.0,
       720.0
      ],
      "openinpresentation": 1,
      "toolbarvisible": 0,
      "statusbarvisible": 0,
      "enablehscroll": 0,
      "enablevscroll": 0,
      "title": "Instrument Creator",
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          20.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "text": "inlet",
         "comment": "window"
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "inlet",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          120.0,
          20.0,
          30.0,
          30.0
         ],
         "outlettype": [
          ""
         ],
         "text": "inlet",
         "comment": "MIDI, bang, restore, actions"
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "v8ui",
         "numinlets": 1,
         "numoutlets": 4,
         "patching_rect": [
          120.0,
          80.0,
          940.0,
          720.0
         ],
         "outlettype": [
          "",
          "",
          "",
          ""
         ],
         "filename": "InstrumentCreator.js",
         "parameter_enable": 0,
         "border": 0,
         "presentation": 1,
         "presentation_rect": [
          0.0,
          0.0,
          940.0,
          720.0
         ]
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          120.0,
          840.0,
          30.0,
          30.0
         ],
         "text": "outlet"
        }
       },
       {
        "box": {
         "id": "obj-5",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          240.0,
          840.0,
          30.0,
          30.0
         ],
         "text": "outlet"
        }
       },
       {
        "box": {
         "id": "obj-6",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          360.0,
          840.0,
          30.0,
          30.0
         ],
         "text": "outlet"
        }
       },
       {
        "box": {
         "id": "obj-7",
         "maxclass": "outlet",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          480.0,
          840.0,
          30.0,
          30.0
         ],
         "text": "outlet"
        }
       },
       {
        "box": {
         "id": "obj-8",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 4,
         "patching_rect": [
          320.0,
          20.0,
          40.0,
          22.0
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
         "id": "obj-9",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 1,
         "patching_rect": [
          320.0,
          50.0,
          75.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "prepend key"
        }
       }
      ],
      "lines": [
       {
        "patchline": {
         "source": [
          "obj-8",
          0
         ],
         "destination": [
          "obj-9",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-9",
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
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          1
         ],
         "destination": [
          "obj-5",
          0
         ]
        }
       },
       {
        "patchline": {
         "source": [
          "obj-3",
          2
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
          "obj-3",
          3
         ],
         "destination": [
          "obj-7",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-4",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      420.0,
      55.0,
      22.0
     ],
     "text": "midiout"
    }
   },
   {
    "box": {
     "id": "obj-5",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      200.0,
      420.0,
      80.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "pattr state",
     "parameter_enable": 1,
     "varname": "state",
     "saved_attribute_attributes": {
      "valueof": {
       "parameter_longname": "state",
       "parameter_shortname": "state",
       "parameter_type": 3,
       "parameter_invisible": 1,
       "parameter_initial_enable": 0
      }
     }
    }
   },
   {
    "box": {
     "id": "obj-6",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      200.0,
      460.0,
      95.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "prepend restore"
    }
   },
   {
    "box": {
     "id": "obj-7",
     "maxclass": "comment",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      420.0,
      420.0,
      244.0,
      40.0
     ],
     "text": "Show Window opens Instrument Creator's own window.",
     "presentation": 1,
     "presentation_rect": [
      8.0,
      8.0,
      244.0,
      40.0
     ],
     "linecount": 2,
     "textcolor": [
      0.867,
      0.882,
      0.906,
      1.0
     ],
     "fontsize": 11.0
    }
   },
   {
    "box": {
     "id": "obj-8",
     "maxclass": "live.text",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      420.0,
      20.0,
      120.0,
      20.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "Show Window",
     "texton": "Show Window",
     "mode": 0,
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      8.0,
      56.0,
      118.0,
      22.0
     ]
    }
   },
   {
    "box": {
     "id": "obj-9",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 3,
     "patching_rect": [
      420.0,
      60.0,
      80.0,
      22.0
     ],
     "outlettype": [
      "",
      "",
      ""
     ],
     "text": "route bang 1"
    }
   },
   {
    "box": {
     "id": "obj-10",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      420.0,
      100.0,
      30.0,
      22.0
     ],
     "outlettype": [
      "bang"
     ],
     "text": "t b"
    }
   },
   {
    "box": {
     "id": "obj-11",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      420.0,
      140.0,
      40.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "open"
    }
   },
   {
    "box": {
     "id": "obj-12",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      420.0,
      180.0,
      60.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "pcontrol"
    }
   },
   {
    "box": {
     "id": "obj-13",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      20.0,
      300.0,
      160.0,
      22.0
     ],
     "outlettype": [
      "signal",
      "signal"
     ],
     "text": "gen~",
     "patcher": {
      "fileversion": 1,
      "appversion": {
       "major": 9,
       "minor": 0,
       "revision": 0,
       "architecture": "x64",
       "modernui": 1
      },
      "classnamespace": "dsp.gen",
      "rect": [
       100.0,
       100.0,
       700.0,
       600.0
      ],
      "boxes": [
       {
        "box": {
         "id": "obj-1",
         "maxclass": "newobj",
         "numinlets": 0,
         "numoutlets": 1,
         "patching_rect": [
          20.0,
          20.0,
          40.0,
          22.0
         ],
         "outlettype": [
          ""
         ],
         "text": "in 1"
        }
       },
       {
        "box": {
         "id": "obj-2",
         "maxclass": "codebox",
         "numinlets": 1,
         "numoutlets": 2,
         "patching_rect": [
          20.0,
          80.0,
          600.0,
          400.0
         ],
         "outlettype": [
          "",
          ""
         ],
         "code": "// Instrument Creator \u2014 Build Impossible Instruments from Parts - translated by ableton/kit/jsfx2gen.js. Do not edit; rebuild.\nData V(706);\nData M(1048576);\nBuffer mq;\nParam slider1(0, min=0, max=5);\nParam slider2(0, min=0, max=5);\nParam slider3(5, min=0, max=5);\nParam slider4(12, min=0, max=30);\nParam slider5(0, min=0, max=4);\nParam slider6(12, min=0, max=30);\nParam slider7(2, min=0, max=3);\nParam slider8(0, min=0, max=3);\nParam slider9(1, min=0, max=4);\nParam slider10(2, min=0, max=3);\nParam slider11(0, min=0, max=4);\nParam slider12(0, min=0, max=4);\nParam slider13(70, min=0, max=100);\nParam slider14(100, min=25, max=400);\nParam slider15(0, min=(-100), max=100);\nParam slider16(100, min=10, max=400);\nParam slider17(20, min=2, max=50);\nParam slider18(50, min=0, max=100);\nParam slider19(0, min=0, max=1);\nParam slider20(120, min=5, max=1000);\nParam slider21(0, min=(-100), max=100);\nParam slider22(0, min=(-36), max=12);\nParam slider23(0, min=0, max=100);\nParam tempo(120, min=1, max=999);\nParam play_state(0, min=0, max=8);\nParam beat_position(0);\nParam ts_num(4, min=1, max=64);\nParam ts_denom(4, min=1, max=64);\n\neel_mod(a, b) { ib = trunc(abs(b)); return ib >= 1 ? trunc(abs(a)) - ib * floor(trunc(abs(a)) / ib) : 0; }\neel_bor(a, b) { return bitor(trunc(a), trunc(b)); }\neel_band(a, b) { return bitand(trunc(a), trunc(b)); }\neel_bxor(a, b) { return bitxor(trunc(a), trunc(b)); }\neel_shl(a, b) { return trunc(a) * pow(2, trunc(b)); }\neel_shr(a, b) { return floor(trunc(a) / pow(2, trunc(b))); }\n\nf_mat_def(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0;\n  r = 0;\n  t1 = (peek(V, 103) + (p0 * peek(V, 104)));\n  poke(V, t1, 249);\n  t2 = trunc(peek(V, 249) + 13 + 0.00001);\n  t3 = trunc(peek(V, 249) + 14 + 0.00001);\n  poke(M, 0, t3);\n  poke(M, 0, t2);\n  t4 = trunc(peek(V, 249) + 0.00001);\n  t5 = p1;\n  poke(M, t5, t4);\n  t6 = trunc(peek(V, 249) + 1 + 0.00001);\n  t7 = p2;\n  poke(M, t7, t6);\n  t8 = trunc(peek(V, 249) + 2 + 0.00001);\n  t9 = p3;\n  poke(M, t9, t8);\n  t10 = trunc(peek(V, 249) + 3 + 0.00001);\n  t11 = p4;\n  poke(M, t11, t10);\n  t12 = trunc(peek(V, 249) + 4 + 0.00001);\n  t13 = p5;\n  poke(M, t13, t12);\n  t14 = trunc(peek(V, 249) + 5 + 0.00001);\n  t15 = p6;\n  poke(M, t15, t14);\n  t16 = trunc(peek(V, 249) + 6 + 0.00001);\n  t17 = p7;\n  poke(M, t17, t16);\n  t18 = trunc(peek(V, 249) + 7 + 0.00001);\n  t19 = p8;\n  poke(M, t19, t18);\n  t20 = trunc(peek(V, 249) + 8 + 0.00001);\n  t21 = p9;\n  poke(M, t21, t20);\n  t22 = trunc(peek(V, 249) + 9 + 0.00001);\n  t23 = p10;\n  poke(M, t23, t22);\n  t24 = trunc(peek(V, 249) + 10 + 0.00001);\n  t25 = p11;\n  poke(M, t25, t24);\n  t26 = trunc(peek(V, 249) + 11 + 0.00001);\n  t27 = p12;\n  poke(M, t27, t26);\n  t28 = trunc(peek(V, 249) + 12 + 0.00001);\n  t29 = p13;\n  poke(M, t29, t28);\n  r = t29;\n  return r;\n}\n\nf_jz(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0;\n  r = 0;\n  t1 = trunc(peek(V, 110) + (peek(V, 250) * 2) + 0.00001);\n  t2 = p0;\n  poke(M, t2, t1);\n  t3 = trunc(peek(V, 110) + ((peek(V, 250) * 2) + 1) + 0.00001);\n  t4 = p1;\n  poke(M, t4, t3);\n  t5 = (peek(V, 250) + 1);\n  poke(V, t5, 250);\n  r = t5;\n  return r;\n}\n\nf_trim_row(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0;\n  r = 0;\n  t1 = ((peek(V, 264) + (p0 * 36)) + (p1 * 6));\n  poke(V, t1, 266);\n  t2 = trunc(peek(V, 266) + 0.00001);\n  t3 = p2;\n  poke(M, t3, t2);\n  t4 = trunc(peek(V, 266) + 1 + 0.00001);\n  t5 = p3;\n  poke(M, t5, t4);\n  t6 = trunc(peek(V, 266) + 2 + 0.00001);\n  t7 = p4;\n  poke(M, t7, t6);\n  t8 = trunc(peek(V, 266) + 3 + 0.00001);\n  t9 = p5;\n  poke(M, t9, t8);\n  t10 = trunc(peek(V, 266) + 4 + 0.00001);\n  t11 = p6;\n  poke(M, t11, t10);\n  t12 = trunc(peek(V, 266) + 5 + 0.00001);\n  t13 = p7;\n  poke(M, t13, t12);\n  r = t13;\n  return r;\n}\n\nf_all_off(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0;\n  r = 0;\n  poke(V, 0, 344);\n  t1 = min(1048576, trunc(peek(V, 99)));\n  for (t2 = 0; t2 < t1; t2 += 1) {\n    t3 = (peek(V, 97) + (peek(V, 344) * peek(V, 98)));\n    poke(V, t3, 345);\n    t4 = trunc(peek(V, 345) + peek(V, 131) + 0.00001);\n    poke(M, 0, t4);\n    t5 = (peek(V, 344) + 1);\n    poke(V, t5, 344);\n  }\n  poke(V, 0, 337);\n  r = 0;\n  return r;\n}\n\nf_energy_params(V, M, mq, p0) {\n  r = 0;\n  if ((abs((abs(p0 - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 1, 368);\n    poke(V, 0.035, 369);\n    poke(V, 0.06, 370);\n    poke(V, 0.035, 371);\n    poke(V, 11, 372);\n    poke(V, 0.25, 373);\n    poke(V, 1.3, 374);\n    poke(V, 1, 375);\n    poke(V, 0.4, 376);\n    r = 0.4;\n  }\n  else {\n    if ((abs((abs(p0 - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      poke(V, 1, 368);\n      poke(V, 0.08, 369);\n      poke(V, 0.1, 370);\n      poke(V, 0.025, 371);\n      poke(V, 15, 372);\n      poke(V, 0.45, 373);\n      poke(V, 1, 374);\n      poke(V, 1, 375);\n      poke(V, 0.4, 376);\n      r = 0.4;\n    }\n    else {\n      if ((abs((abs(p0 - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        poke(V, 0, 368);\n        poke(V, 0.004, 369);\n        poke(V, 0.05, 370);\n        poke(V, 0.01, 371);\n        poke(V, 0, 372);\n        poke(V, 0, 373);\n        poke(V, 2.2, 374);\n        poke(V, 1.3, 375);\n        poke(V, 0.5, 376);\n        poke(V, 0.15, 377);\n        r = 0.15;\n      }\n      else {\n        if ((abs((abs(p0 - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n          poke(V, 0, 368);\n          poke(V, 0.0015, 369);\n          poke(V, 0.05, 370);\n          poke(V, 0.02, 371);\n          poke(V, 0, 372);\n          poke(V, 0, 373);\n          poke(V, 0.55, 374);\n          poke(V, 1.2, 375);\n          poke(V, 0.35, 376);\n          poke(V, 0.1, 377);\n          r = 0.1;\n        }\n        else {\n          if ((abs((abs(p0 - 4) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n            poke(V, 0, 368);\n            poke(V, 0.0008, 369);\n            poke(V, 0.05, 370);\n            poke(V, 0.01, 371);\n            poke(V, 0, 372);\n            poke(V, 0, 373);\n            poke(V, 0.8, 374);\n            poke(V, 1.8, 375);\n            poke(V, 0.25, 376);\n            poke(V, 0.06, 377);\n            r = 0.06;\n          }\n          else {\n            poke(V, 1, 368);\n            poke(V, 0.003, 369);\n            poke(V, 0.012, 370);\n            poke(V, 0, 371);\n            poke(V, 25, 372);\n            poke(V, 0, 373);\n            poke(V, 0.6, 374);\n            poke(V, 0.7, 375);\n            poke(V, 0.4, 376);\n            r = 0.4;\n          }\n        }\n      }\n    }\n  }\n  return r;\n}\n\nf_blown_now(V, M, mq) {\n  r = 0;\n  r = (eel_bor(peek(V, 1), 0) <= 1 ? 1 : 0);\n  return r;\n}\n\nf_mat(V, M, mq, p0, p1) {\n  r = 0;\n  r = peek(M, trunc(peek(V, 103) + ((p0 * peek(V, 104)) + p1) + 0.00001));\n  return r;\n}\n\nf_bq_pk(V, M, mq, p0, p1, p2, p3) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0;\n  r = 0;\n  t1 = (((2 * 3.141592653589793) * min(p1, (0.45 * peek(V, 89)))) / peek(V, 89));\n  poke(V, t1, 391);\n  t2 = pow(10, (p3 / 40));\n  poke(V, t2, 392);\n  t3 = (sin(peek(V, 391)) / (2 * p2));\n  poke(V, t3, 393);\n  t4 = cos(peek(V, 391));\n  poke(V, t4, 394);\n  t5 = (1 + (peek(V, 393) / peek(V, 392)));\n  poke(V, t5, 395);\n  t6 = trunc(p0 + 0.00001);\n  t7 = ((1 + (peek(V, 393) * peek(V, 392))) / peek(V, 395));\n  poke(M, t7, t6);\n  t8 = trunc(p0 + 1 + 0.00001);\n  t9 = (((-2) * peek(V, 394)) / peek(V, 395));\n  poke(M, t9, t8);\n  t10 = trunc(p0 + 2 + 0.00001);\n  t11 = ((1 - (peek(V, 393) * peek(V, 392))) / peek(V, 395));\n  poke(M, t11, t10);\n  t12 = trunc(p0 + 3 + 0.00001);\n  t13 = (((-2) * peek(V, 394)) / peek(V, 395));\n  poke(M, t13, t12);\n  t14 = trunc(p0 + 4 + 0.00001);\n  t15 = ((1 - (peek(V, 393) / peek(V, 392))) / peek(V, 395));\n  poke(M, t15, t14);\n  r = t15;\n  return r;\n}\n\nf_bq_hp(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0;\n  r = 0;\n  t1 = (((2 * 3.141592653589793) * min(p1, (0.45 * peek(V, 89)))) / peek(V, 89));\n  poke(V, t1, 396);\n  t2 = (sin(peek(V, 396)) / (2 * p2));\n  poke(V, t2, 397);\n  t3 = cos(peek(V, 396));\n  poke(V, t3, 398);\n  t4 = (1 + peek(V, 397));\n  poke(V, t4, 399);\n  t5 = trunc(p0 + 0.00001);\n  t6 = (((1 + peek(V, 398)) / 2) / peek(V, 399));\n  poke(M, t6, t5);\n  t7 = trunc(p0 + 1 + 0.00001);\n  t8 = ((-(1 + peek(V, 398))) / peek(V, 399));\n  poke(M, t8, t7);\n  t9 = trunc(p0 + 2 + 0.00001);\n  t10 = (((1 + peek(V, 398)) / 2) / peek(V, 399));\n  poke(M, t10, t9);\n  t11 = trunc(p0 + 3 + 0.00001);\n  t12 = (((-2) * peek(V, 398)) / peek(V, 399));\n  poke(M, t12, t11);\n  t13 = trunc(p0 + 4 + 0.00001);\n  t14 = ((1 - peek(V, 397)) / peek(V, 399));\n  poke(M, t14, t13);\n  r = t14;\n  return r;\n}\n\nf_bq_lp(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0;\n  r = 0;\n  t1 = (((2 * 3.141592653589793) * min(p1, (0.45 * peek(V, 89)))) / peek(V, 89));\n  poke(V, t1, 400);\n  t2 = (sin(peek(V, 400)) / (2 * p2));\n  poke(V, t2, 401);\n  t3 = cos(peek(V, 400));\n  poke(V, t3, 402);\n  t4 = (1 + peek(V, 401));\n  poke(V, t4, 403);\n  t5 = trunc(p0 + 0.00001);\n  t6 = (((1 - peek(V, 402)) / 2) / peek(V, 403));\n  poke(M, t6, t5);\n  t7 = trunc(p0 + 1 + 0.00001);\n  t8 = ((1 - peek(V, 402)) / peek(V, 403));\n  poke(M, t8, t7);\n  t9 = trunc(p0 + 2 + 0.00001);\n  t10 = (((1 - peek(V, 402)) / 2) / peek(V, 403));\n  poke(M, t10, t9);\n  t11 = trunc(p0 + 3 + 0.00001);\n  t12 = (((-2) * peek(V, 402)) / peek(V, 403));\n  poke(M, t12, t11);\n  t13 = trunc(p0 + 4 + 0.00001);\n  t14 = ((1 - peek(V, 401)) / peek(V, 403));\n  poke(M, t14, t13);\n  r = t14;\n  return r;\n}\n\nf_setup_coupler(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0;\n  r = 0;\n  t1 = peek(V, 120);\n  poke(V, t1, 390);\n  if ((abs((abs(peek(V, 352) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t2 = f_bq_pk(V, M, mq, peek(V, 390), 2500, 1.2, 6);\n    t3 = f_bq_hp(V, M, mq, (peek(V, 390) + 5), 90, 0.7);\n    r = t3;\n  }\n  else {\n    if ((abs((abs(peek(V, 352) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t4 = f_bq_pk(V, M, mq, peek(V, 390), 450, 1, 6);\n      t5 = f_bq_lp(V, M, mq, (peek(V, 390) + 5), 7000, 0.7);\n      r = t5;\n    }\n    else {\n      if ((abs((abs(peek(V, 352) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t6 = f_bq_pk(V, M, mq, peek(V, 390), (800 / sqrt(abs(peek(V, 359)))), 2, 8);\n        t7 = f_bq_lp(V, M, mq, (peek(V, 390) + 5), 9000, 0.7);\n        r = t7;\n      }\n      else {\n        t8 = f_bq_pk(V, M, mq, peek(V, 390), 1800, 0.9, 3);\n        t9 = f_bq_hp(V, M, mq, (peek(V, 390) + 5), 200, 0.7);\n        r = t9;\n      }\n    }\n  }\n  return r;\n}\n\nf_age_eta(V, M, mq, p0) {\n  r = 0;\n  r = (1 + ((peek(V, 289) * peek(V, 289)) * (peek(V, 277) + (peek(V, 278) * max(0, (p0 / 2000))))));\n  return r;\n}\n\nf_body_mode(V, M, mq, p0, p1, p2, p3, p4) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0;\n  r = 0;\n  if ((abs((((abs((((abs((p0 > 20 ? 1 : 0)) >= 0.00001) && (abs((p0 < (0.45 * peek(V, 89)) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((peek(V, 259) < peek(V, 116) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t1 = (peek(V, 114) + (peek(V, 259) * peek(V, 115)));\n    poke(V, t1, 409);\n    t2 = exp((((-3.141592653589793) * p0) / (p1 * peek(V, 89))));\n    poke(V, t2, 410);\n    t3 = (((2 * 3.141592653589793) * p0) / peek(V, 89));\n    poke(V, t3, 411);\n    t4 = trunc(peek(V, 409) + 0.00001);\n    t5 = ((2 * peek(V, 410)) * cos(peek(V, 411)));\n    poke(M, t5, t4);\n    t6 = trunc(peek(V, 409) + 1 + 0.00001);\n    t7 = (peek(V, 410) * peek(V, 410));\n    poke(M, t7, t6);\n    t8 = trunc(peek(V, 409) + 4 + 0.00001);\n    t9 = ((1 - peek(V, 410)) * p2);\n    poke(M, t9, t8);\n    t10 = trunc(peek(V, 409) + 5 + 0.00001);\n    t11 = p3;\n    poke(M, t11, t10);\n    t12 = trunc(peek(V, 409) + 6 + 0.00001);\n    t13 = p4;\n    poke(M, t13, t12);\n    t14 = (peek(V, 259) + 1);\n    poke(V, t14, 259);\n    r = t14;\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_setup_body(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0;\n  r = 0;\n  poke(V, 0, 259);\n  t1 = peek(V, 114);\n  t2 = min(trunc((peek(V, 116) * peek(V, 115))), 8388608);\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    poke(M, 0, trunc(t1 + t3 + 0.00001));\n  }\n  t4 = f_mat(V, M, mq, peek(V, 351), peek(V, 234));\n  t5 = (t4 * pow(10, 9));\n  t6 = f_mat(V, M, mq, peek(V, 351), peek(V, 235));\n  t7 = max(0.35, min(2.5, sqrt(abs(((t5 / t6) / ((11 * pow(10, 9)) / 440))))));\n  poke(V, t7, 404);\n  t8 = f_mat(V, M, mq, peek(V, 351), peek(V, 236));\n  poke(V, t8, 405);\n  if ((abs((abs(peek(V, 350) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 406);\n    t9 = min(1048576, trunc(12));\n    r = 0;\n    for (t10 = 0; t10 < t9; t10 += 1) {\n      t11 = ((abs((abs(peek(V, 406) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 98 : ((abs((abs(peek(V, 406) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 204 : ((abs((abs(peek(V, 406) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 226 : ((abs((abs(peek(V, 406) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 381 : ((abs((abs(peek(V, 406) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 437 : ((abs((abs(peek(V, 406) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? 552 : ((abs((abs(peek(V, 406) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? 650 : ((abs((abs(peek(V, 406) - 7) < 0.00001 ? 1 : 0)) >= 0.00001) ? 780 : ((abs((abs(peek(V, 406) - 8) < 0.00001 ? 1 : 0)) >= 0.00001) ? 920 : ((abs((abs(peek(V, 406) - 9) < 0.00001 ? 1 : 0)) >= 0.00001) ? 1100 : ((abs((abs(peek(V, 406) - 10) < 0.00001 ? 1 : 0)) >= 0.00001) ? 1450 : 2000)))))))))));\n      poke(V, t11, 407);\n      t12 = (((abs((abs(peek(V, 406) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? peek(V, 407) : (peek(V, 407) * peek(V, 404))) / peek(V, 359));\n      poke(V, t12, 407);\n      if ((abs((abs(peek(V, 406) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t13 = (20 / (1 + peek(V, 289)));\n      }\n      else {\n        t14 = f_mat(V, M, mq, peek(V, 351), peek(V, 236));\n        t15 = (peek(V, 407) / 1000);\n        t16 = f_mat(V, M, mq, peek(V, 351), peek(V, 237));\n        t17 = (t14 * pow(t15, t16));\n        t18 = f_age_eta(V, M, mq, peek(V, 407));\n        t13 = (1 / ((t17 * t18) + 0.018));\n      }\n      poke(V, t13, 408);\n      t19 = f_body_mode(V, M, mq, peek(V, 407), peek(V, 408), (1 / sqrt(abs((1 + (0.5 * peek(V, 406)))))), sin(((peek(V, 406) * 2.1) + 0.4)), cos(((peek(V, 406) * 1.3) + 0.9)));\n      t20 = (peek(V, 406) + 1);\n      poke(V, t20, 406);\n      r = t20;\n    }\n  }\n  else {\n    if ((abs((abs(peek(V, 350) - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t21 = f_body_mode(V, M, mq, (140 / peek(V, 359)), 14, 1.4, 1, 1);\n      t22 = f_body_mode(V, M, mq, (640 / peek(V, 359)), 22, 0.6, 0.8, (-0.5));\n      t23 = f_body_mode(V, M, mq, (1060 / peek(V, 359)), 25, 0.45, (-0.4), 0.8);\n      t24 = f_body_mode(V, M, mq, (1480 / peek(V, 359)), 25, 0.35, 0.6, 0.6);\n      poke(V, 2, 406);\n      t25 = min(1048576, trunc(6));\n      r = 0;\n      for (t26 = 0; t26 < t25; t26 += 1) {\n        t27 = (((((520 * peek(V, 404)) * peek(V, 406)) * ((peek(V, 406) * peek(V, 406)) - 1)) / sqrt(abs(((peek(V, 406) * peek(V, 406)) + 1)))) / (3 * peek(V, 359)));\n        poke(V, t27, 407);\n        t28 = peek(V, 405);\n        t29 = (peek(V, 407) / 1000);\n        t30 = f_mat(V, M, mq, peek(V, 351), peek(V, 237));\n        t31 = (t28 * pow(t29, t30));\n        t32 = f_age_eta(V, M, mq, peek(V, 407));\n        t33 = (1 / ((t31 * t32) + 0.004));\n        poke(V, t33, 408);\n        t34 = f_body_mode(V, M, mq, peek(V, 407), peek(V, 408), (0.35 / sqrt(abs(peek(V, 406)))), cos((peek(V, 406) * 0.5)), sin((peek(V, 406) * 2.2)));\n        t35 = (peek(V, 406) + 1);\n        poke(V, t35, 406);\n        r = t35;\n      }\n    }\n    else {\n      if ((abs((abs(peek(V, 350) - 4) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        poke(V, 0, 406);\n        t36 = min(1048576, trunc(16));\n        r = 0;\n        for (t37 = 0; t37 < t36; t37 += 1) {\n          t38 = ((((280 * peek(V, 404)) * peek(M, trunc(peek(V, 113) + (peek(V, 406) * 3) + 0.00001))) / peek(M, trunc(peek(V, 113) + 0.00001))) / peek(V, 359));\n          poke(V, t38, 407);\n          t39 = peek(V, 405);\n          t40 = (peek(V, 407) / 1000);\n          t41 = f_mat(V, M, mq, peek(V, 351), peek(V, 237));\n          t42 = (t39 * pow(t40, t41));\n          t43 = f_age_eta(V, M, mq, peek(V, 407));\n          t44 = (1 / ((t42 * t43) + 0.003));\n          poke(V, t44, 408);\n          t45 = f_body_mode(V, M, mq, peek(V, 407), peek(V, 408), (0.9 / sqrt(abs((1 + (0.3 * peek(V, 406)))))), sin((peek(M, trunc(peek(V, 113) + ((peek(V, 406) * 3) + 1) + 0.00001)) * 2.2)), cos((peek(M, trunc(peek(V, 113) + ((peek(V, 406) * 3) + 2) + 0.00001)) * 1.7)));\n          t46 = (peek(V, 406) + 1);\n          poke(V, t46, 406);\n          r = t46;\n        }\n      }\n      else {\n        r = 0;\n      }\n    }\n  }\n  return r;\n}\n\nf_bq_off(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0;\n  r = 0;\n  t1 = trunc(p0 + 0.00001);\n  poke(M, 1, t1);\n  t2 = trunc(p0 + 1 + 0.00001);\n  t3 = trunc(p0 + 2 + 0.00001);\n  t4 = trunc(p0 + 3 + 0.00001);\n  t5 = trunc(p0 + 4 + 0.00001);\n  poke(M, 0, t5);\n  poke(M, 0, t4);\n  poke(M, 0, t3);\n  poke(M, 0, t2);\n  r = 0;\n  return r;\n}\n\nf_setup_radiator(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0;\n  r = 0;\n  t1 = (peek(V, 120) + 10);\n  poke(V, t1, 412);\n  if ((abs((abs(peek(V, 353) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t2 = f_bq_hp(V, M, mq, peek(V, 412), 180, 0.6);\n    t3 = f_bq_pk(V, M, mq, (peek(V, 412) + 5), 1500, 0.8, 4);\n    t4 = f_bq_off(V, M, mq, (peek(V, 412) + 10));\n  }\n  else {\n    if ((abs((abs(peek(V, 353) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t5 = f_bq_pk(V, M, mq, peek(V, 412), 250, 0.9, 3);\n      t6 = f_bq_lp(V, M, mq, (peek(V, 412) + 5), 7500, 0.7);\n      t7 = f_bq_off(V, M, mq, (peek(V, 412) + 10));\n    }\n    else {\n      if ((abs((abs(peek(V, 353) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t8 = f_bq_hp(V, M, mq, peek(V, 412), 120, 0.7);\n        t9 = f_bq_pk(V, M, mq, (peek(V, 412) + 5), 2200, 1.5, 6);\n        t10 = f_bq_lp(V, M, mq, (peek(V, 412) + 10), 9000, 0.7);\n      }\n      else {\n        t11 = f_bq_hp(V, M, mq, peek(V, 412), 90, 0.8);\n        t12 = f_bq_lp(V, M, mq, (peek(V, 412) + 5), 5000, 0.9);\n        t13 = f_bq_pk(V, M, mq, (peek(V, 412) + 10), 2800, 3, 4);\n      }\n    }\n  }\n  t14 = peek(V, 117);\n  t15 = min(trunc((peek(V, 118) * 8)), 8388608);\n  for (t16 = 0; t16 < t15; t16 += 1) {\n    poke(M, 0, trunc(t14 + t16 + 0.00001));\n  }\n  poke(V, 0, 413);\n  t17 = min(1048576, trunc(peek(V, 118)));\n  for (t18 = 0; t18 < t17; t18 += 1) {\n    t19 = (peek(V, 117) + (peek(V, 413) * 8));\n    poke(V, t19, 414);\n    t20 = (((170 / peek(V, 359)) * peek(M, trunc(peek(V, 110) + (peek(V, 413) * 2) + 0.00001))) / 2.4048);\n    poke(V, t20, 415);\n    t21 = exp(((-6.9078) / (0.25 * peek(V, 89))));\n    poke(V, t21, 416);\n    t22 = (((2 * 3.141592653589793) * min(peek(V, 415), (0.45 * peek(V, 89)))) / peek(V, 89));\n    poke(V, t22, 417);\n    t23 = trunc(peek(V, 414) + 0.00001);\n    t24 = ((2 * peek(V, 416)) * cos(peek(V, 417)));\n    poke(M, t24, t23);\n    t25 = trunc(peek(V, 414) + 1 + 0.00001);\n    t26 = (peek(V, 416) * peek(V, 416));\n    poke(M, t26, t25);\n    t27 = trunc(peek(V, 414) + 4 + 0.00001);\n    t28 = (((1 - peek(V, 416)) * 0.8) / sqrt(abs((1 + peek(V, 413)))));\n    poke(M, t28, t27);\n    t29 = trunc(peek(V, 414) + 5 + 0.00001);\n    t30 = cos((peek(V, 413) * 1.1));\n    poke(M, t30, t29);\n    t31 = trunc(peek(V, 414) + 6 + 0.00001);\n    t32 = sin(((peek(V, 413) * 1.1) + 0.6));\n    poke(M, t32, t31);\n    t33 = (peek(V, 413) + 1);\n    poke(V, t33, 413);\n  }\n  poke(V, 0, 413);\n  t34 = min(1048576, trunc(8));\n  r = 0;\n  for (t35 = 0; t35 < t34; t35 += 1) {\n    t36 = trunc(peek(V, 260) + peek(V, 413) + 0.00001);\n    t37 = floor(min((peek(V, 127) - 2), (((((abs((abs(peek(V, 413) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 3.1 : ((abs((abs(peek(V, 413) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 5.3 : ((abs((abs(peek(V, 413) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 7.9 : ((abs((abs(peek(V, 413) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 11.3 : ((abs((abs(peek(V, 413) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 3.7 : ((abs((abs(peek(V, 413) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? 5.9 : ((abs((abs(peek(V, 413) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? 8.3 : 12.1))))))) * 0.001) * peek(V, 89)) * peek(V, 359))));\n    poke(M, t37, t36);\n    t38 = (peek(V, 413) + 1);\n    poke(V, t38, 413);\n    r = t38;\n  }\n  return r;\n}\n\nf_release_t60(V, M, mq) {\n  r = 0;\n  r = (((abs((abs(peek(V, 356) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.12 : ((abs((abs(peek(V, 356) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.4 : ((abs((abs(peek(V, 356) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.08 : ((abs((abs(peek(V, 356) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.3 : 0.2)))) * ((abs((abs(peek(V, 357) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? (1 + (19 * peek(V, 331))) : 1));\n  return r;\n}\n\nf_op_fit2(V, M, mq, p0, p1, p2, p3) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0;\n  r = 0;\n  t1 = min(p0, 0.9999995);\n  p0 = t1;\n  t2 = min(p2, p0);\n  p2 = t2;\n  t3 = pow((p2 / p0), 2);\n  poke(V, t3, 425);\n  if ((abs((peek(V, 425) > 0.999999 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 426);\n    t4 = p0;\n    poke(V, t4, 427);\n    r = t4;\n  }\n  else {\n    t5 = cos(p1);\n    poke(V, t5, 428);\n    t6 = cos(p3);\n    poke(V, t6, 429);\n    t7 = (1 - peek(V, 425));\n    poke(V, t7, 430);\n    t8 = (peek(V, 428) - (peek(V, 425) * peek(V, 429)));\n    poke(V, t8, 431);\n    t9 = max(0, ((peek(V, 431) * peek(V, 431)) - (peek(V, 430) * peek(V, 430))));\n    poke(V, t9, 432);\n    t10 = max(0, min(0.95, ((peek(V, 431) - sqrt(abs(peek(V, 432)))) / peek(V, 430))));\n    poke(V, t10, 426);\n    t11 = (p0 * sqrt(abs(((1 - ((2 * peek(V, 426)) * peek(V, 428))) + (peek(V, 426) * peek(V, 426))))));\n    poke(V, t11, 427);\n    t12 = min(peek(V, 427), (0.9999995 * (1 - peek(V, 426))));\n    poke(V, t12, 427);\n    r = t12;\n  }\n  return r;\n}\n\nf_wg_loss(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0;\n  r = 0;\n  t1 = pow(10, (((-3) * peek(M, trunc(p0 + peek(V, 199) + 0.00001))) / max(0.002, p1)));\n  poke(V, t1, 423);\n  t2 = pow(10, (((-3) * peek(M, trunc(p0 + peek(V, 200) + 0.00001))) / max(0.002, p2)));\n  poke(V, t2, 424);\n  t3 = f_op_fit2(V, M, mq, peek(V, 423), (((2 * 3.141592653589793) * peek(M, trunc(p0 + peek(V, 187) + 0.00001))) / peek(V, 89)), peek(V, 424), (((2 * 3.141592653589793) * peek(M, trunc(p0 + peek(V, 198) + 0.00001))) / peek(V, 89)));\n  t4 = trunc(p0 + peek(V, 155) + 0.00001);\n  t5 = peek(V, 427);\n  poke(M, t5, t4);\n  t6 = trunc(p0 + peek(V, 156) + 0.00001);\n  t7 = peek(V, 426);\n  poke(M, t7, t6);\n  r = t7;\n  return r;\n}\n\nf_bands_release(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0;\n  r = 0;\n  t1 = (peek(M, trunc(p0 + peek(V, 202) + 0.00001)) + peek(V, 129));\n  poke(V, t1, 433);\n  t2 = min(1048576, trunc(peek(M, trunc(p0 + peek(V, 219) + 0.00001))));\n  r = 0;\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    t4 = pow(10, ((-3) / (peek(M, trunc(peek(V, 433) + 14 + 0.00001)) * ((abs((peek(M, trunc(peek(V, 433) + 14 + 0.00001)) > (4 * peek(M, trunc(p0 + peek(V, 187) + 0.00001))) ? 1 : 0)) >= 0.00001) ? (0.6 * p1) : p1))));\n    poke(V, t4, 434);\n    t5 = trunc(peek(V, 433) + 4 + 0.00001);\n    t6 = min(peek(M, trunc(peek(V, 433) + 4 + 0.00001)), peek(V, 434));\n    poke(M, t6, t5);\n    t7 = peek(V, 227);\n    t8 = (peek(V, 433) + t7);\n    poke(V, t8, 433);\n    r = t8;\n  }\n  return r;\n}\n\nf_modal_release(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0;\n  r = 0;\n  t1 = (p0 + peek(V, 100));\n  poke(V, t1, 435);\n  t2 = min(1048576, trunc(peek(M, trunc(p0 + peek(V, 177) + 0.00001))));\n  r = 0;\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    t4 = sqrt(abs(peek(M, trunc(peek(V, 435) + 1 + 0.00001))));\n    poke(V, t4, 436);\n    t5 = ((abs((peek(M, trunc(peek(V, 435) + 7 + 0.00001)) > (4 * peek(M, trunc(p0 + peek(V, 187) + 0.00001))) ? 1 : 0)) >= 0.00001) ? (0.6 * p1) : p1);\n    poke(V, t5, 437);\n    t6 = exp(((-6.907755) / (max(0.003, peek(V, 437)) * peek(V, 89))));\n    poke(V, t6, 438);\n    if ((abs((peek(V, 438) < peek(V, 436) ? 1 : 0)) >= 0.00001)) {\n      t7 = trunc(peek(V, 435) + 0.00001);\n      t8 = (peek(V, 438) / peek(V, 436));\n      t9 = (peek(M, t7) * t8);\n      poke(M, t9, t7);\n      t10 = trunc(peek(V, 435) + 1 + 0.00001);\n      t11 = (peek(V, 438) * peek(V, 438));\n      poke(M, t11, t10);\n    }\n    t12 = peek(V, 101);\n    t13 = (peek(V, 435) + t12);\n    poke(V, t13, 435);\n    r = t13;\n  }\n  return r;\n}\n\nf_voice_release(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0;\n  r = 0;\n  t1 = trunc(p0 + peek(V, 142) + 0.00001);\n  poke(M, 0, t1);\n  t2 = f_release_t60(V, M, mq);\n  poke(V, t2, 422);\n  if ((abs(peek(M, trunc(p0 + peek(V, 188) + 0.00001))) >= 0.00001)) {\n    t3 = f_wg_loss(V, M, mq, p0, min(peek(M, trunc(p0 + peek(V, 196) + 0.00001)), peek(V, 422)), min(peek(M, trunc(p0 + peek(V, 197) + 0.00001)), (0.6 * peek(V, 422))));\n    r = t3;\n  }\n  else {\n    if ((abs(peek(M, trunc(p0 + peek(V, 218) + 0.00001))) >= 0.00001)) {\n      t4 = f_bands_release(V, M, mq, p0, peek(V, 422));\n      r = t4;\n    }\n    else {\n      t5 = f_modal_release(V, M, mq, p0, peek(V, 422));\n      r = t5;\n    }\n  }\n  return r;\n}\n\nf_release_all(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0;\n  r = 0;\n  poke(V, 0, 420);\n  t1 = min(1048576, trunc(peek(V, 99)));\n  for (t2 = 0; t2 < t1; t2 += 1) {\n    t3 = (peek(V, 97) + (peek(V, 420) * peek(V, 98)));\n    poke(V, t3, 421);\n    if ((abs((((abs(peek(M, trunc(peek(V, 421) + peek(V, 131) + 0.00001))) >= 0.00001) && (abs((((abs(peek(M, trunc(peek(V, 421) + peek(V, 134) + 0.00001))) >= 0.00001) || (abs(peek(M, trunc(peek(V, 421) + peek(V, 135) + 0.00001))) >= 0.00001)) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t4 = trunc(peek(V, 421) + peek(V, 134) + 0.00001);\n      poke(M, 0, t4);\n      t5 = trunc(peek(V, 421) + peek(V, 135) + 0.00001);\n      poke(M, 0, t5);\n      t6 = f_voice_release(V, M, mq, peek(V, 421));\n    }\n    t7 = (peek(V, 420) + 1);\n    poke(V, t7, 420);\n  }\n  poke(V, 0, 337);\n  r = 0;\n  return r;\n}\n\nf_update_globals(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0;\n  r = 0;\n  t1 = eel_bor(peek(V, 0), 0);\n  poke(V, t1, 346);\n  t2 = eel_bor(peek(V, 1), 0);\n  poke(V, t2, 347);\n  t3 = eel_bor(peek(V, 2), 0);\n  poke(V, t3, 348);\n  t4 = eel_bor(peek(V, 3), 0);\n  poke(V, t4, 349);\n  t5 = eel_bor(peek(V, 4), 0);\n  poke(V, t5, 350);\n  t6 = eel_bor(peek(V, 5), 0);\n  poke(V, t6, 351);\n  t7 = eel_bor(peek(V, 6), 0);\n  poke(V, t7, 352);\n  t8 = eel_bor(peek(V, 7), 0);\n  poke(V, t8, 353);\n  t9 = eel_bor(peek(V, 8), 0);\n  poke(V, t9, 354);\n  t10 = eel_bor(peek(V, 9), 0);\n  poke(V, t10, 355);\n  t11 = eel_bor(peek(V, 10), 0);\n  poke(V, t11, 356);\n  t12 = eel_bor(peek(V, 11), 0);\n  poke(V, t12, 357);\n  t13 = (peek(V, 12) / 100);\n  poke(V, t13, 358);\n  t14 = (peek(V, 13) / 100);\n  poke(V, t14, 359);\n  t15 = peek(V, 14);\n  poke(V, t15, 360);\n  t16 = (peek(V, 15) / 100);\n  poke(V, t16, 361);\n  t17 = (peek(V, 16) / 100);\n  poke(V, t17, 362);\n  t18 = (peek(V, 17) / 100);\n  poke(V, t18, 363);\n  t19 = eel_bor(peek(V, 18), 0);\n  poke(V, t19, 364);\n  t20 = peek(V, 19);\n  poke(V, t20, 365);\n  t21 = (peek(V, 20) / 100);\n  poke(V, t21, 366);\n  t22 = pow(10, (peek(V, 21) / 20));\n  poke(V, t22, 367);\n  t23 = f_energy_params(V, M, mq, peek(V, 346));\n  t24 = (peek(V, 22) / 100);\n  poke(V, t24, 289);\n  t25 = f_blown_now(V, M, mq);\n  t26 = ((abs(t25) >= 0.00001) ? 1 : pow(10, ((peek(V, 280) * peek(V, 289)) / 20)));\n  poke(V, t26, 290);\n  t27 = f_mat(V, M, mq, peek(V, 349), peek(V, 248));\n  t28 = max(t27, (peek(V, 287) * pow(peek(V, 289), 1.5)));\n  poke(V, t28, 378);\n  t29 = f_mat(V, M, mq, peek(V, 349), peek(V, 247));\n  t30 = max(t29, ((peek(V, 288) * peek(V, 289)) * peek(V, 289)));\n  poke(V, t30, 379);\n  t31 = (((abs((((abs((abs(peek(V, 347) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 347) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 347) - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0);\n  poke(V, t31, 380);\n  t32 = ((abs((((abs((abs(peek(V, 352) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) && (abs((((abs((abs(peek(V, 347) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 347) - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? 6 : peek(V, 347));\n  poke(V, t32, 381);\n  t33 = ((abs((abs(peek(V, 354) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 7 : 2);\n  poke(V, t33, 382);\n  t34 = pow(2, (peek(V, 360) / 50));\n  poke(V, t34, 383);\n  t35 = ((abs((abs(peek(V, 352) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.9 : ((abs((abs(peek(V, 352) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.75 : 1));\n  poke(V, t35, 384);\n  t36 = (1 - exp(((-1) / (max(0.0005, peek(V, 369)) * peek(V, 89)))));\n  poke(V, t36, 385);\n  t37 = (1 - exp(((-1) / (max(0.002, peek(V, 370)) * peek(V, 89)))));\n  poke(V, t37, 386);\n  t38 = ((abs((abs(peek(V, 354) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? (1 - exp((((-16) * 3) / ((max(5, peek(V, 365)) * 0.001) * peek(V, 89))))) : 1);\n  poke(V, t38, 387);\n  t39 = exp(((-16) / (0.09 * peek(V, 89))));\n  poke(V, t39, 388);\n  t40 = (1 - exp(((((-2) * 3.141592653589793) * 900) / peek(V, 89))));\n  poke(V, t40, 389);\n  t41 = f_setup_coupler(V, M, mq);\n  t42 = f_setup_body(V, M, mq);\n  t43 = f_setup_radiator(V, M, mq);\n  t44 = pow(10, (((peek(M, trunc(peek(V, 265) + peek(V, 350) + 0.00001)) + peek(M, trunc(peek(V, 265) + (5 + peek(V, 352)) + 0.00001))) + peek(M, trunc(peek(V, 265) + (9 + peek(V, 353)) + 0.00001))) / 20));\n  poke(V, t44, 263);\n  poke(V, 1, 418);\n  if ((abs((abs(peek(V, 364) - peek(V, 419)) < 0.00001 ? 0 : 1)) >= 0.00001)) {\n    t45 = f_release_all(V, M, mq);\n    t46 = peek(V, 364);\n    poke(V, t46, 419);\n    r = t46;\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_pdef(V, M, mq, p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0;\n  r = 0;\n  t1 = (peek(V, 452) + (p0 * peek(V, 453)));\n  poke(V, t1, 455);\n  t2 = trunc(peek(V, 455) + 0.00001);\n  t3 = p1;\n  poke(M, t3, t2);\n  t4 = trunc(peek(V, 455) + 1 + 0.00001);\n  t5 = p2;\n  poke(M, t5, t4);\n  t6 = trunc(peek(V, 455) + 2 + 0.00001);\n  t7 = p3;\n  poke(M, t7, t6);\n  t8 = trunc(peek(V, 455) + 3 + 0.00001);\n  t9 = p4;\n  poke(M, t9, t8);\n  t10 = trunc(peek(V, 455) + 4 + 0.00001);\n  t11 = p5;\n  poke(M, t11, t10);\n  t12 = trunc(peek(V, 455) + 5 + 0.00001);\n  t13 = p6;\n  poke(M, t13, t12);\n  t14 = trunc(peek(V, 455) + 6 + 0.00001);\n  t15 = p7;\n  poke(M, t15, t14);\n  t16 = trunc(peek(V, 455) + 7 + 0.00001);\n  t17 = p8;\n  poke(M, t17, t16);\n  t18 = trunc(peek(V, 455) + 8 + 0.00001);\n  t19 = p9;\n  poke(M, t19, t18);\n  t20 = trunc(peek(V, 455) + 9 + 0.00001);\n  t21 = p10;\n  poke(M, t21, t20);\n  t22 = trunc(peek(V, 455) + 10 + 0.00001);\n  t23 = p11;\n  poke(M, t23, t22);\n  t24 = trunc(peek(V, 455) + 11 + 0.00001);\n  t25 = p12;\n  poke(M, t25, t24);\n  t26 = trunc(peek(V, 455) + 12 + 0.00001);\n  t27 = p13;\n  poke(M, t27, t26);\n  t28 = trunc(peek(V, 455) + 13 + 0.00001);\n  t29 = p14;\n  poke(M, t29, t28);\n  t30 = trunc(peek(V, 455) + 14 + 0.00001);\n  t31 = p15;\n  poke(M, t31, t30);\n  t32 = trunc(peek(V, 455) + 15 + 0.00001);\n  t33 = p16;\n  poke(M, t33, t32);\n  t34 = trunc(peek(V, 455) + 16 + 0.00001);\n  t35 = p17;\n  poke(M, t35, t34);\n  t36 = trunc(peek(V, 455) + 17 + 0.00001);\n  t37 = p18;\n  poke(M, t37, t36);\n  t38 = trunc(peek(V, 455) + 18 + 0.00001);\n  t39 = p19;\n  poke(M, t39, t38);\n  r = t39;\n  return r;\n}\n\nf_hash1(V, M, mq, p0) {\n  t1 = 0;\n  r = 0;\n  t1 = (sin(((p0 * 12.9898) + 78.233)) * 43758.5453);\n  poke(V, t1, 489);\n  r = ((2 * (peek(V, 489) - floor(peek(V, 489)))) - 1);\n  return r;\n}\n\nf_tuning_cents(V, M, mq, p0) {\n  t1 = 0; t2 = 0;\n  r = 0;\n  if ((abs((abs(peek(V, 355) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t1 = f_hash1(V, M, mq, p0);\n    r = (8 * t1);\n  }\n  else {\n    if ((abs((abs(peek(V, 355) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t2 = ((p0 - 69) / 12);\n      poke(V, t2, 490);\n      r = ((2.2 * peek(V, 490)) * abs(peek(V, 490)));\n    }\n    else {\n      r = 0;\n    }\n  }\n  return r;\n}\n\nf_valve_cents(V, M, mq, p0) {\n  t1 = 0;\n  r = 0;\n  t1 = eel_mod((p0 + 2), 12);\n  poke(V, t1, 491);\n  if ((abs((abs(peek(V, 491) - 5) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    r = 12;\n  }\n  else {\n    if ((abs((abs(peek(V, 491) - 6) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      r = 22;\n    }\n    else {\n      if ((abs((abs(peek(V, 491) - 11) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        r = 6;\n      }\n      else {\n        r = 0;\n      }\n    }\n  }\n  return r;\n}\n\nf_age_detune(V, M, mq, p0) {\n  t1 = 0; t2 = 0;\n  r = 0;\n  t1 = (peek(V, 283) * peek(V, 289));\n  t2 = f_hash1(V, M, mq, ((p0 * 7.31) + 3));\n  r = (t1 * t2);\n  return r;\n}\n\nf_note_cents(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0;\n  r = 0;\n  t1 = f_tuning_cents(V, M, mq, p0);\n  if ((abs((abs(peek(V, 354) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t3 = f_valve_cents(V, M, mq, p0);\n    t2 = t3;\n  }\n  else {\n    t2 = 0;\n  }\n  t4 = ((t1 + t2) + ((abs((abs(peek(V, 356) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? (-15) : 0));\n  t5 = f_age_detune(V, M, mq, p0);\n  r = (t4 + t5);\n  return r;\n}\n\nf_start_pulse(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0;\n  r = 0;\n  t1 = f_mat(V, M, mq, peek(V, 349), peek(V, 240));\n  t2 = max(0.05, t1);\n  poke(V, t2, 492);\n  t3 = (((((abs((abs(peek(V, 347) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.0009 : ((abs((abs(peek(V, 347) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.0014 : 0.004)) * peek(V, 374)) * (1.3 - (0.6 * peek(M, trunc(p0 + peek(V, 133) + 0.00001))))) / sqrt(abs(peek(V, 492))));\n  poke(V, t3, 493);\n  if ((abs((abs(peek(V, 356) - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t4 = (peek(V, 493) * 2);\n    poke(V, t4, 493);\n  }\n  t5 = trunc(p0 + peek(V, 146) + 0.00001);\n  t6 = max(3, (min(0.02, peek(V, 493)) * peek(V, 89)));\n  poke(M, t6, t5);\n  t7 = trunc(p0 + peek(V, 144) + 0.00001);\n  poke(M, 0, t7);\n  t8 = trunc(p0 + peek(V, 145) + 0.00001);\n  t9 = p1;\n  poke(M, t9, t8);\n  if ((abs((abs(peek(V, 347) - 4) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t10 = trunc(p0 + peek(V, 206) + 0.00001);\n    t11 = floor((0.002 * peek(V, 89)));\n    poke(M, t11, t10);\n    r = t11;\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_ph1(V, M, mq, p0, p1) {\n  r = 0;\n  r = (p0 - (2 * atan(((p1 * sin(p0)) / (1 + (p1 * cos(p0)))))));\n  return r;\n}\n\nf_gd1(V, M, mq, p0, p1) {\n  r = 0;\n  r = ((1 - (p1 * p1)) / ((1 + ((2 * p1) * cos(p0))) + (p1 * p1)));\n  return r;\n}\n\nf_disp_diff(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0;\n  r = 0;\n  t1 = peek(V, 506);\n  t2 = f_gd1(V, M, mq, peek(V, 507), p0);\n  t3 = f_gd1(V, M, mq, peek(V, 508), p0);\n  r = (t1 * (t2 - t3));\n  return r;\n}\n\nf_disp_solve(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0;\n  r = 0;\n  if ((abs((((abs((peek(V, 506) <= 0 ? 1 : 0)) >= 0.00001) || (abs((p0 <= 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    r = 0;\n  }\n  else {\n    t1 = peek(V, 257);\n    poke(V, t1, 509);\n    poke(V, 0, 510);\n    t2 = f_disp_diff(V, M, mq, peek(V, 509));\n    if ((abs((t2 <= p0 ? 1 : 0)) >= 0.00001)) {\n      r = peek(V, 509);\n    }\n    else {\n      t3 = min(1048576, trunc(40));\n      for (t4 = 0; t4 < t3; t4 += 1) {\n        t5 = (0.5 * (peek(V, 509) + peek(V, 510)));\n        poke(V, t5, 511);\n        t6 = f_disp_diff(V, M, mq, peek(V, 511));\n        if ((abs((t6 > p0 ? 1 : 0)) >= 0.00001)) {\n          t7 = peek(V, 511);\n          poke(V, t7, 509);\n        }\n        else {\n          t8 = peek(V, 511);\n          poke(V, t8, 510);\n        }\n      }\n      r = (0.5 * (peek(V, 509) + peek(V, 510)));\n    }\n  }\n  return r;\n}\n\nf_mat_t60(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0;\n  r = 0;\n  t1 = (peek(V, 103) + (p0 * peek(V, 104)));\n  poke(V, t1, 512);\n  t2 = (peek(M, trunc(peek(V, 512) + 2 + 0.00001)) * pow((max(p1, 20) / 1000), peek(M, trunc(peek(V, 512) + 3 + 0.00001))));\n  t3 = f_age_eta(V, M, mq, p1);\n  t4 = (t2 * t3);\n  poke(V, t4, 513);\n  r = (1 / (((1 + (peek(V, 279) * peek(V, 289))) / peek(M, trunc(peek(V, 512) + 11 + 0.00001))) + ((p1 * peek(V, 513)) / 2.2)));\n  return r;\n}\n\nf_damp_mul(V, M, mq, p0) {\n  r = 0;\n  if ((abs((abs(peek(V, 356) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    r = (1 / (1 + (p0 / 2500)));\n  }\n  else {\n    if ((abs((abs(peek(V, 356) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      r = (1 / (1 + (p0 / 1500)));\n    }\n    else {\n      if ((abs((abs(peek(V, 356) - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        r = (1 / sqrt(abs((1 + pow((p0 / 600), 2)))));\n      }\n      else {\n        if ((abs((abs(peek(V, 356) - 4) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n          r = (1 / (1 + (p0 / 1200)));\n        }\n        else {\n          r = 1;\n        }\n      }\n    }\n  }\n  return r;\n}\n\nf_bright_mul(V, M, mq, p0) {\n  t1 = 0;\n  r = 0;\n  t1 = (log((max(p0, 1) / 500)) / log(8));\n  poke(V, t1, 514);\n  r = pow(peek(V, 383), max(0, min(1, peek(V, 514))));\n  return r;\n}\n\nf_hole_mul(V, M, mq, p0) {\n  t1 = 0;\n  r = 0;\n  if ((abs((abs(peek(V, 354) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t1 = (p0 / max(1500, (2.2 * peek(V, 497))));\n    poke(V, t1, 515);\n    r = max(0.3, (1 / (1 + (peek(V, 515) * peek(V, 515)))));\n  }\n  else {\n    r = 1;\n  }\n  return r;\n}\n\nf_held_t60(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0;\n  r = 0;\n  t1 = f_mat_t60(V, M, mq, p0, p1);\n  t2 = ((t1 * peek(V, 361)) * peek(V, 384));\n  t3 = f_damp_mul(V, M, mq, p1);\n  t4 = (t2 * t3);\n  t5 = f_bright_mul(V, M, mq, p1);\n  t6 = (t4 * t5);\n  t7 = f_hole_mul(V, M, mq, p1);\n  t8 = (t6 * t7);\n  poke(V, t8, 516);\n  if ((abs((abs(peek(V, 356) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t9 = min(peek(V, 516), 0.35);\n    poke(V, t9, 516);\n  }\n  r = peek(V, 516);\n  return r;\n}\n\nf_tube_alpha(V, M, mq, p0, p1) {\n  r = 0;\n  r = ((sqrt(abs((3.141592653589793 * p0))) * peek(V, 233)) / (p1 * peek(V, 228)));\n  return r;\n}\n\nf_wg_setup(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0; t65 = 0; t66 = 0; t67 = 0; t68 = 0; t69 = 0; t70 = 0; t71 = 0; t72 = 0; t73 = 0; t74 = 0; t75 = 0; t76 = 0; t77 = 0; t78 = 0; t79 = 0; t80 = 0; t81 = 0; t82 = 0; t83 = 0; t84 = 0; t85 = 0; t86 = 0; t87 = 0; t88 = 0; t89 = 0; t90 = 0; t91 = 0; t92 = 0; t93 = 0; t94 = 0; t95 = 0; t96 = 0; t97 = 0; t98 = 0; t99 = 0; t100 = 0; t101 = 0; t102 = 0; t103 = 0; t104 = 0; t105 = 0; t106 = 0; t107 = 0; t108 = 0; t109 = 0; t110 = 0; t111 = 0;\n  r = 0;\n  t1 = trunc(p0 + peek(V, 188) + 0.00001);\n  poke(M, 1, t1);\n  t2 = min(5000, (0.4 * peek(V, 89)));\n  poke(V, t2, 498);\n  t3 = trunc(p0 + peek(V, 198) + 0.00001);\n  t4 = peek(V, 498);\n  poke(M, t4, t3);\n  if ((abs((abs(peek(V, 348) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t5 = trunc(p0 + peek(V, 189) + 0.00001);\n    poke(M, 1, t5);\n    t6 = trunc(p0 + peek(V, 158) + 0.00001);\n    poke(M, (-1), t6);\n    t7 = trunc(p0 + peek(V, 190) + 0.00001);\n    poke(M, 2, t7);\n    t8 = trunc(p0 + peek(V, 195) + 0.00001);\n    t9 = peek(V, 362);\n    poke(M, t9, t8);\n    if ((abs((((abs(peek(V, 380)) >= 0.00001) && (abs((abs(peek(V, 381) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t10 = trunc(p0 + peek(V, 189) + 0.00001);\n      poke(M, 0, t10);\n      t11 = trunc(p0 + peek(V, 158) + 0.00001);\n      poke(M, 1, t11);\n      t12 = trunc(p0 + peek(V, 190) + 0.00001);\n      t13 = peek(V, 273);\n      poke(M, t13, t12);\n      t14 = trunc(p0 + peek(V, 203) + 0.00001);\n      poke(M, 1, t14);\n    }\n    if ((abs((((abs(peek(V, 380)) >= 0.00001) && (abs((abs(peek(V, 381) - 6) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t15 = trunc(p0 + peek(V, 189) + 0.00001);\n      poke(M, 0, t15);\n      t16 = trunc(p0 + peek(V, 158) + 0.00001);\n      poke(M, (-1), t16);\n      t17 = trunc(p0 + peek(V, 190) + 0.00001);\n      poke(M, 3, t17);\n      t18 = trunc(p0 + peek(V, 203) + 0.00001);\n      poke(M, 1, t18);\n    }\n    t19 = max(0.04, min(2.2, (0.65 * pow(2, ((-(peek(M, trunc(p0 + peek(V, 132) + 0.00001)) - 52)) / 18)))));\n    poke(V, t19, 499);\n    t20 = f_mat(V, M, mq, peek(V, 349), peek(V, 241));\n    t21 = (0.0008 * t20);\n    poke(V, t21, 500);\n    t22 = (3.141592653589793 * 3.141592653589793);\n    t23 = f_mat(V, M, mq, peek(V, 349), peek(V, 234));\n    t24 = ((((t22 * t23) * pow(10, 9)) * peek(V, 500)) * peek(V, 500));\n    t25 = f_mat(V, M, mq, peek(V, 349), peek(V, 235));\n    t26 = min(0.05, (t24 / ((((64 * t25) * pow(peek(V, 499), 4)) * p1) * p1)));\n    poke(V, t26, 501);\n    t27 = min(peek(V, 498), (0.3 * peek(V, 89)));\n    poke(V, t27, 502);\n    t28 = (peek(V, 502) / p1);\n    poke(V, t28, 503);\n    t29 = min(1048576, trunc(30));\n    for (t30 = 0; t30 < t29; t30 += 1) {\n      t31 = (0.5 * (peek(V, 503) + (peek(V, 502) / (p1 * sqrt(abs((1 + ((peek(V, 501) * peek(V, 503)) * peek(V, 503)))))))));\n      poke(V, t31, 503);\n    }\n    t32 = max(peek(V, 503), 2);\n    poke(V, t32, 503);\n    t33 = ((peek(V, 503) * p1) * sqrt(abs((1 + ((peek(V, 501) * peek(V, 503)) * peek(V, 503))))));\n    poke(V, t33, 498);\n    t34 = trunc(p0 + peek(V, 198) + 0.00001);\n    t35 = peek(V, 498);\n    poke(M, t35, t34);\n    t36 = (sqrt(abs((1 + peek(V, 501)))) / (p1 * (1 + (2 * peek(V, 501)))));\n    poke(V, t36, 504);\n    t37 = (sqrt(abs((1 + ((peek(V, 501) * peek(V, 503)) * peek(V, 503))))) / (p1 * (1 + (((2 * peek(V, 501)) * peek(V, 503)) * peek(V, 503)))));\n    poke(V, t37, 505);\n    t38 = trunc(p0 + peek(V, 199) + 0.00001);\n    t39 = peek(V, 504);\n    poke(M, t39, t38);\n    t40 = trunc(p0 + peek(V, 200) + 0.00001);\n    t41 = peek(V, 505);\n    poke(M, t41, t40);\n    poke(V, 4, 506);\n    t42 = ((((2 * 3.141592653589793) * p1) * sqrt(abs((1 + peek(V, 501))))) / peek(V, 89));\n    poke(V, t42, 507);\n    t43 = (((2 * 3.141592653589793) * peek(V, 498)) / peek(V, 89));\n    poke(V, t43, 508);\n    poke(V, (-0.9), 257);\n    t44 = 0;\n    while (t44 < 1048576) {\n      t45 = (abs((peek(V, 257) < (-0.02) ? 1 : 0)) >= 0.00001) ? 1 : 0;\n      if (t45 != 0) {\n        t46 = peek(V, 506);\n        t47 = f_ph1(V, M, mq, peek(V, 507), peek(V, 257));\n        t45 = (abs(((t46 * t47) > ((0.4 * 2) * 3.141592653589793) ? 1 : 0)) >= 0.00001) ? 1 : 0;\n      }\n      if (!(abs(t45) >= 0.00001)) {\n        break;\n      }\n      t48 = (peek(V, 257) + 0.02);\n      poke(V, t48, 257);\n      t44 += 1;\n    }\n    t49 = trunc(p0 + peek(V, 159) + 0.00001);\n    t50 = f_disp_solve(V, M, mq, ((peek(V, 504) - peek(V, 505)) * peek(V, 89)));\n    poke(M, t50, t49);\n    poke(V, (-0.9), 257);\n    t51 = trunc(p0 + peek(V, 160) + 0.00001);\n    t52 = ((abs((((abs((((abs((peek(M, trunc(p0 + peek(V, 159) + 0.00001)) < 0 ? 1 : 0)) >= 0.00001) && (abs(((abs((((abs(peek(V, 380)) >= 0.00001) && (abs((abs(peek(V, 381) - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs(((abs(peek(V, 294)) >= 0.00001) ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? 4 : 0);\n    poke(M, t52, t51);\n    t53 = trunc(p0 + peek(V, 196) + 0.00001);\n    t54 = f_held_t60(V, M, mq, peek(V, 349), p1);\n    poke(M, t54, t53);\n    t55 = trunc(p0 + peek(V, 197) + 0.00001);\n    t56 = f_held_t60(V, M, mq, peek(V, 349), peek(V, 498));\n    poke(M, t56, t55);\n  }\n  else {\n    t57 = trunc(p0 + peek(V, 189) + 0.00001);\n    poke(M, 0, t57);\n    if ((abs(peek(V, 380)) >= 0.00001)) {\n      if ((abs((abs(peek(V, 381) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t58 = trunc(p0 + peek(V, 158) + 0.00001);\n        poke(M, (-1), t58);\n        t59 = trunc(p0 + peek(V, 190) + 0.00001);\n        poke(M, 1, t59);\n      }\n      else {\n        if ((abs((abs(peek(V, 381) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n          t60 = trunc(p0 + peek(V, 158) + 0.00001);\n          poke(M, 1, t60);\n          t61 = trunc(p0 + peek(V, 190) + 0.00001);\n          t62 = peek(V, 273);\n          poke(M, t62, t61);\n          t63 = trunc(p0 + peek(V, 203) + 0.00001);\n          poke(M, 1, t63);\n        }\n        else {\n          if ((abs((abs(peek(V, 381) - 6) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n            t64 = trunc(p0 + peek(V, 158) + 0.00001);\n            poke(M, (-1), t64);\n            t65 = trunc(p0 + peek(V, 190) + 0.00001);\n            poke(M, 3, t65);\n            t66 = trunc(p0 + peek(V, 203) + 0.00001);\n            poke(M, 1, t66);\n          }\n          else {\n            t67 = trunc(p0 + peek(V, 158) + 0.00001);\n            t68 = peek(V, 298);\n            poke(M, t68, t67);\n            t69 = trunc(p0 + peek(V, 190) + 0.00001);\n            t70 = peek(V, 299);\n            poke(M, t70, t69);\n          }\n        }\n      }\n    }\n    else {\n      if ((abs((((abs((abs(peek(V, 352) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 350) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t71 = trunc(p0 + peek(V, 158) + 0.00001);\n        poke(M, 1, t71);\n        t72 = trunc(p0 + peek(V, 190) + 0.00001);\n        poke(M, 2, t72);\n      }\n      else {\n        t73 = trunc(p0 + peek(V, 158) + 0.00001);\n        poke(M, (-1), t73);\n        t74 = trunc(p0 + peek(V, 190) + 0.00001);\n        poke(M, 1, t74);\n      }\n    }\n    t75 = f_mat(V, M, mq, peek(V, 349), peek(V, 239));\n    t76 = f_mat(V, M, mq, peek(V, 349), peek(V, 234));\n    t77 = (min(2.2, (t75 * (1 + (0.15 * min(6, (1 / max(t76, 0.0001))))))) * (1 + (peek(V, 281) * peek(V, 289))));\n    poke(V, t77, 517);\n    t78 = max(0.003, min(0.03, (0.007 * pow((262 / p1), 0.3))));\n    poke(V, t78, 518);\n    t79 = (peek(M, trunc(p0 + peek(V, 190) + 0.00001)) / (2 * p1));\n    poke(V, t79, 519);\n    t80 = trunc(p0 + peek(V, 199) + 0.00001);\n    t81 = peek(V, 519);\n    poke(M, t81, t80);\n    t82 = trunc(p0 + peek(V, 200) + 0.00001);\n    t83 = peek(V, 519);\n    poke(M, t83, t82);\n    t84 = (((2 * 3.141592653589793) * peek(V, 518)) / peek(V, 228));\n    poke(V, t84, 520);\n    t85 = (((-peek(V, 228)) * peek(V, 519)) * peek(V, 517));\n    t86 = f_tube_alpha(V, M, mq, p1, peek(V, 518));\n    t87 = (exp((t85 * t86)) * exp(((-0.5) * pow((peek(V, 520) * p1), 2))));\n    poke(V, t87, 521);\n    t88 = (((-peek(V, 228)) * peek(V, 519)) * peek(V, 517));\n    t89 = f_tube_alpha(V, M, mq, peek(V, 498), peek(V, 518));\n    t90 = (exp((t88 * t89)) * exp(((-0.5) * pow((peek(V, 520) * peek(V, 498)), 2))));\n    poke(V, t90, 522);\n    t91 = (((-6.9078) * peek(V, 519)) / log(min(peek(V, 521), 0.999999)));\n    poke(V, t91, 523);\n    t92 = (((-6.9078) * peek(V, 519)) / log(max(0.000001, min(peek(V, 522), 0.999999))));\n    poke(V, t92, 524);\n    t93 = trunc(p0 + peek(V, 196) + 0.00001);\n    t94 = ((peek(V, 523) * peek(V, 361)) * peek(V, 384));\n    t95 = f_damp_mul(V, M, mq, p1);\n    t96 = (t94 * t95);\n    poke(M, t96, t93);\n    t97 = trunc(p0 + peek(V, 197) + 0.00001);\n    t98 = peek(M, trunc(p0 + peek(V, 196) + 0.00001));\n    t99 = ((peek(V, 524) * peek(V, 361)) * peek(V, 384));\n    t100 = f_damp_mul(V, M, mq, peek(V, 498));\n    t101 = (t99 * t100);\n    t102 = f_bright_mul(V, M, mq, peek(V, 498));\n    t103 = (t101 * t102);\n    t104 = f_hole_mul(V, M, mq, peek(V, 498));\n    t105 = min(t98, (t103 * t104));\n    poke(M, t105, t97);\n    if ((abs((abs(peek(V, 356) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t106 = trunc(p0 + peek(V, 196) + 0.00001);\n      t107 = min(peek(M, trunc(p0 + peek(V, 196) + 0.00001)), 0.35);\n      poke(M, t107, t106);\n      t108 = trunc(p0 + peek(V, 197) + 0.00001);\n      t109 = min(peek(M, trunc(p0 + peek(V, 197) + 0.00001)), 0.35);\n      poke(M, t109, t108);\n    }\n  }\n  t110 = f_wg_loss(V, M, mq, p0, peek(M, trunc(p0 + peek(V, 196) + 0.00001)), peek(M, trunc(p0 + peek(V, 197) + 0.00001)));\n  t111 = trunc(p0 + peek(V, 183) + 0.00001);\n  poke(M, 0, t111);\n  r = 0;\n  return r;\n}\n\nf_besj(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0;\n  r = 0;\n  t1 = (0.5 * p1);\n  poke(V, t1, 533);\n  poke(V, 1, 534);\n  poke(V, 1, 535);\n  t2 = min(1048576, trunc(p0));\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    t4 = (peek(V, 533) / peek(V, 535));\n    t5 = (peek(V, 534) * t4);\n    poke(V, t5, 534);\n    t6 = (peek(V, 535) + 1);\n    poke(V, t6, 535);\n  }\n  t7 = peek(V, 534);\n  poke(V, t7, 536);\n  poke(V, 1, 535);\n  t8 = min(1048576, trunc(40));\n  for (t9 = 0; t9 < t8; t9 += 1) {\n    t10 = (((-peek(V, 533)) * peek(V, 533)) / (peek(V, 535) * (peek(V, 535) + p0)));\n    t11 = (peek(V, 534) * t10);\n    poke(V, t11, 534);\n    t12 = peek(V, 534);\n    t13 = (peek(V, 536) + t12);\n    poke(V, t13, 536);\n    t14 = (peek(V, 535) + 1);\n    poke(V, t14, 535);\n  }\n  r = peek(V, 536);\n  return r;\n}\n\nf_mode_put(V, M, mq, p0, p1, p2, p3, p4, p5) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0;\n  r = 0;\n  if ((abs((((abs((p1 < min((0.45 * peek(V, 89)), 18000) ? 1 : 0)) >= 0.00001) && (abs((peek(V, 258) < peek(V, 102) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t1 = ((p0 + peek(V, 100)) + (peek(V, 258) * peek(V, 101)));\n    poke(V, t1, 541);\n    t2 = exp(((-6.907755) / (max(0.003, p4) * peek(V, 89))));\n    poke(V, t2, 542);\n    t3 = min(peek(V, 542), 0.9999995);\n    poke(V, t3, 542);\n    t4 = (((2 * 3.141592653589793) * p1) / peek(V, 89));\n    poke(V, t4, 543);\n    t5 = trunc(peek(V, 541) + 0.00001);\n    t6 = ((2 * peek(V, 542)) * cos(peek(V, 543)));\n    poke(M, t6, t5);\n    t7 = trunc(peek(V, 541) + 1 + 0.00001);\n    t8 = (peek(V, 542) * peek(V, 542));\n    poke(M, t8, t7);\n    t9 = trunc(peek(V, 541) + 2 + 0.00001);\n    poke(M, 0, t9);\n    t10 = trunc(peek(V, 541) + 3 + 0.00001);\n    poke(M, 0, t10);\n    t11 = trunc(peek(V, 541) + 4 + 0.00001);\n    t12 = (p2 / p5);\n    poke(M, t12, t11);\n    t13 = trunc(peek(V, 541) + 5 + 0.00001);\n    t14 = p2;\n    poke(M, t14, t13);\n    t15 = trunc(peek(V, 541) + 6 + 0.00001);\n    t16 = p3;\n    poke(M, t16, t15);\n    t17 = trunc(peek(V, 541) + 7 + 0.00001);\n    t18 = p1;\n    poke(M, t18, t17);\n    t19 = (peek(V, 258) + 1);\n    poke(V, t19, 258);\n    r = t19;\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_modal_mode(V, M, mq, p0, p1, p2, p3, p4, p5) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0;\n  r = 0;\n  t1 = f_held_t60(V, M, mq, peek(V, 349), p1);\n  t2 = (t1 * p5);\n  poke(V, t2, 540);\n  t3 = f_mode_put(V, M, mq, p0, p1, p2, p3, peek(V, 540), p4);\n  t4 = f_mat(V, M, mq, peek(V, 349), peek(V, 238));\n  t5 = (t4 + (peek(V, 282) * peek(V, 289)));\n  poke(V, t5, 544);\n  if ((abs((((abs((peek(V, 544) > 0.004 ? 1 : 0)) >= 0.00001) && (abs(((abs((((abs(peek(V, 380)) >= 0.00001) && (abs((abs(peek(V, 381) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t6 = p0;\n    t7 = p1;\n    t8 = peek(V, 544);\n    t9 = f_hash1(V, M, mq, p1);\n    t10 = f_mode_put(V, M, mq, t6, (t7 * (1 + (t8 * (0.6 + (0.4 * t9))))), (0.6 * p2), (0.6 * p3), (peek(V, 540) * 0.8), p4);\n    r = t10;\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_cosh_(V, M, mq, p0) {\n  r = 0;\n  r = (0.5 * (exp(p0) + exp((-p0))));\n  return r;\n}\n\nf_sinh_(V, M, mq, p0) {\n  r = 0;\n  r = (0.5 * (exp(p0) - exp((-p0))));\n  return r;\n}\n\nf_bar_shape(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0;\n  r = 0;\n  t1 = peek(M, trunc(peek(V, 111) + p0 + 0.00001));\n  poke(V, t1, 545);\n  t2 = (p1 - 0.5);\n  poke(V, t2, 546);\n  if ((abs((abs(eel_band(p0, 1) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t3 = (cos((peek(V, 545) * peek(V, 546))) / cos((0.5 * peek(V, 545))));\n    t4 = f_cosh_(V, M, mq, (peek(V, 545) * peek(V, 546)));\n    t5 = f_cosh_(V, M, mq, (0.5 * peek(V, 545)));\n    r = (t3 + (t4 / t5));\n  }\n  else {\n    t6 = (sin((peek(V, 545) * peek(V, 546))) / sin((0.5 * peek(V, 545))));\n    t7 = f_sinh_(V, M, mq, (peek(V, 545) * peek(V, 546)));\n    t8 = f_sinh_(V, M, mq, (0.5 * peek(V, 545)));\n    r = (t6 + (t7 / t8));\n  }\n  return r;\n}\n\nf_cant_shape(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0;\n  r = 0;\n  t1 = peek(M, trunc(peek(V, 112) + p0 + 0.00001));\n  poke(V, t1, 549);\n  t2 = f_cosh_(V, M, mq, peek(V, 549));\n  t3 = (t2 + cos(peek(V, 549)));\n  t4 = f_sinh_(V, M, mq, peek(V, 549));\n  t5 = (t3 / (t4 + sin(peek(V, 549))));\n  poke(V, t5, 550);\n  t6 = f_cosh_(V, M, mq, (peek(V, 549) * p1));\n  t7 = (t6 - cos((peek(V, 549) * p1)));\n  t8 = peek(V, 550);\n  t9 = f_sinh_(V, M, mq, (peek(V, 549) * p1));\n  r = (t7 - (t8 * (t9 - sin((peek(V, 549) * p1)))));\n  return r;\n}\n\nf_modal_setup(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0; t51 = 0; t52 = 0;\n  r = 0;\n  t1 = trunc(p0 + peek(V, 188) + 0.00001);\n  poke(M, 0, t1);\n  poke(V, 0, 258);\n  t2 = (peek(V, 89) / p1);\n  poke(V, t2, 525);\n  t3 = peek(V, 362);\n  poke(V, t3, 526);\n  if ((abs((abs(peek(V, 348) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t4 = max(0, (0.95 - (1.8 * peek(V, 526))));\n    poke(V, t4, 527);\n    t5 = f_mat(V, M, mq, peek(V, 349), peek(V, 234));\n    t6 = min(0.03, (t5 * 0.0003));\n    poke(V, t6, 528);\n    poke(V, 0, 529);\n    t7 = min(1048576, trunc(16));\n    for (t8 = 0; t8 < t7; t8 += 1) {\n      t9 = peek(M, trunc(peek(V, 110) + (peek(V, 529) * 2) + 0.00001));\n      poke(V, t9, 530);\n      t10 = peek(M, trunc(peek(V, 110) + ((peek(V, 529) * 2) + 1) + 0.00001));\n      poke(V, t10, 531);\n      t11 = ((p1 * (peek(V, 530) / 2.4048)) * sqrt(abs((1 + (peek(V, 528) * pow((peek(V, 530) / 2.4048), 2))))));\n      poke(V, t11, 532);\n      t12 = f_besj(V, M, mq, peek(V, 531), (peek(V, 530) * peek(V, 527)));\n      t13 = ((t12 * ((abs((peek(V, 531) > 0 ? 1 : 0)) >= 0.00001) ? cos((peek(V, 531) * 0.7)) : 1)) * 1.7);\n      poke(V, t13, 537);\n      t14 = f_besj(V, M, mq, peek(V, 531), (peek(V, 530) * 0.35));\n      t15 = (((t14 * cos((peek(V, 531) * 1.9))) * 1.7) + ((abs((abs(peek(V, 531) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.4 : 0));\n      poke(V, t15, 538);\n      t16 = ((abs((abs(peek(V, 529) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.35 : 1);\n      poke(V, t16, 539);\n      t17 = f_modal_mode(V, M, mq, p0, peek(V, 532), peek(V, 537), peek(V, 538), peek(V, 525), peek(V, 539));\n      t18 = (peek(V, 529) + 1);\n      poke(V, t18, 529);\n    }\n  }\n  else {\n    if ((abs((abs(peek(V, 348) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      poke(V, 0, 529);\n      t19 = min(1048576, trunc(8));\n      for (t20 = 0; t20 < t19; t20 += 1) {\n        t21 = (p1 * pow((peek(M, trunc(peek(V, 111) + peek(V, 529) + 0.00001)) / 4.73), 2));\n        poke(V, t21, 532);\n        t22 = f_bar_shape(V, M, mq, peek(V, 529), (0.5 - (0.6 * peek(V, 526))));\n        t23 = (0.5 * t22);\n        poke(V, t23, 537);\n        t24 = f_bar_shape(V, M, mq, peek(V, 529), 0.12);\n        t25 = (0.5 * t24);\n        poke(V, t25, 538);\n        t26 = f_modal_mode(V, M, mq, p0, peek(V, 532), peek(V, 537), peek(V, 538), peek(V, 525), 1);\n        t27 = (peek(V, 529) + 1);\n        poke(V, t27, 529);\n      }\n    }\n    else {\n      if ((abs((abs(peek(V, 348) - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t28 = (0.5 - (0.8 * peek(V, 362)));\n        poke(V, t28, 526);\n        t29 = (0.5 - (0.7 * peek(V, 362)));\n        poke(V, t29, 547);\n        poke(V, 0, 529);\n        t30 = min(1048576, trunc(20));\n        for (t31 = 0; t31 < t30; t31 += 1) {\n          t32 = ((p1 * peek(M, trunc(peek(V, 113) + (peek(V, 529) * 3) + 0.00001))) / peek(M, trunc(peek(V, 113) + 0.00001)));\n          poke(V, t32, 532);\n          t33 = peek(M, trunc(peek(V, 113) + ((peek(V, 529) * 3) + 1) + 0.00001));\n          poke(V, t33, 531);\n          t34 = peek(M, trunc(peek(V, 113) + ((peek(V, 529) * 3) + 2) + 0.00001));\n          poke(V, t34, 530);\n          t35 = (sin(((peek(V, 531) * 3.141592653589793) * peek(V, 526))) * sin(((peek(V, 530) * 3.141592653589793) * peek(V, 547))));\n          poke(V, t35, 537);\n          t36 = (sin(((peek(V, 531) * 3.141592653589793) * 0.77)) * sin(((peek(V, 530) * 3.141592653589793) * 0.31)));\n          poke(V, t36, 538);\n          t37 = f_modal_mode(V, M, mq, p0, peek(V, 532), peek(V, 537), peek(V, 538), peek(V, 525), 1);\n          t38 = (peek(V, 529) + 1);\n          poke(V, t38, 529);\n        }\n      }\n      else {\n        t39 = (1 - peek(V, 526));\n        poke(V, t39, 548);\n        poke(V, 0, 529);\n        t40 = min(1048576, trunc(6));\n        for (t41 = 0; t41 < t40; t41 += 1) {\n          t42 = (p1 * pow((peek(M, trunc(peek(V, 112) + peek(V, 529) + 0.00001)) / 1.8751), 2));\n          poke(V, t42, 532);\n          t43 = f_cant_shape(V, M, mq, peek(V, 529), peek(V, 548));\n          t44 = (0.5 * t43);\n          poke(V, t44, 537);\n          t45 = f_cant_shape(V, M, mq, peek(V, 529), 1);\n          t46 = (0.5 * t45);\n          poke(V, t46, 538);\n          t47 = f_modal_mode(V, M, mq, p0, peek(V, 532), peek(V, 537), peek(V, 538), peek(V, 525), 1);\n          t48 = (peek(V, 529) + 1);\n          poke(V, t48, 529);\n        }\n        t49 = trunc(p0 + peek(V, 213) + 0.00001);\n        t50 = peek(V, 380);\n        poke(M, t50, t49);\n      }\n    }\n  }\n  t51 = trunc(p0 + peek(V, 177) + 0.00001);\n  t52 = peek(V, 258);\n  poke(M, t52, t51);\n  r = t52;\n  return r;\n}\n\nf_band_tune(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0;\n  r = 0;\n  t1 = min(p1, (0.45 * peek(V, 89)));\n  p1 = t1;\n  t2 = trunc(p0 + 3 + 0.00001);\n  t3 = max(2, min((peek(M, trunc(p0 + 1 + 0.00001)) - 3), (peek(V, 89) / p1)));\n  poke(M, t3, t2);\n  t4 = (((2 * 3.141592653589793) * p1) / peek(V, 89));\n  poke(V, t4, 560);\n  t5 = peek(M, trunc(p0 + 15 + 0.00001));\n  poke(V, t5, 561);\n  t6 = trunc(p0 + 6 + 0.00001);\n  t7 = (((-2) * peek(V, 561)) * cos(peek(V, 560)));\n  poke(M, t7, t6);\n  t8 = trunc(p0 + 7 + 0.00001);\n  t9 = (peek(V, 561) * peek(V, 561));\n  poke(M, t9, t8);\n  r = t9;\n  return r;\n}\n\nf_bands_setup(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0;\n  r = 0;\n  t1 = (p0 + peek(V, 100));\n  poke(V, t1, 551);\n  t2 = (peek(M, trunc(p0 + peek(V, 202) + 0.00001)) + peek(V, 129));\n  poke(V, t2, 552);\n  t3 = peek(M, trunc(p0 + peek(V, 202) + 0.00001));\n  poke(V, t3, 553);\n  poke(V, 0, 554);\n  poke(V, 0, 555);\n  t4 = min(1048576, trunc(peek(M, trunc(p0 + peek(V, 177) + 0.00001))));\n  for (t5 = 0; t5 < t4; t5 += 1) {\n    t6 = peek(M, trunc(peek(V, 551) + 7 + 0.00001));\n    poke(V, t6, 556);\n    t7 = sqrt(abs(peek(M, trunc(peek(V, 551) + 1 + 0.00001))));\n    poke(V, t7, 557);\n    t8 = ((-6.907755) / (peek(V, 89) * log(peek(V, 557))));\n    poke(V, t8, 558);\n    t9 = max(peek(V, 558), (peek(V, 308) * pow((peek(M, trunc(p0 + peek(V, 187) + 0.00001)) / peek(V, 556)), 0.5)));\n    poke(V, t9, 558);\n    t10 = (ceil(((2 * peek(V, 89)) / peek(V, 556))) + 6);\n    poke(V, t10, 559);\n    if ((abs(((peek(V, 553) + peek(V, 559)) < (peek(M, trunc(p0 + peek(V, 202) + 0.00001)) + peek(V, 129)) ? 1 : 0)) >= 0.00001)) {\n      t11 = trunc(peek(V, 552) + 0.00001);\n      t12 = peek(V, 553);\n      poke(M, t12, t11);\n      t13 = trunc(peek(V, 552) + 1 + 0.00001);\n      t14 = peek(V, 559);\n      poke(M, t14, t13);\n      t15 = trunc(peek(V, 552) + 2 + 0.00001);\n      poke(M, 0, t15);\n      t16 = peek(V, 559);\n      t17 = (peek(V, 553) + t16);\n      poke(V, t17, 553);\n      t18 = trunc(peek(V, 552) + 4 + 0.00001);\n      t19 = pow(10, ((-3) / (peek(V, 556) * peek(V, 558))));\n      poke(M, t19, t18);\n      t20 = trunc(peek(V, 552) + 15 + 0.00001);\n      t21 = exp((((-3.141592653589793) * max(8, (0.25 * peek(V, 556)))) / peek(V, 89)));\n      poke(M, t21, t20);\n      t22 = trunc(peek(V, 552) + 5 + 0.00001);\n      t23 = (0.5 * (1 - (peek(M, trunc(peek(V, 552) + 15 + 0.00001)) * peek(M, trunc(peek(V, 552) + 15 + 0.00001)))));\n      poke(M, t23, t22);\n      t24 = trunc(peek(V, 552) + 8 + 0.00001);\n      t25 = trunc(peek(V, 552) + 9 + 0.00001);\n      t26 = trunc(peek(V, 552) + 10 + 0.00001);\n      t27 = trunc(peek(V, 552) + 11 + 0.00001);\n      t28 = trunc(peek(V, 552) + 16 + 0.00001);\n      poke(M, 0, t28);\n      poke(M, 0, t27);\n      poke(M, 0, t26);\n      poke(M, 0, t25);\n      poke(M, 0, t24);\n      t29 = trunc(peek(V, 552) + 12 + 0.00001);\n      t30 = (peek(M, trunc(peek(V, 551) + 5 + 0.00001)) * pow((peek(M, trunc(p0 + peek(V, 187) + 0.00001)) / peek(V, 556)), peek(V, 297)));\n      poke(M, t30, t29);\n      t31 = trunc(peek(V, 552) + 13 + 0.00001);\n      t32 = peek(M, trunc(peek(V, 551) + 6 + 0.00001));\n      poke(M, t32, t31);\n      t33 = trunc(peek(V, 552) + 14 + 0.00001);\n      t34 = peek(V, 556);\n      poke(M, t34, t33);\n      t35 = f_band_tune(V, M, mq, peek(V, 552), peek(V, 556));\n      t36 = (peek(M, trunc(peek(V, 552) + 12 + 0.00001)) * peek(M, trunc(peek(V, 552) + 12 + 0.00001)));\n      t37 = (peek(V, 555) + t36);\n      poke(V, t37, 555);\n      t38 = peek(V, 227);\n      t39 = (peek(V, 552) + t38);\n      poke(V, t39, 552);\n      t40 = (peek(V, 554) + 1);\n      poke(V, t40, 554);\n    }\n    t41 = peek(V, 101);\n    t42 = (peek(V, 551) + t41);\n    poke(V, t42, 551);\n  }\n  t43 = trunc(p0 + peek(V, 219) + 0.00001);\n  t44 = peek(V, 554);\n  poke(M, t44, t43);\n  t45 = trunc(p0 + peek(V, 218) + 0.00001);\n  poke(M, 1, t45);\n  t46 = trunc(p0 + peek(V, 212) + 0.00001);\n  t47 = (1 / max(0.05, peek(V, 555)));\n  poke(M, t47, t46);\n  r = t47;\n  return r;\n}\n\nf_op_fit(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0;\n  r = 0;\n  t1 = min(p0, 0.9999995);\n  p0 = t1;\n  t2 = min(p1, p0);\n  p1 = t2;\n  t3 = pow((p1 / p0), 2);\n  poke(V, t3, 566);\n  if ((abs((peek(V, 566) > 0.999999 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 0, 426);\n    t4 = p0;\n    poke(V, t4, 427);\n    r = t4;\n  }\n  else {\n    t5 = cos(p2);\n    poke(V, t5, 567);\n    t6 = (1 - peek(V, 566));\n    poke(V, t6, 568);\n    t7 = (1 - (peek(V, 566) * peek(V, 567)));\n    poke(V, t7, 569);\n    t8 = max(0, ((peek(V, 569) * peek(V, 569)) - (peek(V, 568) * peek(V, 568))));\n    poke(V, t8, 570);\n    t9 = max(0, min(0.9995, ((peek(V, 569) - sqrt(abs(peek(V, 570)))) / peek(V, 568))));\n    poke(V, t9, 426);\n    t10 = (p0 * (1 - peek(V, 426)));\n    poke(V, t10, 427);\n    r = t10;\n  }\n  return r;\n}\n\nf_voice_pitch(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0;\n  r = 0;\n  t1 = ((((((peek(M, trunc(p0 + peek(V, 137) + 0.00001)) + (peek(M, trunc(p0 + peek(V, 180) + 0.00001)) / 100)) + (peek(M, trunc(p0 + peek(V, 181) + 0.00001)) / 100)) + peek(V, 366)) + (peek(V, 332) * peek(V, 382))) + peek(V, 333)) + peek(M, trunc(p0 + peek(V, 208) + 0.00001)));\n  poke(V, t1, 576);\n  if ((abs((abs(peek(V, 355) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t2 = (0.03 * sin(((0.8 * peek(V, 339)) + peek(M, trunc(p0 + peek(V, 132) + 0.00001)))));\n    t3 = (peek(V, 576) + t2);\n    poke(V, t3, 576);\n  }\n  t4 = (((peek(V, 284) * peek(V, 289)) * peek(V, 289)) * (sin(((0.43 * peek(V, 339)) + (1.7 * peek(M, trunc(p0 + peek(V, 132) + 0.00001))))) + (0.5 * sin(((1.9 * peek(V, 339)) + peek(M, trunc(p0 + peek(V, 132) + 0.00001)))))));\n  t5 = (peek(V, 576) + t4);\n  poke(V, t5, 576);\n  r = (440 * pow(2, ((peek(V, 576) - 69) / 12)));\n  return r;\n}\n\nf_phlp(V, M, mq, p0, p1) {\n  r = 0;\n  r = atan2((p1 * sin(p0)), (1 - (p1 * cos(p0))));\n  return r;\n}\n\nf_phshelf(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0;\n  r = 0;\n  t1 = (1 - p1);\n  poke(V, t1, 580);\n  t2 = ((1 - ((2 * peek(V, 580)) * cos(p0))) + (peek(V, 580) * peek(V, 580)));\n  poke(V, t2, 581);\n  t3 = ((1 - p2) + (((p2 * p1) * (1 - (peek(V, 580) * cos(p0)))) / peek(V, 581)));\n  poke(V, t3, 582);\n  t4 = ((((p2 * p1) * peek(V, 580)) * sin(p0)) / peek(V, 581));\n  poke(V, t4, 583);\n  r = atan2(peek(V, 583), peek(V, 582));\n  return r;\n}\n\nf_phdc(V, M, mq, p0, p1) {\n  r = 0;\n  r = (atan2((p1 * sin(p0)), (1 - (p1 * cos(p0)))) - (0.5 * (3.141592653589793 - p0)));\n  return r;\n}\n\nf_voice_control(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0; t65 = 0; t66 = 0; t67 = 0; t68 = 0;\n  r = 0;\n  t1 = trunc(p0 + peek(V, 137) + 0.00001);\n  t2 = ((peek(M, trunc(p0 + peek(V, 138) + 0.00001)) - peek(M, trunc(p0 + peek(V, 137) + 0.00001))) * peek(V, 387));\n  t3 = (peek(M, t1) + t2);\n  poke(M, t3, t1);\n  t4 = trunc(p0 + peek(V, 181) + 0.00001);\n  t5 = peek(V, 388);\n  t6 = (peek(M, t4) * t5);\n  poke(M, t6, t4);\n  t7 = f_mat(V, M, mq, peek(V, 349), peek(V, 246));\n  poke(V, t7, 575);\n  if ((abs((peek(V, 575) > 0 ? 1 : 0)) >= 0.00001)) {\n    t8 = trunc(p0 + peek(V, 208) + 0.00001);\n    t9 = ((peek(V, 575) * ((0.6 * min(1, (3 * peek(M, trunc(p0 + peek(V, 141) + 0.00001))))) + (0.25 * sin(((2.3 * peek(V, 339)) + peek(M, trunc(p0 + peek(V, 132) + 0.00001))))))) * 0.5);\n    poke(M, t9, t8);\n  }\n  t10 = f_voice_pitch(V, M, mq, p0);\n  poke(V, t10, 577);\n  t11 = trunc(p0 + peek(V, 185) + 0.00001);\n  t12 = peek(V, 577);\n  poke(M, t12, t11);\n  t13 = ((((2 * 3.141592653589793) * peek(V, 577)) * peek(M, trunc(p0 + peek(V, 217) + 0.00001))) / peek(V, 89));\n  poke(V, t13, 578);\n  if ((abs(peek(M, trunc(p0 + peek(V, 188) + 0.00001))) >= 0.00001)) {\n    t14 = f_phlp(V, M, mq, peek(V, 578), peek(M, trunc(p0 + peek(V, 156) + 0.00001)));\n    t15 = peek(M, trunc(p0 + peek(V, 160) + 0.00001));\n    t16 = f_ph1(V, M, mq, peek(V, 578), peek(M, trunc(p0 + peek(V, 159) + 0.00001)));\n    t17 = (t14 + (t15 * t16));\n    poke(V, t17, 579);\n    if ((abs((peek(M, trunc(p0 + peek(V, 183) + 0.00001)) > 0 ? 1 : 0)) >= 0.00001)) {\n      t18 = f_phshelf(V, M, mq, peek(V, 578), peek(M, trunc(p0 + peek(V, 183) + 0.00001)), peek(V, 276));\n      t19 = (peek(V, 579) + t18);\n      poke(V, t19, 579);\n    }\n    if ((abs(peek(M, trunc(p0 + peek(V, 203) + 0.00001))) >= 0.00001)) {\n      t20 = f_phdc(V, M, mq, peek(V, 578), peek(V, 262));\n      t21 = (peek(V, 579) + t20);\n      poke(V, t21, 579);\n    }\n    t22 = (((peek(M, trunc(p0 + peek(V, 190) + 0.00001)) * 3.141592653589793) - peek(V, 579)) / peek(V, 578));\n    poke(V, t22, 584);\n    t23 = max(4, min((peek(V, 129) - 8), peek(V, 584)));\n    poke(V, t23, 584);\n    if ((abs(peek(M, trunc(p0 + peek(V, 189) + 0.00001))) >= 0.00001)) {\n      t24 = floor(((1 - peek(M, trunc(p0 + peek(V, 195) + 0.00001))) * peek(V, 584)));\n      poke(V, t24, 585);\n      if ((abs((((abs((((abs((peek(M, trunc(p0 + peek(V, 152) + 0.00001)) < 1 ? 1 : 0)) >= 0.00001) || (abs((abs((peek(V, 585) - peek(M, trunc(p0 + peek(V, 152) + 0.00001)))) > 2 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) || (abs(((peek(V, 584) - peek(M, trunc(p0 + peek(V, 152) + 0.00001))) < 2.5 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t25 = trunc(p0 + peek(V, 152) + 0.00001);\n        t26 = floor(max(1, min(peek(V, 585), (peek(V, 584) - 2.5))));\n        poke(M, t26, t25);\n      }\n      t27 = trunc(p0 + peek(V, 151) + 0.00001);\n      t28 = (peek(V, 584) - peek(M, trunc(p0 + peek(V, 152) + 0.00001)));\n      poke(M, t28, t27);\n    }\n    else {\n      t29 = trunc(p0 + peek(V, 151) + 0.00001);\n      t30 = peek(V, 584);\n      poke(M, t30, t29);\n    }\n    t31 = trunc(p0 + peek(V, 153) + 0.00001);\n    t32 = max(2.5, (0.32 * peek(V, 584)));\n    poke(M, t32, t31);\n  }\n  else {\n    if ((abs(peek(M, trunc(p0 + peek(V, 218) + 0.00001))) >= 0.00001)) {\n      if ((abs((abs(((peek(V, 577) / peek(M, trunc(p0 + peek(V, 186) + 0.00001))) - 1)) > 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t33 = (peek(V, 577) / peek(M, trunc(p0 + peek(V, 187) + 0.00001)));\n        poke(V, t33, 586);\n        t34 = (peek(M, trunc(p0 + peek(V, 202) + 0.00001)) + peek(V, 129));\n        poke(V, t34, 587);\n        t35 = peek(M, trunc(p0 + peek(V, 217) + 0.00001));\n        t36 = (peek(V, 586) * t35);\n        poke(V, t36, 586);\n        t37 = min(1048576, trunc(peek(M, trunc(p0 + peek(V, 219) + 0.00001))));\n        for (t38 = 0; t38 < t37; t38 += 1) {\n          t39 = f_band_tune(V, M, mq, peek(V, 587), (peek(M, trunc(peek(V, 587) + 14 + 0.00001)) * peek(V, 586)));\n          t40 = peek(V, 227);\n          t41 = (peek(V, 587) + t40);\n          poke(V, t41, 587);\n        }\n        t42 = trunc(p0 + peek(V, 186) + 0.00001);\n        t43 = peek(V, 577);\n        poke(M, t43, t42);\n      }\n      t44 = trunc(p0 + peek(V, 153) + 0.00001);\n      t45 = max(2.5, ((0.32 * peek(V, 89)) / peek(V, 577)));\n      poke(M, t45, t44);\n    }\n    else {\n      if ((abs((abs(((peek(V, 577) / peek(M, trunc(p0 + peek(V, 186) + 0.00001))) - 1)) > 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t46 = (peek(V, 577) / peek(M, trunc(p0 + peek(V, 187) + 0.00001)));\n        poke(V, t46, 586);\n        t47 = (p0 + peek(V, 100));\n        poke(V, t47, 587);\n        t48 = min(1048576, trunc(peek(M, trunc(p0 + peek(V, 177) + 0.00001))));\n        for (t49 = 0; t49 < t48; t49 += 1) {\n          t50 = (((2 * 3.141592653589793) * min((peek(M, trunc(peek(V, 587) + 7 + 0.00001)) * peek(V, 586)), (0.49 * peek(V, 89)))) / peek(V, 89));\n          poke(V, t50, 588);\n          t51 = trunc(peek(V, 587) + 0.00001);\n          t52 = ((2 * sqrt(abs(peek(M, trunc(peek(V, 587) + 1 + 0.00001))))) * cos(peek(V, 588)));\n          poke(M, t52, t51);\n          t53 = peek(V, 101);\n          t54 = (peek(V, 587) + t53);\n          poke(V, t54, 587);\n        }\n        t55 = trunc(p0 + peek(V, 186) + 0.00001);\n        t56 = peek(V, 577);\n        poke(M, t56, t55);\n      }\n      t57 = trunc(p0 + peek(V, 153) + 0.00001);\n      t58 = max(2.5, ((0.32 * peek(V, 89)) / peek(V, 577)));\n      poke(M, t58, t57);\n    }\n  }\n  if ((abs((abs(peek(M, trunc(p0 + peek(V, 191) + 0.00001)) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t59 = ((2 * 3.141592653589793) * min(((peek(V, 577) * peek(M, trunc(p0 + peek(V, 221) + 0.00001))) * ((abs(peek(M, trunc(p0 + peek(V, 218) + 0.00001))) >= 0.00001) ? peek(M, trunc(p0 + peek(V, 217) + 0.00001)) : 1)), (0.3 * peek(V, 89))));\n    poke(V, t59, 588);\n    t60 = trunc(p0 + peek(V, 162) + 0.00001);\n    t61 = (peek(V, 588) / peek(V, 270));\n    poke(M, t61, t60);\n    t62 = trunc(p0 + peek(V, 163) + 0.00001);\n    t63 = (peek(V, 588) * peek(V, 588));\n    poke(M, t63, t62);\n    t64 = trunc(p0 + peek(V, 216) + 0.00001);\n    t65 = (((peek(V, 588) * peek(V, 588)) * peek(V, 268)) / peek(V, 269));\n    poke(M, t65, t64);\n  }\n  if ((abs(peek(M, trunc(p0 + peek(V, 194) + 0.00001))) >= 0.00001)) {\n    t66 = f_phlp(V, M, mq, peek(V, 578), peek(M, trunc(p0 + peek(V, 174) + 0.00001)));\n    poke(V, t66, 579);\n    t67 = trunc(p0 + peek(V, 154) + 0.00001);\n    t68 = max(2, min((peek(V, 129) - 4), (((peek(M, trunc(p0 + peek(V, 207) + 0.00001)) * 3.141592653589793) - peek(V, 579)) / peek(V, 578))));\n    poke(M, t68, t67);\n    r = t68;\n  }\n  else {\n    r = 0;\n  }\n  return r;\n}\n\nf_voice_start(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0; t65 = 0; t66 = 0; t67 = 0; t68 = 0; t69 = 0; t70 = 0; t71 = 0; t72 = 0; t73 = 0; t74 = 0; t75 = 0; t76 = 0; t77 = 0; t78 = 0; t79 = 0; t80 = 0; t81 = 0; t82 = 0; t83 = 0; t84 = 0; t85 = 0; t86 = 0; t87 = 0; t88 = 0; t89 = 0; t90 = 0; t91 = 0; t92 = 0; t93 = 0; t94 = 0; t95 = 0; t96 = 0; t97 = 0; t98 = 0; t99 = 0; t100 = 0;\n  r = 0;\n  t1 = ((p0 - peek(V, 97)) / peek(V, 98));\n  poke(V, t1, 494);\n  t2 = p0;\n  t3 = min(trunc(peek(V, 98)), 8388608);\n  for (t4 = 0; t4 < t3; t4 += 1) {\n    poke(M, 0, trunc(t2 + t4 + 0.00001));\n  }\n  t5 = (peek(V, 128) + ((peek(V, 494) * 4) * peek(V, 129)));\n  t6 = min(trunc((4 * peek(V, 129))), 8388608);\n  for (t7 = 0; t7 < t6; t7 += 1) {\n    poke(M, 0, trunc(t5 + t7 + 0.00001));\n  }\n  t8 = trunc(p0 + peek(V, 202) + 0.00001);\n  t9 = (peek(V, 128) + ((peek(V, 494) * 4) * peek(V, 129)));\n  poke(M, t9, t8);\n  t10 = trunc(p0 + peek(V, 212) + 0.00001);\n  poke(M, 1, t10);\n  t11 = trunc(p0 + peek(V, 131) + 0.00001);\n  poke(M, 1, t11);\n  t12 = trunc(p0 + peek(V, 132) + 0.00001);\n  t13 = p1;\n  poke(M, t13, t12);\n  t14 = trunc(p0 + peek(V, 134) + 0.00001);\n  poke(M, 1, t14);\n  t15 = trunc(p0 + peek(V, 136) + 0.00001);\n  t16 = peek(V, 338);\n  poke(M, t16, t15);\n  t17 = (peek(V, 338) + 1);\n  poke(V, t17, 338);\n  t18 = trunc(p0 + peek(V, 142) + 0.00001);\n  poke(M, (-1), t18);\n  t19 = trunc(p0 + peek(V, 144) + 0.00001);\n  poke(M, (-1), t19);\n  t20 = max(0.05, (p2 / 127));\n  poke(V, t20, 495);\n  t21 = trunc(p0 + peek(V, 133) + 0.00001);\n  t22 = peek(V, 495);\n  poke(M, t22, t21);\n  t23 = trunc(p0 + peek(V, 193) + 0.00001);\n  t24 = (max(0.02, (peek(V, 358) * pow(peek(V, 495), peek(V, 375)))) * ((abs(peek(V, 335)) >= 0.00001) ? 0.6 : 1));\n  poke(M, t24, t23);\n  t25 = trunc(p0 + peek(V, 180) + 0.00001);\n  t26 = f_note_cents(V, M, mq, p1);\n  poke(M, t26, t25);\n  t27 = trunc(p0 + peek(V, 138) + 0.00001);\n  t28 = p1;\n  poke(M, t28, t27);\n  t29 = trunc(p0 + peek(V, 137) + 0.00001);\n  t30 = ((abs((((abs((abs(peek(V, 354) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 336) > 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? peek(V, 336) : p1);\n  poke(M, t30, t29);\n  if ((abs((abs(peek(V, 355) - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t31 = trunc(p0 + peek(V, 181) + 0.00001);\n    poke(M, (-30), t31);\n  }\n  t32 = p1;\n  poke(V, t32, 336);\n  t33 = (440 * pow(2, ((((p1 + (peek(M, trunc(p0 + peek(V, 180) + 0.00001)) / 100)) + peek(V, 366)) - 69) / 12)));\n  poke(V, t33, 496);\n  t34 = peek(V, 496);\n  poke(V, t34, 497);\n  t35 = trunc(p0 + peek(V, 187) + 0.00001);\n  t36 = peek(V, 496);\n  poke(M, t36, t35);\n  t37 = trunc(p0 + peek(V, 185) + 0.00001);\n  t38 = peek(V, 496);\n  poke(M, t38, t37);\n  t39 = trunc(p0 + peek(V, 186) + 0.00001);\n  t40 = peek(V, 496);\n  poke(M, t40, t39);\n  if ((abs((((abs((abs(peek(V, 348) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 348) - 5) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t41 = f_wg_setup(V, M, mq, p0, peek(V, 496));\n  }\n  else {\n    t42 = f_modal_setup(V, M, mq, p0, peek(V, 496));\n    if ((abs((((abs(peek(V, 380)) >= 0.00001) || (abs(peek(V, 293)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t43 = f_bands_setup(V, M, mq, p0);\n    }\n  }\n  t44 = trunc(p0 + peek(V, 191) + 0.00001);\n  t45 = peek(V, 381);\n  poke(M, t45, t44);\n  t46 = trunc(p0 + peek(V, 192) + 0.00001);\n  t47 = peek(V, 380);\n  poke(M, t47, t46);\n  t48 = trunc(p0 + peek(V, 211) + 0.00001);\n  t49 = peek(V, 368);\n  poke(M, t49, t48);\n  if ((abs(((abs(peek(V, 380)) >= 0.00001) ? 0 : 1)) >= 0.00001)) {\n    if ((abs(peek(V, 368)) >= 0.00001)) {\n      t50 = trunc(p0 + peek(V, 143) + 0.00001);\n      poke(M, 0, t50);\n    }\n    else {\n      t51 = f_start_pulse(V, M, mq, p0, peek(M, trunc(p0 + peek(V, 193) + 0.00001)));\n    }\n  }\n  t52 = trunc(p0 + peek(V, 194) + 0.00001);\n  t53 = (((abs((abs(peek(V, 350) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 350) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0);\n  poke(M, t53, t52);\n  if ((abs(peek(M, trunc(p0 + peek(V, 194) + 0.00001))) >= 0.00001)) {\n    t54 = peek(V, 351);\n    poke(V, t54, 562);\n    t55 = trunc(p0 + peek(V, 207) + 0.00001);\n    t56 = ((abs((abs(peek(V, 350) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 2 : 1);\n    poke(M, t56, t55);\n    t57 = trunc(p0 + peek(V, 172) + 0.00001);\n    t58 = ((abs((abs(peek(V, 350) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? 1 : (-1));\n    poke(M, t58, t57);\n    t59 = (peek(M, trunc(p0 + peek(V, 207) + 0.00001)) / (2 * peek(V, 496)));\n    poke(V, t59, 563);\n    t60 = f_mat_t60(V, M, mq, peek(V, 562), peek(V, 496));\n    t61 = ((min(t60, 0.5) * peek(V, 361)) * 0.6);\n    t62 = f_mat(V, M, mq, peek(V, 562), peek(V, 239));\n    t63 = (t61 / t62);\n    poke(V, t63, 564);\n    t64 = (peek(V, 564) * 0.4);\n    t65 = f_bright_mul(V, M, mq, 4000);\n    t66 = (t64 * t65);\n    poke(V, t66, 565);\n    t67 = f_op_fit(V, M, mq, pow(10, (((-3) * peek(V, 563)) / peek(V, 564))), pow(10, (((-3) * peek(V, 563)) / peek(V, 565))), (((2 * 3.141592653589793) * min(4000, (0.4 * peek(V, 89)))) / peek(V, 89)));\n    t68 = trunc(p0 + peek(V, 173) + 0.00001);\n    t69 = peek(V, 427);\n    poke(M, t69, t68);\n    t70 = trunc(p0 + peek(V, 174) + 0.00001);\n    t71 = peek(V, 426);\n    poke(M, t71, t70);\n    t72 = (peek(V, 427) / (1 - peek(V, 426)));\n    poke(V, t72, 571);\n    t73 = trunc(p0 + peek(V, 171) + 0.00001);\n    t74 = peek(V, 571);\n    poke(M, t74, t73);\n  }\n  t75 = trunc(p0 + peek(V, 184) + 0.00001);\n  t76 = pow(10, (peek(M, trunc(peek(V, 264) + ((((abs(peek(V, 368)) >= 0.00001) ? 0 : 36) + (peek(V, 347) * 6)) + peek(V, 348)) + 0.00001)) / 20));\n  poke(M, t76, t75);\n  t77 = trunc(p0 + peek(V, 214) + 0.00001);\n  t78 = peek(V, 268);\n  poke(M, t78, t77);\n  t79 = trunc(p0 + peek(V, 217) + 0.00001);\n  t80 = ((abs((((abs((abs(peek(V, 381) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) && (abs(peek(M, trunc(p0 + peek(V, 188) + 0.00001))) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? peek(V, 274) : 1);\n  poke(M, t80, t79);\n  t81 = trunc(p0 + peek(V, 221) + 0.00001);\n  t82 = peek(V, 272);\n  poke(M, t82, t81);\n  if ((abs((((abs((abs(peek(V, 381) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) && (abs(peek(M, trunc(p0 + peek(V, 218) + 0.00001))) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t83 = trunc(p0 + peek(V, 217) + 0.00001);\n    if ((abs((abs(peek(V, 348) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t85 = peek(V, 300);\n      t86 = (peek(V, 300) - 50);\n      t87 = f_mat(V, M, mq, peek(V, 349), peek(V, 234));\n      t84 = (t85 - (t86 * max(0, min(1, ((min(0.03, (t87 * 0.0003)) - peek(V, 301)) / 0.009)))));\n    }\n    else {\n      if ((abs((abs(peek(V, 348) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t84 = peek(V, 302);\n      }\n      else {\n        if ((abs((abs(peek(V, 348) - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n          t84 = peek(V, 303);\n        }\n        else {\n          t84 = peek(V, 304);\n        }\n      }\n    }\n    t88 = pow(2, ((-t84) / 1200));\n    poke(M, t88, t83);\n  }\n  if ((abs(peek(M, trunc(p0 + peek(V, 188) + 0.00001))) >= 0.00001)) {\n    t89 = (log((peek(V, 496) / 261.6)) / log(2));\n    poke(V, t89, 572);\n    t90 = ((abs((abs(peek(V, 381) - 6) < 0.00001 ? 1 : 0)) >= 0.00001) ? max(0, min(26, (peek(V, 309) + (peek(V, 310) * peek(V, 572))))) : ((abs((((abs((abs(peek(V, 381) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) && (abs((abs(peek(V, 348) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? max(0, min(15, (peek(V, 311) + (peek(V, 312) * peek(V, 572))))) : 0));\n    poke(V, t90, 573);\n    t91 = trunc(p0 + peek(V, 217) + 0.00001);\n    t92 = pow(2, ((-peek(V, 573)) / 1200));\n    t93 = (peek(M, t91) * t92);\n    poke(M, t93, t91);\n  }\n  if ((abs(peek(M, trunc(p0 + peek(V, 218) + 0.00001))) >= 0.00001)) {\n    t94 = trunc(p0 + peek(V, 186) + 0.00001);\n    poke(M, 0, t94);\n  }\n  t95 = (0.5 + (0.3 * max((-1), min(1, ((p1 - 60) / 30)))));\n  poke(V, t95, 574);\n  t96 = trunc(p0 + peek(V, 175) + 0.00001);\n  t97 = (cos(((peek(V, 574) * 0.5) * 3.141592653589793)) * 1.4142);\n  poke(M, t97, t96);\n  t98 = trunc(p0 + peek(V, 176) + 0.00001);\n  t99 = (sin(((peek(V, 574) * 0.5) * 3.141592653589793)) * 1.4142);\n  poke(M, t99, t98);\n  t100 = f_voice_control(V, M, mq, p0);\n  r = t100;\n  return r;\n}\n\nf_find_voice(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0;\n  r = 0;\n  poke(V, (-1), 589);\n  t1 = pow(10, 30);\n  poke(V, t1, 590);\n  poke(V, 0, 591);\n  t2 = min(1048576, trunc(peek(V, 99)));\n  for (t3 = 0; t3 < t2; t3 += 1) {\n    t4 = (peek(V, 97) + (peek(V, 591) * peek(V, 98)));\n    poke(V, t4, 592);\n    t5 = ((abs(((abs(peek(M, trunc(peek(V, 592) + peek(V, 131) + 0.00001))) >= 0.00001) ? 0 : 1)) >= 0.00001) ? (-pow(10, 20)) : ((abs((peek(M, trunc(peek(V, 592) + peek(V, 142) + 0.00001)) >= 0 ? 1 : 0)) >= 0.00001) ? ((-pow(10, 10)) + (peek(M, trunc(peek(V, 592) + peek(V, 141) + 0.00001)) * pow(10, 9))) : peek(M, trunc(peek(V, 592) + peek(V, 136) + 0.00001))));\n    poke(V, t5, 593);\n    if ((abs((peek(V, 593) < peek(V, 590) ? 1 : 0)) >= 0.00001)) {\n      t6 = peek(V, 593);\n      poke(V, t6, 590);\n      t7 = peek(V, 592);\n      poke(V, t7, 589);\n    }\n    t8 = (peek(V, 591) + 1);\n    poke(V, t8, 591);\n  }\n  r = peek(V, 589);\n  return r;\n}\n\nf_note_on(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0;\n  r = 0;\n  if ((abs(peek(V, 364)) >= 0.00001)) {\n    t1 = peek(V, 97);\n    poke(V, t1, 487);\n    t2 = (((abs((((abs(peek(M, trunc(peek(V, 487) + peek(V, 131) + 0.00001))) >= 0.00001) && (abs(peek(M, trunc(peek(V, 487) + peek(V, 134) + 0.00001))) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((abs(peek(V, 354) - 4) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0);\n    poke(V, t2, 488);\n    t3 = trunc(peek(V, 119) + peek(V, 337) + 0.00001);\n    t4 = (p0 + (256 * p2));\n    poke(M, t4, t3);\n    t5 = min((peek(V, 337) + 1), 60);\n    poke(V, t5, 337);\n    if ((abs(peek(V, 488)) >= 0.00001)) {\n      t6 = trunc(peek(V, 487) + peek(V, 138) + 0.00001);\n      t7 = p0;\n      poke(M, t7, t6);\n      t8 = p0;\n      poke(V, t8, 336);\n      t9 = trunc(peek(V, 487) + peek(V, 132) + 0.00001);\n      t10 = p0;\n      poke(M, t10, t9);\n      if ((abs((abs(peek(V, 354) - 3) < 0.00001 ? 0 : 1)) >= 0.00001)) {\n        t11 = trunc(peek(V, 487) + peek(V, 137) + 0.00001);\n        t12 = p0;\n        poke(M, t12, t11);\n      }\n      t13 = trunc(peek(V, 487) + peek(V, 180) + 0.00001);\n      t14 = f_note_cents(V, M, mq, p0);\n      poke(M, t14, t13);\n      if ((abs((abs(peek(V, 354) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t15 = trunc(peek(V, 487) + peek(V, 209) + 0.00001);\n        t16 = (0.012 * peek(V, 89));\n        poke(M, t16, t15);\n      }\n      if ((abs((abs(peek(V, 354) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t17 = trunc(peek(V, 487) + peek(V, 209) + 0.00001);\n        t18 = (0.028 * peek(V, 89));\n        poke(M, t18, t17);\n      }\n      if ((abs((((abs((abs(peek(V, 354) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) && (abs(((abs(peek(V, 380)) >= 0.00001) ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t19 = f_start_pulse(V, M, mq, peek(V, 487), (0.35 * peek(M, trunc(peek(V, 487) + peek(V, 193) + 0.00001))));\n      }\n    }\n    else {\n      t20 = f_voice_start(V, M, mq, peek(V, 487), p0, p1);\n    }\n  }\n  else {\n    t21 = f_find_voice(V, M, mq);\n    poke(V, t21, 487);\n    t22 = f_voice_start(V, M, mq, peek(V, 487), p0, p1);\n  }\n  t23 = trunc(peek(V, 487) + peek(V, 226) + 0.00001);\n  t24 = p2;\n  poke(M, t24, t23);\n  r = t24;\n  return r;\n}\n\nf_note_off(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0;\n  r = 0;\n  if ((abs(peek(V, 364)) >= 0.00001)) {\n    poke(V, 0, 594);\n    poke(V, 0, 595);\n    t1 = min(1048576, trunc(peek(V, 337)));\n    for (t2 = 0; t2 < t1; t2 += 1) {\n      if ((abs((abs(peek(M, trunc(peek(V, 119) + peek(V, 595) + 0.00001)) - (p0 + (256 * p1))) < 0.00001 ? 0 : 1)) >= 0.00001)) {\n        t3 = trunc(peek(V, 119) + peek(V, 594) + 0.00001);\n        t4 = peek(M, trunc(peek(V, 119) + peek(V, 595) + 0.00001));\n        poke(M, t4, t3);\n        t5 = (peek(V, 594) + 1);\n        poke(V, t5, 594);\n      }\n      t6 = (peek(V, 595) + 1);\n      poke(V, t6, 595);\n    }\n    t7 = peek(V, 594);\n    poke(V, t7, 337);\n    t8 = peek(V, 97);\n    poke(V, t8, 596);\n    if ((abs((((abs((((abs((((abs(peek(M, trunc(peek(V, 596) + peek(V, 131) + 0.00001))) >= 0.00001) && (abs(peek(M, trunc(peek(V, 596) + peek(V, 134) + 0.00001))) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((abs(peek(M, trunc(peek(V, 596) + peek(V, 132) + 0.00001)) - p0) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((abs(peek(M, trunc(peek(V, 596) + peek(V, 226) + 0.00001)) - p1) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      if ((abs((((abs((peek(V, 337) > 0 ? 1 : 0)) >= 0.00001) && (abs((abs(peek(V, 354) - 4) < 0.00001 ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t9 = peek(M, trunc(peek(V, 119) + (peek(V, 337) - 1) + 0.00001));\n        poke(V, t9, 595);\n        t10 = trunc(peek(V, 596) + peek(V, 226) + 0.00001);\n        t11 = (peek(V, 595) >= 256 ? 1 : 0);\n        poke(M, t11, t10);\n        t12 = eel_band(peek(V, 595), 255);\n        poke(V, t12, 595);\n        t13 = peek(V, 595);\n        poke(V, t13, 336);\n        t14 = trunc(peek(V, 596) + peek(V, 138) + 0.00001);\n        t15 = peek(V, 595);\n        poke(M, t15, t14);\n        t16 = trunc(peek(V, 596) + peek(V, 132) + 0.00001);\n        t17 = peek(V, 595);\n        poke(M, t17, t16);\n        if ((abs((abs(peek(V, 354) - 3) < 0.00001 ? 0 : 1)) >= 0.00001)) {\n          t18 = trunc(peek(V, 596) + peek(V, 137) + 0.00001);\n          t19 = peek(V, 595);\n          poke(M, t19, t18);\n        }\n        t20 = trunc(peek(V, 596) + peek(V, 180) + 0.00001);\n        t21 = f_note_cents(V, M, mq, peek(V, 595));\n        poke(M, t21, t20);\n        if ((abs((abs(peek(V, 354) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n          t22 = trunc(peek(V, 596) + peek(V, 209) + 0.00001);\n          t23 = (0.012 * peek(V, 89));\n          poke(M, t23, t22);\n        }\n        if ((abs((abs(peek(V, 354) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n          t24 = trunc(peek(V, 596) + peek(V, 209) + 0.00001);\n          t25 = (0.028 * peek(V, 89));\n          poke(M, t25, t24);\n          r = t25;\n        }\n        else {\n          r = 0;\n        }\n      }\n      else {\n        t26 = trunc(peek(V, 596) + peek(V, 134) + 0.00001);\n        poke(M, 0, t26);\n        if ((abs(peek(V, 334)) >= 0.00001)) {\n          t27 = trunc(peek(V, 596) + peek(V, 135) + 0.00001);\n          poke(M, 1, t27);\n          r = 1;\n        }\n        else {\n          t28 = f_voice_release(V, M, mq, peek(V, 596));\n          r = t28;\n        }\n      }\n    }\n    else {\n      r = 0;\n    }\n  }\n  else {\n    poke(V, 0, 597);\n    t29 = min(1048576, trunc(peek(V, 99)));\n    r = 0;\n    for (t30 = 0; t30 < t29; t30 += 1) {\n      t31 = (peek(V, 97) + (peek(V, 597) * peek(V, 98)));\n      poke(V, t31, 596);\n      if ((abs((((abs((((abs((((abs(peek(M, trunc(peek(V, 596) + peek(V, 131) + 0.00001))) >= 0.00001) && (abs(peek(M, trunc(peek(V, 596) + peek(V, 134) + 0.00001))) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((abs(peek(M, trunc(peek(V, 596) + peek(V, 132) + 0.00001)) - p0) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((abs(peek(M, trunc(peek(V, 596) + peek(V, 226) + 0.00001)) - p1) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t32 = trunc(peek(V, 596) + peek(V, 134) + 0.00001);\n        poke(M, 0, t32);\n        if ((abs(peek(V, 334)) >= 0.00001)) {\n          t33 = trunc(peek(V, 596) + peek(V, 135) + 0.00001);\n          poke(M, 1, t33);\n        }\n        else {\n          t34 = f_voice_release(V, M, mq, peek(V, 596));\n        }\n      }\n      t35 = (peek(V, 597) + 1);\n      poke(V, t35, 597);\n      r = t35;\n    }\n  }\n  return r;\n}\n\nf_pedal_up(V, M, mq) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0;\n  r = 0;\n  poke(V, 0, 598);\n  t1 = min(1048576, trunc(peek(V, 99)));\n  r = 0;\n  for (t2 = 0; t2 < t1; t2 += 1) {\n    t3 = (peek(V, 97) + (peek(V, 598) * peek(V, 98)));\n    poke(V, t3, 599);\n    if ((abs((((abs(peek(M, trunc(peek(V, 599) + peek(V, 131) + 0.00001))) >= 0.00001) && (abs(peek(M, trunc(peek(V, 599) + peek(V, 135) + 0.00001))) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t4 = trunc(peek(V, 599) + peek(V, 135) + 0.00001);\n      poke(M, 0, t4);\n      t5 = f_voice_release(V, M, mq, peek(V, 599));\n    }\n    t6 = (peek(V, 598) + 1);\n    poke(V, t6, 598);\n    r = t6;\n  }\n  return r;\n}\n\nf_lag_read(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0;\n  r = 0;\n  t1 = (floor(p2) - 1);\n  poke(V, t1, 619);\n  t2 = (p2 - peek(V, 619));\n  poke(V, t2, 620);\n  t3 = eel_band(((p1 - peek(V, 619)) + peek(V, 129)), peek(V, 130));\n  poke(V, t3, 621);\n  t4 = peek(M, trunc(p0 + peek(V, 621) + 0.00001));\n  poke(V, t4, 622);\n  t5 = peek(M, trunc(p0 + eel_band(((peek(V, 621) - 1) + peek(V, 129)), peek(V, 130)) + 0.00001));\n  poke(V, t5, 623);\n  t6 = peek(M, trunc(p0 + eel_band(((peek(V, 621) - 2) + peek(V, 129)), peek(V, 130)) + 0.00001));\n  poke(V, t6, 624);\n  t7 = peek(M, trunc(p0 + eel_band(((peek(V, 621) - 3) + peek(V, 129)), peek(V, 130)) + 0.00001));\n  poke(V, t7, 625);\n  t8 = (peek(V, 620) - 1);\n  poke(V, t8, 626);\n  t9 = (peek(V, 620) - 2);\n  poke(V, t9, 627);\n  t10 = (peek(V, 620) - 3);\n  poke(V, t10, 628);\n  r = ((((((((-peek(V, 626)) * peek(V, 627)) * peek(V, 628)) * (1 / 6)) * peek(V, 622)) + ((((peek(V, 620) * peek(V, 627)) * peek(V, 628)) * 0.5) * peek(V, 623))) - ((((peek(V, 620) * peek(V, 626)) * peek(V, 628)) * 0.5) * peek(V, 624))) + ((((peek(V, 620) * peek(V, 626)) * peek(V, 627)) * (1 / 6)) * peek(V, 625)));\n  return r;\n}\n\nf_lin_read(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0;\n  r = 0;\n  t1 = floor(p2);\n  poke(V, t1, 653);\n  t2 = (p2 - peek(V, 653));\n  poke(V, t2, 654);\n  r = (((1 - peek(V, 654)) * peek(M, trunc(p0 + eel_band(((p1 - peek(V, 653)) + peek(V, 129)), peek(V, 130)) + 0.00001))) + (peek(V, 654) * peek(M, trunc(p0 + eel_band((((p1 - peek(V, 653)) - 1) + peek(V, 129)), peek(V, 130)) + 0.00001))));\n  return r;\n}\n\nf_excite(V, M, mq, p0, p1) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0;\n  r = 0;\n  t1 = peek(M, trunc(p0 + peek(V, 191) + 0.00001));\n  poke(V, t1, 638);\n  poke(V, 0, 639);\n  if ((abs(peek(M, trunc(p0 + peek(V, 192) + 0.00001))) >= 0.00001)) {\n    t2 = peek(M, trunc(p0 + peek(V, 201) + 0.00001));\n    poke(V, t2, 640);\n    if ((abs((abs(peek(V, 638) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t3 = (p1 - peek(V, 640));\n      poke(V, t3, 641);\n      t4 = max((-1), min(1, (0.7 - (0.3 * peek(V, 641)))));\n      poke(V, t4, 642);\n      t5 = ((peek(V, 640) - p1) * (1 - peek(V, 642)));\n      poke(V, t5, 639);\n    }\n    else {\n      if ((abs((abs(peek(V, 638) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t6 = (peek(V, 640) - ((2 * p1) * peek(V, 275)));\n        poke(V, t6, 643);\n        t7 = (peek(V, 267) * max(peek(M, trunc(p0 + peek(V, 214) + 0.00001)), 0));\n        poke(V, t7, 644);\n        t8 = (((2 * peek(V, 644)) * peek(V, 644)) / peek(V, 229));\n        poke(V, t8, 645);\n        t9 = peek(V, 643);\n        t10 = ((abs((peek(V, 644) > 0 ? 1 : 0)) >= 0.00001) ? ((0.5 * (((-peek(V, 645)) * peek(V, 271)) + sqrt(abs((pow((peek(V, 645) * peek(V, 271)), 2) + ((4 * peek(V, 645)) * abs(peek(V, 643)))))))) * (t9 > 0 ? 1 : (t9 < 0 ? -1 : 0))) : 0);\n        poke(V, t10, 646);\n        t11 = (peek(V, 643) - (peek(V, 271) * peek(V, 646)));\n        poke(V, t11, 647);\n        t12 = (((peek(V, 647) * peek(M, trunc(p0 + peek(V, 216) + 0.00001))) - (peek(M, trunc(p0 + peek(V, 162) + 0.00001)) * peek(M, trunc(p0 + peek(V, 215) + 0.00001)))) - (peek(M, trunc(p0 + peek(V, 163) + 0.00001)) * (peek(M, trunc(p0 + peek(V, 214) + 0.00001)) - peek(V, 268))));\n        poke(V, t12, 648);\n        t13 = trunc(p0 + peek(V, 215) + 0.00001);\n        t14 = (peek(V, 648) * peek(V, 313));\n        t15 = (peek(M, t13) + t14);\n        poke(M, t15, t13);\n        t16 = trunc(p0 + peek(V, 214) + 0.00001);\n        t17 = (peek(M, trunc(p0 + peek(V, 215) + 0.00001)) * peek(V, 313));\n        t18 = (peek(M, t16) + t17);\n        poke(M, t18, t16);\n        if ((abs((peek(M, trunc(p0 + peek(V, 214) + 0.00001)) < 0 ? 1 : 0)) >= 0.00001)) {\n          t19 = trunc(p0 + peek(V, 214) + 0.00001);\n          poke(M, 0, t19);\n          t20 = trunc(p0 + peek(V, 215) + 0.00001);\n          t21 = max(0, peek(M, trunc(p0 + peek(V, 215) + 0.00001)));\n          poke(M, t21, t20);\n        }\n        if ((abs((peek(M, trunc(p0 + peek(V, 214) + 0.00001)) > (3 * peek(V, 268)) ? 1 : 0)) >= 0.00001)) {\n          t22 = trunc(p0 + peek(V, 214) + 0.00001);\n          t23 = (3 * peek(V, 268));\n          poke(M, t23, t22);\n          t24 = trunc(p0 + peek(V, 215) + 0.00001);\n          t25 = min(0, peek(M, trunc(p0 + peek(V, 215) + 0.00001)));\n          poke(M, t25, t24);\n        }\n        t26 = ((peek(V, 271) * peek(V, 646)) / peek(V, 275));\n        poke(V, t26, 639);\n      }\n      else {\n        if ((abs((abs(peek(V, 638) - 3) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n          t27 = (peek(V, 640) - p1);\n          poke(V, t27, 649);\n          t28 = (abs(((peek(V, 649) + 0.001) * ((abs(peek(M, trunc(p0 + peek(V, 218) + 0.00001))) >= 0.00001) ? peek(V, 295) : (peek(V, 305) * ((abs(peek(M, trunc(p0 + peek(V, 189) + 0.00001))) >= 0.00001) ? pow((max(0.02, peek(M, trunc(p0 + peek(V, 195) + 0.00001))) / 0.2), peek(V, 306)) : peek(V, 307)))))) + 0.75);\n          poke(V, t28, 650);\n          t29 = (peek(V, 650) * peek(V, 650));\n          poke(V, t29, 650);\n          t30 = (1 / (peek(V, 650) * peek(V, 650)));\n          poke(V, t30, 650);\n          t31 = (peek(V, 649) * max(0.01, min(0.98, peek(V, 650))));\n          poke(V, t31, 639);\n        }\n        else {\n          t32 = (peek(M, trunc(p0 + peek(V, 202) + 0.00001)) + (2 * peek(V, 129)));\n          poke(V, t32, 651);\n          t33 = (peek(V, 640) - (0.5 * p1));\n          poke(V, t33, 652);\n          t34 = f_lin_read(V, M, mq, peek(V, 651), peek(M, trunc(p0 + peek(V, 150) + 0.00001)), peek(M, trunc(p0 + peek(V, 153) + 0.00001)));\n          poke(V, t34, 655);\n          t35 = trunc(peek(V, 651) + peek(M, trunc(p0 + peek(V, 150) + 0.00001)) + 0.00001);\n          t36 = peek(V, 652);\n          poke(M, t36, t35);\n          t37 = (max((-1), min(1, (peek(V, 655) * ((peek(V, 655) * peek(V, 655)) - 1)))) - (0.5 * p1));\n          poke(V, t37, 639);\n        }\n      }\n    }\n  }\n  else {\n    if ((abs((peek(M, trunc(p0 + peek(V, 144) + 0.00001)) >= 0 ? 1 : 0)) >= 0.00001)) {\n      t38 = (peek(M, trunc(p0 + peek(V, 144) + 0.00001)) / peek(M, trunc(p0 + peek(V, 146) + 0.00001)));\n      poke(V, t38, 656);\n      if ((abs((peek(V, 656) < 1 ? 1 : 0)) >= 0.00001)) {\n        t39 = ((abs((abs(peek(V, 638) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? (peek(M, trunc(p0 + peek(V, 145) + 0.00001)) * peek(V, 656)) : (peek(M, trunc(p0 + peek(V, 145) + 0.00001)) * sin((3.141592653589793 * peek(V, 656)))));\n        poke(V, t39, 639);\n        t40 = trunc(p0 + peek(V, 144) + 0.00001);\n        t41 = (peek(M, t40) + 1);\n        poke(M, t41, t40);\n      }\n      else {\n        t42 = trunc(p0 + peek(V, 144) + 0.00001);\n        poke(M, (-1), t42);\n      }\n    }\n    if ((abs((abs(peek(V, 638) - 5) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t43 = trunc(p0 + peek(V, 178) + 0.00001);\n      t44 = (peek(V, 389) * (peek(V, 639) - peek(M, trunc(p0 + peek(V, 178) + 0.00001))));\n      t45 = (peek(M, t43) + t44);\n      poke(M, t45, t43);\n      t46 = (peek(M, trunc(p0 + peek(V, 178) + 0.00001)) * 1.5);\n      poke(V, t46, 639);\n    }\n    if ((abs((((abs((abs(peek(V, 638) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) && (abs((peek(M, trunc(p0 + peek(V, 206) + 0.00001)) > 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      poke(V, peek(V, 88) * 16807 - 2147483647 * floor(peek(V, 88) * 16807 / 2147483647), 88);\n      t47 = ((((peek(V, 88) / 2147483647 * 2) - 1) * 0.15) * peek(M, trunc(p0 + peek(V, 145) + 0.00001)));\n      t48 = (peek(V, 639) + t47);\n      poke(V, t48, 639);\n      t49 = trunc(p0 + peek(V, 206) + 0.00001);\n      t50 = (peek(M, t49) - 1);\n      poke(M, t50, t49);\n    }\n  }\n  r = peek(V, 639);\n  return r;\n}\n\nf_tanh_(V, M, mq, p0) {\n  t1 = 0; t2 = 0;\n  r = 0;\n  t1 = max((-9), min(9, p0));\n  p0 = t1;\n  t2 = exp((2 * p0));\n  poke(V, t2, 667);\n  r = ((peek(V, 667) - 1) / (peek(V, 667) + 1));\n  return r;\n}\n\nf_voice_tick(V, M, mq, p0) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0; t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0; t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0; t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0; t65 = 0; t66 = 0; t67 = 0; t68 = 0; t69 = 0; t70 = 0; t71 = 0; t72 = 0; t73 = 0; t74 = 0; t75 = 0; t76 = 0; t77 = 0; t78 = 0; t79 = 0; t80 = 0; t81 = 0; t82 = 0; t83 = 0; t84 = 0; t85 = 0; t86 = 0; t87 = 0; t88 = 0; t89 = 0; t90 = 0; t91 = 0; t92 = 0; t93 = 0; t94 = 0; t95 = 0; t96 = 0; t97 = 0; t98 = 0; t99 = 0; t100 = 0; t101 = 0; t102 = 0; t103 = 0; t104 = 0; t105 = 0; t106 = 0; t107 = 0; t108 = 0; t109 = 0; t110 = 0; t111 = 0; t112 = 0; t113 = 0; t114 = 0; t115 = 0; t116 = 0; t117 = 0; t118 = 0; t119 = 0; t120 = 0; t121 = 0; t122 = 0; t123 = 0; t124 = 0; t125 = 0; t126 = 0; t127 = 0; t128 = 0; t129 = 0; t130 = 0; t131 = 0; t132 = 0; t133 = 0; t134 = 0; t135 = 0; t136 = 0; t137 = 0; t138 = 0; t139 = 0; t140 = 0; t141 = 0; t142 = 0; t143 = 0; t144 = 0; t145 = 0; t146 = 0; t147 = 0; t148 = 0; t149 = 0; t150 = 0; t151 = 0; t152 = 0; t153 = 0; t154 = 0; t155 = 0; t156 = 0; t157 = 0; t158 = 0; t159 = 0; t160 = 0; t161 = 0; t162 = 0; t163 = 0; t164 = 0; t165 = 0; t166 = 0; t167 = 0; t168 = 0; t169 = 0; t170 = 0; t171 = 0; t172 = 0; t173 = 0; t174 = 0; t175 = 0; t176 = 0; t177 = 0; t178 = 0; t179 = 0; t180 = 0; t181 = 0; t182 = 0; t183 = 0; t184 = 0; t185 = 0; t186 = 0; t187 = 0; t188 = 0; t189 = 0; t190 = 0; t191 = 0; t192 = 0; t193 = 0; t194 = 0; t195 = 0; t196 = 0; t197 = 0; t198 = 0; t199 = 0; t200 = 0; t201 = 0; t202 = 0; t203 = 0; t204 = 0; t205 = 0;\n  r = 0;\n  t1 = peek(M, trunc(p0 + peek(V, 139) + 0.00001));\n  poke(V, t1, 610);\n  t2 = trunc(p0 + peek(V, 139) + 0.00001);\n  t3 = (peek(V, 610) + peek(V, 313));\n  poke(M, t3, t2);\n  if ((abs(peek(M, trunc(p0 + peek(V, 211) + 0.00001))) >= 0.00001)) {\n    t4 = ((abs((((abs(peek(M, trunc(p0 + peek(V, 134) + 0.00001))) >= 0.00001) || (abs(peek(M, trunc(p0 + peek(V, 135) + 0.00001))) >= 0.00001)) ? 1 : 0)) >= 0.00001) ? 1 : 0);\n    poke(V, t4, 611);\n    t5 = trunc(p0 + peek(V, 140) + 0.00001);\n    t6 = ((peek(V, 611) - peek(M, trunc(p0 + peek(V, 140) + 0.00001))) * ((abs((peek(V, 611) > peek(M, trunc(p0 + peek(V, 140) + 0.00001)) ? 1 : 0)) >= 0.00001) ? peek(V, 385) : peek(V, 386)));\n    t7 = (peek(M, t5) + t6);\n    poke(M, t7, t5);\n  }\n  else {\n    t8 = trunc(p0 + peek(V, 140) + 0.00001);\n    t9 = ((abs((peek(V, 610) < peek(V, 369) ? 1 : 0)) >= 0.00001) ? (peek(V, 610) / peek(V, 369)) : ((abs((peek(V, 610) < (peek(V, 369) + peek(V, 377)) ? 1 : 0)) >= 0.00001) ? 1 : exp(((-((peek(V, 610) - peek(V, 369)) - peek(V, 377))) / peek(V, 376)))));\n    poke(M, t9, t8);\n  }\n  t10 = peek(M, trunc(p0 + peek(V, 140) + 0.00001));\n  poke(V, t10, 612);\n  t11 = ((peek(M, trunc(p0 + peek(V, 193) + 0.00001)) * peek(V, 326)) * ((1 + (0.4 * peek(V, 330))) + ((abs((abs(peek(V, 357) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? (0.3 * peek(V, 331)) : 0)));\n  poke(V, t11, 613);\n  if ((abs((peek(M, trunc(p0 + peek(V, 209) + 0.00001)) > 0 ? 1 : 0)) >= 0.00001)) {\n    t12 = (1 - (0.6 * sin(((3.141592653589793 * peek(M, trunc(p0 + peek(V, 209) + 0.00001))) / ((abs((abs(peek(V, 354) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? (0.028 * peek(V, 89)) : (0.012 * peek(V, 89)))))));\n    t13 = (peek(V, 612) * t12);\n    poke(V, t13, 612);\n    t14 = trunc(p0 + peek(V, 209) + 0.00001);\n    t15 = (peek(M, t14) - 1);\n    poke(M, t15, t14);\n  }\n  poke(V, peek(V, 88) * 16807 - 2147483647 * floor(peek(V, 88) * 16807 / 2147483647), 88);\n  t16 = ((peek(V, 88) / 2147483647 * 2) - 1);\n  poke(V, t16, 614);\n  if ((abs(peek(M, trunc(p0 + peek(V, 192) + 0.00001))) >= 0.00001)) {\n    t17 = ((abs((abs(peek(M, trunc(p0 + peek(V, 191) + 0.00001)) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) ? (0.6 + (0.3 * peek(V, 613))) : ((abs((abs(peek(M, trunc(p0 + peek(V, 191) + 0.00001)) - 1) < 0.00001 ? 1 : 0)) >= 0.00001) ? (1500 + (4500 * peek(V, 613))) : ((abs((abs(peek(M, trunc(p0 + peek(V, 191) + 0.00001)) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? (0.03 + (0.2 * peek(V, 613))) : (1 + (0.25 * peek(V, 613))))));\n    poke(V, t17, 615);\n    t18 = peek(V, 612);\n    t19 = (peek(V, 615) * t18);\n    poke(V, t19, 615);\n    t20 = ((peek(V, 615) * peek(V, 614)) * ((peek(V, 371) + ((abs((abs(peek(V, 352) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.02 : 0)) + (peek(V, 285) * peek(V, 289))));\n    t21 = (peek(V, 615) + t20);\n    poke(V, t21, 615);\n    t22 = trunc(p0 + peek(V, 201) + 0.00001);\n    t23 = peek(V, 615);\n    poke(M, t23, t22);\n    t24 = trunc(p0 + peek(V, 220) + 0.00001);\n    t25 = (peek(V, 612) * peek(V, 613));\n    poke(M, t25, t24);\n  }\n  else {\n    if ((abs((((abs(peek(M, trunc(p0 + peek(V, 211) + 0.00001))) >= 0.00001) && (abs((peek(V, 612) > 0.02 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t26 = trunc(p0 + peek(V, 143) + 0.00001);\n      t27 = peek(V, 313);\n      t28 = (peek(M, t26) - t27);\n      poke(M, t28, t26);\n      if ((abs((peek(M, trunc(p0 + peek(V, 143) + 0.00001)) <= 0 ? 1 : 0)) >= 0.00001)) {\n        t29 = p0;\n        t30 = (peek(V, 613) * peek(V, 612));\n        poke(V, peek(V, 88) * 16807 - 2147483647 * floor(peek(V, 88) * 16807 / 2147483647), 88);\n        t31 = f_start_pulse(V, M, mq, t29, (t30 * (0.85 + (0.3 * (peek(V, 88) / 2147483647 * 1)))));\n        t32 = trunc(p0 + peek(V, 143) + 0.00001);\n        t33 = peek(V, 373);\n        poke(V, peek(V, 88) * 16807 - 2147483647 * floor(peek(V, 88) * 16807 / 2147483647), 88);\n        t34 = ((1 + (t33 * ((peek(V, 88) / 2147483647 * 2) - 1))) / (peek(V, 372) * (0.6 + ((0.8 * peek(V, 612)) * peek(V, 613)))));\n        poke(M, t34, t32);\n      }\n    }\n  }\n  t35 = peek(M, trunc(p0 + peek(V, 150) + 0.00001));\n  poke(V, t35, 616);\n  if ((abs(peek(M, trunc(p0 + peek(V, 188) + 0.00001))) >= 0.00001)) {\n    t36 = peek(M, trunc(p0 + peek(V, 202) + 0.00001));\n    poke(V, t36, 617);\n    t37 = (peek(V, 617) + peek(V, 129));\n    poke(V, t37, 618);\n    t38 = f_lag_read(V, M, mq, peek(V, 617), peek(V, 616), peek(M, trunc(p0 + peek(V, 151) + 0.00001)));\n    poke(V, t38, 629);\n    t39 = ((peek(M, trunc(p0 + peek(V, 155) + 0.00001)) * peek(V, 629)) + (peek(M, trunc(p0 + peek(V, 156) + 0.00001)) * peek(M, trunc(p0 + peek(V, 157) + 0.00001))));\n    poke(V, t39, 630);\n    t40 = trunc(p0 + peek(V, 157) + 0.00001);\n    t41 = peek(V, 630);\n    poke(M, t41, t40);\n    t42 = peek(M, trunc(p0 + peek(V, 160) + 0.00001));\n    poke(V, t42, 631);\n    if ((abs((peek(V, 631) > 0 ? 1 : 0)) >= 0.00001)) {\n      t43 = peek(M, trunc(p0 + peek(V, 159) + 0.00001));\n      poke(V, t43, 632);\n      t44 = (p0 + peek(V, 161));\n      poke(V, t44, 633);\n      t45 = min(1048576, trunc(peek(V, 631)));\n      for (t46 = 0; t46 < t45; t46 += 1) {\n        t47 = ((peek(V, 632) * (peek(V, 630) - peek(M, trunc(peek(V, 633) + 1 + 0.00001)))) + peek(M, trunc(peek(V, 633) + 0.00001)));\n        poke(V, t47, 634);\n        t48 = trunc(peek(V, 633) + 0.00001);\n        t49 = peek(V, 630);\n        poke(M, t49, t48);\n        t50 = trunc(peek(V, 633) + 1 + 0.00001);\n        t51 = peek(V, 634);\n        poke(M, t51, t50);\n        t52 = peek(V, 634);\n        poke(V, t52, 630);\n        t53 = (peek(V, 633) + 2);\n        poke(V, t53, 633);\n      }\n    }\n    if ((abs((peek(M, trunc(p0 + peek(V, 183) + 0.00001)) > 0 ? 1 : 0)) >= 0.00001)) {\n      t54 = trunc(p0 + peek(V, 182) + 0.00001);\n      t55 = (peek(M, trunc(p0 + peek(V, 183) + 0.00001)) * (peek(V, 630) - peek(M, trunc(p0 + peek(V, 182) + 0.00001))));\n      t56 = (peek(M, t54) + t55);\n      poke(M, t56, t54);\n      t57 = (peek(V, 276) * (peek(M, trunc(p0 + peek(V, 182) + 0.00001)) - peek(V, 630)));\n      t58 = (peek(V, 630) + t57);\n      poke(V, t58, 630);\n    }\n    t59 = (peek(M, trunc(p0 + peek(V, 158) + 0.00001)) * peek(V, 630));\n    poke(V, t59, 635);\n    if ((abs(peek(M, trunc(p0 + peek(V, 189) + 0.00001))) >= 0.00001)) {\n      t60 = (-peek(M, trunc(peek(V, 618) + eel_band(((peek(V, 616) - peek(M, trunc(p0 + peek(V, 152) + 0.00001))) + peek(V, 129)), peek(V, 130)) + 0.00001)));\n      poke(V, t60, 636);\n      t61 = (peek(V, 635) + peek(V, 636));\n      poke(V, t61, 637);\n    }\n    else {\n      t62 = peek(V, 635);\n      poke(V, t62, 637);\n    }\n    t63 = f_excite(V, M, mq, p0, peek(V, 637));\n    poke(V, t63, 634);\n    t64 = (((abs(peek(M, trunc(p0 + peek(V, 189) + 0.00001))) >= 0.00001) ? peek(V, 636) : peek(V, 637)) + peek(V, 634));\n    poke(V, t64, 657);\n    if ((abs(peek(M, trunc(p0 + peek(V, 203) + 0.00001))) >= 0.00001)) {\n      t65 = ((peek(V, 657) - peek(M, trunc(p0 + peek(V, 168) + 0.00001))) + (peek(V, 262) * peek(M, trunc(p0 + peek(V, 169) + 0.00001))));\n      poke(V, t65, 630);\n      t66 = trunc(p0 + peek(V, 168) + 0.00001);\n      t67 = peek(V, 657);\n      poke(M, t67, t66);\n      t68 = trunc(p0 + peek(V, 169) + 0.00001);\n      t69 = peek(V, 630);\n      poke(M, t69, t68);\n      t70 = peek(V, 630);\n      poke(V, t70, 657);\n    }\n    t71 = trunc(peek(V, 617) + peek(V, 616) + 0.00001);\n    t72 = peek(V, 657);\n    poke(M, t72, t71);\n    if ((abs(peek(M, trunc(p0 + peek(V, 189) + 0.00001))) >= 0.00001)) {\n      t73 = trunc(peek(V, 618) + peek(V, 616) + 0.00001);\n      t74 = (peek(V, 635) + peek(V, 634));\n      poke(M, t74, t73);\n    }\n    t75 = ((abs((abs(peek(V, 348) - 5) < 0.00001 ? 1 : 0)) >= 0.00001) ? (peek(V, 629) + peek(V, 635)) : peek(V, 629));\n    poke(V, t75, 658);\n  }\n  else {\n    if ((abs(peek(M, trunc(p0 + peek(V, 218) + 0.00001))) >= 0.00001)) {\n      t76 = (peek(M, trunc(p0 + peek(V, 202) + 0.00001)) + peek(V, 129));\n      poke(V, t76, 659);\n      poke(V, 0, 637);\n      t77 = min(1048576, trunc(peek(M, trunc(p0 + peek(V, 219) + 0.00001))));\n      for (t78 = 0; t78 < t77; t78 += 1) {\n        t79 = floor(peek(M, trunc(peek(V, 659) + 3 + 0.00001)));\n        poke(V, t79, 660);\n        t80 = (peek(M, trunc(peek(V, 659) + 3 + 0.00001)) - peek(V, 660));\n        poke(V, t80, 661);\n        t81 = (peek(M, trunc(peek(V, 659) + 2 + 0.00001)) - peek(V, 660));\n        poke(V, t81, 662);\n        if ((abs((peek(V, 662) < 0 ? 1 : 0)) >= 0.00001)) {\n          t82 = peek(M, trunc(peek(V, 659) + 1 + 0.00001));\n          t83 = (peek(V, 662) + t82);\n          poke(V, t83, 662);\n        }\n        t84 = (peek(V, 662) - 1);\n        poke(V, t84, 663);\n        if ((abs((peek(V, 663) < 0 ? 1 : 0)) >= 0.00001)) {\n          t85 = peek(M, trunc(peek(V, 659) + 1 + 0.00001));\n          t86 = (peek(V, 663) + t85);\n          poke(V, t86, 663);\n        }\n        t87 = peek(M, trunc(peek(V, 659) + 0.00001));\n        poke(V, t87, 664);\n        t88 = (((1 - peek(V, 661)) * peek(M, trunc(peek(V, 664) + peek(V, 662) + 0.00001))) + (peek(V, 661) * peek(M, trunc(peek(V, 664) + peek(V, 663) + 0.00001))));\n        poke(V, t88, 630);\n        t89 = trunc(peek(V, 659) + 16 + 0.00001);\n        t90 = peek(V, 630);\n        poke(M, t90, t89);\n        t91 = (peek(M, trunc(peek(V, 659) + 12 + 0.00001)) * peek(V, 630));\n        t92 = (peek(V, 637) + t91);\n        poke(V, t92, 637);\n        t93 = peek(V, 227);\n        t94 = (peek(V, 659) + t93);\n        poke(V, t94, 659);\n      }\n      t95 = f_excite(V, M, mq, p0, peek(V, 637));\n      t96 = ((t95 * peek(M, trunc(p0 + peek(V, 212) + 0.00001))) * (1 + ((peek(V, 296) - 1) * min(1, (2 * peek(V, 612))))));\n      poke(V, t96, 634);\n      t97 = (peek(M, trunc(p0 + peek(V, 202) + 0.00001)) + peek(V, 129));\n      poke(V, t97, 659);\n      poke(V, 0, 665);\n      t98 = min(1048576, trunc(peek(M, trunc(p0 + peek(V, 219) + 0.00001))));\n      for (t99 = 0; t99 < t98; t99 += 1) {\n        t100 = ((peek(M, trunc(peek(V, 659) + 12 + 0.00001)) * peek(V, 634)) + (peek(M, trunc(peek(V, 659) + 4 + 0.00001)) * peek(M, trunc(peek(V, 659) + 16 + 0.00001))));\n        poke(V, t100, 666);\n        t101 = (((peek(M, trunc(peek(V, 659) + 5 + 0.00001)) * (peek(V, 666) - peek(M, trunc(peek(V, 659) + 9 + 0.00001)))) - (peek(M, trunc(peek(V, 659) + 6 + 0.00001)) * peek(M, trunc(peek(V, 659) + 10 + 0.00001)))) - (peek(M, trunc(peek(V, 659) + 7 + 0.00001)) * peek(M, trunc(peek(V, 659) + 11 + 0.00001))));\n        poke(V, t101, 630);\n        t102 = trunc(peek(V, 659) + 9 + 0.00001);\n        t103 = peek(M, trunc(peek(V, 659) + 8 + 0.00001));\n        poke(M, t103, t102);\n        t104 = trunc(peek(V, 659) + 8 + 0.00001);\n        t105 = peek(V, 666);\n        poke(M, t105, t104);\n        t106 = trunc(peek(V, 659) + 11 + 0.00001);\n        t107 = peek(M, trunc(peek(V, 659) + 10 + 0.00001));\n        poke(M, t107, t106);\n        t108 = trunc(peek(V, 659) + 10 + 0.00001);\n        t109 = peek(V, 630);\n        poke(M, t109, t108);\n        t110 = peek(M, trunc(peek(V, 659) + 0.00001));\n        poke(V, t110, 664);\n        t111 = trunc(peek(V, 664) + peek(M, trunc(peek(V, 659) + 2 + 0.00001)) + 0.00001);\n        t112 = peek(V, 630);\n        poke(M, t112, t111);\n        t113 = trunc(peek(V, 659) + 2 + 0.00001);\n        t114 = (peek(M, t113) + 1);\n        poke(M, t114, t113);\n        if ((abs((peek(M, trunc(peek(V, 659) + 2 + 0.00001)) >= peek(M, trunc(peek(V, 659) + 1 + 0.00001)) ? 1 : 0)) >= 0.00001)) {\n          t115 = trunc(peek(V, 659) + 2 + 0.00001);\n          poke(M, 0, t115);\n        }\n        t116 = (peek(M, trunc(peek(V, 659) + 13 + 0.00001)) * peek(V, 630));\n        t117 = (peek(V, 665) + t116);\n        poke(V, t117, 665);\n        t118 = peek(V, 227);\n        t119 = (peek(V, 659) + t118);\n        poke(V, t119, 659);\n      }\n      t120 = peek(V, 665);\n      poke(V, t120, 658);\n      if ((abs(peek(M, trunc(p0 + peek(V, 213) + 0.00001))) >= 0.00001)) {\n        t121 = (0.6 * peek(M, trunc(p0 + peek(V, 220) + 0.00001)));\n        t122 = f_tanh_(V, M, mq, (4 * peek(V, 637)));\n        t123 = (t121 * t122);\n        t124 = (peek(V, 658) + t123);\n        poke(V, t124, 658);\n      }\n    }\n    else {\n      t125 = peek(M, trunc(p0 + peek(V, 149) + 0.00001));\n      poke(V, t125, 637);\n      t126 = p0;\n      if ((abs(peek(M, trunc(p0 + peek(V, 192) + 0.00001))) >= 0.00001)) {\n        t128 = f_tanh_(V, M, mq, peek(V, 637));\n        t127 = t128;\n      }\n      else {\n        t127 = peek(V, 637);\n      }\n      t129 = f_excite(V, M, mq, t126, t127);\n      poke(V, t129, 634);\n      t130 = (peek(V, 634) - peek(M, trunc(p0 + peek(V, 148) + 0.00001)));\n      poke(V, t130, 668);\n      t131 = trunc(p0 + peek(V, 148) + 0.00001);\n      t132 = peek(M, trunc(p0 + peek(V, 147) + 0.00001));\n      poke(M, t132, t131);\n      t133 = trunc(p0 + peek(V, 147) + 0.00001);\n      t134 = peek(V, 634);\n      poke(M, t134, t133);\n      t135 = (p0 + peek(V, 100));\n      poke(V, t135, 659);\n      poke(V, 0, 669);\n      poke(V, 0, 665);\n      t136 = min(1048576, trunc(peek(M, trunc(p0 + peek(V, 177) + 0.00001))));\n      for (t137 = 0; t137 < t136; t137 += 1) {\n        t138 = (((peek(M, trunc(peek(V, 659) + 0.00001)) * peek(M, trunc(peek(V, 659) + 2 + 0.00001))) - (peek(M, trunc(peek(V, 659) + 1 + 0.00001)) * peek(M, trunc(peek(V, 659) + 3 + 0.00001)))) + (peek(M, trunc(peek(V, 659) + 4 + 0.00001)) * peek(V, 668)));\n        poke(V, t138, 630);\n        t139 = trunc(peek(V, 659) + 3 + 0.00001);\n        t140 = peek(M, trunc(peek(V, 659) + 2 + 0.00001));\n        poke(M, t140, t139);\n        t141 = trunc(peek(V, 659) + 2 + 0.00001);\n        t142 = peek(V, 630);\n        poke(M, t142, t141);\n        t143 = (peek(M, trunc(peek(V, 659) + 5 + 0.00001)) * peek(V, 630));\n        t144 = (peek(V, 669) + t143);\n        poke(V, t144, 669);\n        t145 = (peek(M, trunc(peek(V, 659) + 6 + 0.00001)) * peek(V, 630));\n        t146 = (peek(V, 665) + t145);\n        poke(V, t146, 665);\n        t147 = peek(V, 101);\n        t148 = (peek(V, 659) + t147);\n        poke(V, t148, 659);\n      }\n      t149 = trunc(p0 + peek(V, 149) + 0.00001);\n      t150 = peek(V, 669);\n      poke(M, t150, t149);\n      t151 = peek(V, 665);\n      poke(V, t151, 658);\n      if ((abs(peek(M, trunc(p0 + peek(V, 213) + 0.00001))) >= 0.00001)) {\n        t152 = (0.6 * peek(M, trunc(p0 + peek(V, 220) + 0.00001)));\n        t153 = f_tanh_(V, M, mq, (4 * peek(V, 669)));\n        t154 = (t152 * t153);\n        t155 = (peek(V, 658) + t154);\n        poke(V, t155, 658);\n      }\n    }\n  }\n  t156 = ((peek(V, 658) - peek(M, trunc(p0 + peek(V, 166) + 0.00001))) + (peek(V, 262) * peek(M, trunc(p0 + peek(V, 167) + 0.00001))));\n  poke(V, t156, 630);\n  t157 = trunc(p0 + peek(V, 166) + 0.00001);\n  t158 = peek(V, 658);\n  poke(M, t158, t157);\n  t159 = trunc(p0 + peek(V, 167) + 0.00001);\n  t160 = peek(V, 630);\n  poke(M, t160, t159);\n  t161 = peek(V, 630);\n  poke(V, t161, 658);\n  if ((abs((((abs((((abs((abs(peek(V, 352) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) || (abs((peek(V, 289) > 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs(peek(M, trunc(p0 + peek(V, 192) + 0.00001))) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t162 = trunc(p0 + peek(V, 204) + 0.00001);\n    t163 = (0.3 * (peek(V, 614) - peek(M, trunc(p0 + peek(V, 204) + 0.00001))));\n    t164 = (peek(M, t162) + t163);\n    poke(M, t164, t162);\n    t165 = (peek(V, 614) - peek(M, trunc(p0 + peek(V, 204) + 0.00001)));\n    poke(V, t165, 670);\n    t166 = (((((abs((abs(peek(V, 352) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? 0.02 : 0) + ((peek(V, 286) * peek(V, 289)) * peek(V, 289))) * peek(V, 670)) * peek(M, trunc(p0 + peek(V, 220) + 0.00001)));\n    t167 = (peek(V, 658) + t166);\n    poke(V, t167, 658);\n  }\n  t168 = peek(M, trunc(p0 + peek(V, 184) + 0.00001));\n  t169 = (peek(V, 658) * t168);\n  poke(V, t169, 658);\n  if ((abs((peek(V, 378) > 0 ? 1 : 0)) >= 0.00001)) {\n    t170 = (peek(V, 658) - max((-peek(V, 291)), min(peek(V, 291), peek(V, 658))));\n    poke(V, t170, 666);\n    t171 = (0.9 * ((peek(M, trunc(p0 + peek(V, 222) + 0.00001)) + peek(V, 666)) - peek(M, trunc(p0 + peek(V, 223) + 0.00001))));\n    poke(V, t171, 630);\n    t172 = trunc(p0 + peek(V, 223) + 0.00001);\n    t173 = peek(V, 666);\n    poke(M, t173, t172);\n    t174 = trunc(p0 + peek(V, 222) + 0.00001);\n    t175 = peek(V, 630);\n    poke(M, t175, t174);\n    t176 = ((peek(V, 378) * peek(V, 292)) * peek(V, 630));\n    t177 = (peek(V, 658) + t176);\n    poke(V, t177, 658);\n  }\n  if ((abs((peek(V, 379) > 0 ? 1 : 0)) >= 0.00001)) {\n    poke(V, peek(V, 88) * 16807 - 2147483647 * floor(peek(V, 88) * 16807 / 2147483647), 88);\n    if ((abs(((peek(V, 88) / 2147483647 * 1) < ((peek(V, 379) * min(1, (8 * abs(peek(V, 658))))) * peek(V, 315)) ? 1 : 0)) >= 0.00001)) {\n      poke(V, peek(V, 88) * 16807 - 2147483647 * floor(peek(V, 88) * 16807 / 2147483647), 88);\n      t178 = (((peek(V, 88) / 2147483647 * 2) - 1) * (0.05 + abs(peek(V, 658))));\n    }\n    else {\n      t178 = 0;\n    }\n    poke(V, t178, 666);\n    t179 = (0.6 * ((peek(M, trunc(p0 + peek(V, 224) + 0.00001)) + peek(V, 666)) - peek(M, trunc(p0 + peek(V, 225) + 0.00001))));\n    poke(V, t179, 630);\n    t180 = trunc(p0 + peek(V, 225) + 0.00001);\n    t181 = peek(V, 666);\n    poke(M, t181, t180);\n    t182 = trunc(p0 + peek(V, 224) + 0.00001);\n    t183 = peek(V, 630);\n    poke(M, t183, t182);\n    t184 = peek(V, 630);\n    t185 = (peek(V, 658) + t184);\n    poke(V, t185, 658);\n  }\n  t186 = peek(V, 658);\n  poke(V, t186, 671);\n  if ((abs(peek(M, trunc(p0 + peek(V, 194) + 0.00001))) >= 0.00001)) {\n    t187 = (peek(M, trunc(p0 + peek(V, 202) + 0.00001)) + (3 * peek(V, 129)));\n    poke(V, t187, 672);\n    t188 = f_lin_read(V, M, mq, peek(V, 672), peek(V, 616), peek(M, trunc(p0 + peek(V, 154) + 0.00001)));\n    poke(V, t188, 673);\n    t189 = ((peek(M, trunc(p0 + peek(V, 173) + 0.00001)) * peek(V, 673)) + (peek(M, trunc(p0 + peek(V, 174) + 0.00001)) * peek(M, trunc(p0 + peek(V, 170) + 0.00001))));\n    poke(V, t189, 630);\n    t190 = trunc(p0 + peek(V, 170) + 0.00001);\n    t191 = peek(V, 630);\n    poke(M, t191, t190);\n    t192 = (peek(V, 658) + (peek(M, trunc(p0 + peek(V, 172) + 0.00001)) * peek(V, 630)));\n    poke(V, t192, 671);\n    t193 = trunc(peek(V, 672) + peek(V, 616) + 0.00001);\n    t194 = peek(V, 671);\n    poke(M, t194, t193);\n    t195 = (0.5 * (1 - min(0.97, peek(M, trunc(p0 + peek(V, 171) + 0.00001)))));\n    t196 = (peek(V, 671) * t195);\n    poke(V, t196, 671);\n    t197 = (peek(V, 671) * 2.5);\n    poke(V, t197, 671);\n  }\n  t198 = trunc(p0 + peek(V, 150) + 0.00001);\n  t199 = eel_band((peek(V, 616) + 1), peek(V, 130));\n  poke(M, t199, t198);\n  t200 = abs(peek(V, 658));\n  poke(V, t200, 632);\n  t201 = trunc(p0 + peek(V, 141) + 0.00001);\n  t202 = max(peek(V, 632), (peek(M, trunc(p0 + peek(V, 141) + 0.00001)) * peek(V, 314)));\n  poke(M, t202, t201);\n  if ((abs((((abs((((abs((((abs((((abs((peek(M, trunc(p0 + peek(V, 139) + 0.00001)) > 0.05 ? 1 : 0)) >= 0.00001) && (abs((peek(M, trunc(p0 + peek(V, 141) + 0.00001)) < 0.00002 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((peek(V, 612) < 0.002 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((peek(M, trunc(p0 + peek(V, 144) + 0.00001)) < 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001) && (abs((((abs((peek(M, trunc(p0 + peek(V, 142) + 0.00001)) >= 0 ? 1 : 0)) >= 0.00001) || (abs(((abs(peek(M, trunc(p0 + peek(V, 211) + 0.00001))) >= 0.00001) ? 0 : 1)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t203 = trunc(p0 + peek(V, 131) + 0.00001);\n    poke(M, 0, t203);\n  }\n  t204 = peek(V, 658);\n  poke(V, t204, 674);\n  t205 = peek(V, 671);\n  poke(V, t205, 675);\n  r = t205;\n  return r;\n}\n\nf_bq(V, M, mq, p0, p1, p2) {\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0;\n  r = 0;\n  t1 = (((((peek(M, trunc(p0 + 0.00001)) * p2) + (peek(M, trunc(p0 + 1 + 0.00001)) * peek(M, trunc(p1 + 0.00001)))) + (peek(M, trunc(p0 + 2 + 0.00001)) * peek(M, trunc(p1 + 1 + 0.00001)))) - (peek(M, trunc(p0 + 3 + 0.00001)) * peek(M, trunc(p1 + 2 + 0.00001)))) - (peek(M, trunc(p0 + 4 + 0.00001)) * peek(M, trunc(p1 + 3 + 0.00001))));\n  poke(V, t1, 678);\n  t2 = trunc(p1 + 1 + 0.00001);\n  t3 = peek(M, trunc(p1 + 0.00001));\n  poke(M, t3, t2);\n  t4 = trunc(p1 + 0.00001);\n  t5 = p2;\n  poke(M, t5, t4);\n  t6 = trunc(p1 + 3 + 0.00001);\n  t7 = peek(M, trunc(p1 + 2 + 0.00001));\n  poke(M, t7, t6);\n  t8 = trunc(p1 + 2 + 0.00001);\n  t9 = peek(V, 678);\n  poke(M, t9, t8);\n  r = peek(V, 678);\n  return r;\n}\n\n// every sample\n  t1 = 0; t2 = 0; t3 = 0; t4 = 0; t5 = 0; t6 = 0; t7 = 0; t8 = 0; t9 = 0; t10 = 0; t11 = 0; t12 = 0; t13 = 0; t14 = 0; t15 = 0; t16 = 0;\n  t17 = 0; t18 = 0; t19 = 0; t20 = 0; t21 = 0; t22 = 0; t23 = 0; t24 = 0; t25 = 0; t26 = 0; t27 = 0; t28 = 0; t29 = 0; t30 = 0; t31 = 0; t32 = 0;\n  t33 = 0; t34 = 0; t35 = 0; t36 = 0; t37 = 0; t38 = 0; t39 = 0; t40 = 0; t41 = 0; t42 = 0; t43 = 0; t44 = 0; t45 = 0; t46 = 0; t47 = 0; t48 = 0;\n  t49 = 0; t50 = 0; t51 = 0; t52 = 0; t53 = 0; t54 = 0; t55 = 0; t56 = 0; t57 = 0; t58 = 0; t59 = 0; t60 = 0; t61 = 0; t62 = 0; t63 = 0; t64 = 0;\n  t65 = 0; t66 = 0; t67 = 0; t68 = 0; t69 = 0; t70 = 0; t71 = 0; t72 = 0; t73 = 0; t74 = 0; t75 = 0; t76 = 0; t77 = 0; t78 = 0; t79 = 0; t80 = 0;\n  t81 = 0; t82 = 0; t83 = 0; t84 = 0; t85 = 0; t86 = 0; t87 = 0; t88 = 0; t89 = 0; t90 = 0; t91 = 0; t92 = 0; t93 = 0; t94 = 0; t95 = 0; t96 = 0;\n  t97 = 0; t98 = 0; t99 = 0; t100 = 0; t101 = 0; t102 = 0; t103 = 0; t104 = 0; t105 = 0; t106 = 0; t107 = 0; t108 = 0; t109 = 0; t110 = 0; t111 = 0; t112 = 0;\n  t113 = 0; t114 = 0; t115 = 0; t116 = 0; t117 = 0; t118 = 0; t119 = 0; t120 = 0; t121 = 0; t122 = 0; t123 = 0; t124 = 0; t125 = 0; t126 = 0; t127 = 0; t128 = 0;\n  t129 = 0; t130 = 0; t131 = 0; t132 = 0; t133 = 0; t134 = 0; t135 = 0; t136 = 0; t137 = 0; t138 = 0; t139 = 0; t140 = 0; t141 = 0; t142 = 0; t143 = 0; t144 = 0;\n  t145 = 0; t146 = 0; t147 = 0; t148 = 0; t149 = 0; t150 = 0; t151 = 0; t152 = 0; t153 = 0; t154 = 0; t155 = 0; t156 = 0; t157 = 0; t158 = 0; t159 = 0; t160 = 0;\n  t161 = 0; t162 = 0; t163 = 0; t164 = 0; t165 = 0; t166 = 0; t167 = 0; t168 = 0; t169 = 0; t170 = 0; t171 = 0; t172 = 0; t173 = 0; t174 = 0; t175 = 0; t176 = 0;\n  t177 = 0; t178 = 0; t179 = 0; t180 = 0; t181 = 0; t182 = 0; t183 = 0; t184 = 0; t185 = 0; t186 = 0; t187 = 0; t188 = 0; t189 = 0; t190 = 0; t191 = 0; t192 = 0;\n  t193 = 0; t194 = 0; t195 = 0; t196 = 0; t197 = 0; t198 = 0; t199 = 0; t200 = 0; t201 = 0; t202 = 0; t203 = 0; t204 = 0; t205 = 0; t206 = 0; t207 = 0; t208 = 0;\n  t209 = 0; t210 = 0; t211 = 0; t212 = 0; t213 = 0; t214 = 0; t215 = 0; t216 = 0; t217 = 0; t218 = 0; t219 = 0; t220 = 0; t221 = 0; t222 = 0; t223 = 0; t224 = 0;\n  t225 = 0; t226 = 0; t227 = 0; t228 = 0; t229 = 0; t230 = 0; t231 = 0; t232 = 0; t233 = 0; t234 = 0; t235 = 0; t236 = 0; t237 = 0; t238 = 0; t239 = 0; t240 = 0;\n  t241 = 0; t242 = 0; t243 = 0; t244 = 0; t245 = 0; t246 = 0; t247 = 0; t248 = 0; t249 = 0; t250 = 0; t251 = 0; t252 = 0; t253 = 0; t254 = 0; t255 = 0; t256 = 0;\n  t257 = 0; t258 = 0; t259 = 0; t260 = 0; t261 = 0; t262 = 0; t263 = 0; t264 = 0; t265 = 0; t266 = 0; t267 = 0; t268 = 0; t269 = 0; t270 = 0; t271 = 0; t272 = 0;\n  t273 = 0; t274 = 0; t275 = 0; t276 = 0; t277 = 0; t278 = 0; t279 = 0; t280 = 0; t281 = 0; t282 = 0; t283 = 0; t284 = 0; t285 = 0; t286 = 0; t287 = 0; t288 = 0;\n  t289 = 0; t290 = 0; t291 = 0; t292 = 0; t293 = 0; t294 = 0; t295 = 0; t296 = 0; t297 = 0; t298 = 0; t299 = 0; t300 = 0; t301 = 0; t302 = 0; t303 = 0; t304 = 0;\n  t305 = 0; t306 = 0; t307 = 0; t308 = 0; t309 = 0; t310 = 0; t311 = 0; t312 = 0; t313 = 0; t314 = 0; t315 = 0; t316 = 0; t317 = 0; t318 = 0; t319 = 0; t320 = 0;\n  t321 = 0; t322 = 0; t323 = 0; t324 = 0; t325 = 0; t326 = 0; t327 = 0; t328 = 0; t329 = 0; t330 = 0; t331 = 0; t332 = 0; t333 = 0; t334 = 0; t335 = 0; t336 = 0;\n  t337 = 0; t338 = 0; t339 = 0; t340 = 0; t341 = 0; t342 = 0; t343 = 0; t344 = 0; t345 = 0; t346 = 0; t347 = 0; t348 = 0; t349 = 0; t350 = 0; t351 = 0; t352 = 0;\n  t353 = 0; t354 = 0; t355 = 0; t356 = 0; t357 = 0; t358 = 0; t359 = 0; t360 = 0; t361 = 0; t362 = 0; t363 = 0; t364 = 0; t365 = 0; t366 = 0; t367 = 0; t368 = 0;\n  t369 = 0; t370 = 0; t371 = 0; t372 = 0; t373 = 0; t374 = 0; t375 = 0; t376 = 0; t377 = 0; t378 = 0; t379 = 0; t380 = 0; t381 = 0; t382 = 0; t383 = 0; t384 = 0;\n  t385 = 0; t386 = 0; t387 = 0; t388 = 0; t389 = 0; t390 = 0; t391 = 0; t392 = 0; t393 = 0; t394 = 0; t395 = 0; t396 = 0; t397 = 0; t398 = 0; t399 = 0; t400 = 0;\n  t401 = 0; t402 = 0; t403 = 0; t404 = 0; t405 = 0; t406 = 0; t407 = 0; t408 = 0; t409 = 0; t410 = 0; t411 = 0; t412 = 0; t413 = 0; t414 = 0;\n  moved = 0;\n  // @init and @slider, once\n  if (peek(V, 64) == 0) {\n    poke(V, slider1, 0);\n    poke(V, slider1, 65);\n    poke(V, slider2, 1);\n    poke(V, slider2, 66);\n    poke(V, slider3, 2);\n    poke(V, slider3, 67);\n    poke(V, slider4, 3);\n    poke(V, slider4, 68);\n    poke(V, slider5, 4);\n    poke(V, slider5, 69);\n    poke(V, slider6, 5);\n    poke(V, slider6, 70);\n    poke(V, slider7, 6);\n    poke(V, slider7, 71);\n    poke(V, slider8, 7);\n    poke(V, slider8, 72);\n    poke(V, slider9, 8);\n    poke(V, slider9, 73);\n    poke(V, slider10, 9);\n    poke(V, slider10, 74);\n    poke(V, slider11, 10);\n    poke(V, slider11, 75);\n    poke(V, slider12, 11);\n    poke(V, slider12, 76);\n    poke(V, slider13, 12);\n    poke(V, slider13, 77);\n    poke(V, slider14, 13);\n    poke(V, slider14, 78);\n    poke(V, slider15, 14);\n    poke(V, slider15, 79);\n    poke(V, slider16, 15);\n    poke(V, slider16, 80);\n    poke(V, slider17, 16);\n    poke(V, slider17, 81);\n    poke(V, slider18, 17);\n    poke(V, slider18, 82);\n    poke(V, slider19, 18);\n    poke(V, slider19, 83);\n    poke(V, slider20, 19);\n    poke(V, slider20, 84);\n    poke(V, slider21, 20);\n    poke(V, slider21, 85);\n    poke(V, slider22, 21);\n    poke(V, slider22, 86);\n    poke(V, slider23, 22);\n    poke(V, slider23, 87);\n    poke(V, 22222, 88);\n    poke(V, samplerate, 89);\n    poke(V, 2, 90);\n    poke(V, 32, 91);\n    poke(V, tempo, 92);\n    poke(V, ts_num, 93);\n    poke(V, ts_denom, 94);\n    poke(V, 1, 95);\n    poke(V, 1, 96);\n    poke(V, 0, 97);\n    poke(V, 512, 98);\n    poke(V, 8, 99);\n    poke(V, 160, 100);\n    poke(V, 8, 101);\n    poke(V, 24, 102);\n    poke(V, 13600, 103);\n    poke(V, 16, 104);\n    poke(V, 31, 105);\n    poke(V, 14400, 106);\n    poke(V, 64, 107);\n    poke(V, 14800, 108);\n    poke(V, 180, 109);\n    poke(V, 4600, 110);\n    poke(V, 4700, 111);\n    poke(V, 4720, 112);\n    poke(V, 4750, 113);\n    poke(V, 5000, 114);\n    poke(V, 8, 115);\n    poke(V, 24, 116);\n    poke(V, 5300, 117);\n    poke(V, 8, 118);\n    poke(V, 5500, 119);\n    poke(V, 5600, 120);\n    poke(V, 5700, 121);\n    poke(V, 82000, 122);\n    poke(V, 1000, 123);\n    poke(V, 11000, 124);\n    poke(V, 2048, 125);\n    poke(V, 16384, 126);\n    poke(V, 8192, 127);\n    poke(V, 131072, 128);\n    poke(V, 16384, 129);\n    poke(V, 16383, 130);\n    poke(V, 0, 131);\n    poke(V, 1, 132);\n    poke(V, 2, 133);\n    poke(V, 3, 134);\n    poke(V, 4, 135);\n    poke(V, 5, 136);\n    poke(V, 6, 137);\n    poke(V, 7, 138);\n    poke(V, 8, 139);\n    poke(V, 9, 140);\n    poke(V, 10, 141);\n    poke(V, 11, 142);\n    poke(V, 12, 143);\n    poke(V, 13, 144);\n    poke(V, 14, 145);\n    poke(V, 15, 146);\n    poke(V, 16, 147);\n    poke(V, 17, 148);\n    poke(V, 18, 149);\n    poke(V, 19, 150);\n    poke(V, 20, 151);\n    poke(V, 21, 152);\n    poke(V, 22, 153);\n    poke(V, 23, 154);\n    poke(V, 24, 155);\n    poke(V, 25, 156);\n    poke(V, 26, 157);\n    poke(V, 27, 158);\n    poke(V, 28, 159);\n    poke(V, 29, 160);\n    poke(V, 30, 161);\n    poke(V, 38, 162);\n    poke(V, 39, 163);\n    poke(V, 40, 164);\n    poke(V, 41, 165);\n    poke(V, 42, 166);\n    poke(V, 43, 167);\n    poke(V, 44, 168);\n    poke(V, 45, 169);\n    poke(V, 46, 170);\n    poke(V, 47, 171);\n    poke(V, 48, 172);\n    poke(V, 49, 173);\n    poke(V, 50, 174);\n    poke(V, 51, 175);\n    poke(V, 52, 176);\n    poke(V, 53, 177);\n    poke(V, 54, 178);\n    poke(V, 55, 179);\n    poke(V, 56, 180);\n    poke(V, 57, 181);\n    poke(V, 58, 182);\n    poke(V, 59, 183);\n    poke(V, 60, 184);\n    poke(V, 61, 185);\n    poke(V, 62, 186);\n    poke(V, 63, 187);\n    poke(V, 64, 188);\n    poke(V, 65, 189);\n    poke(V, 66, 190);\n    poke(V, 67, 191);\n    poke(V, 68, 192);\n    poke(V, 69, 193);\n    poke(V, 70, 194);\n    poke(V, 71, 195);\n    poke(V, 72, 196);\n    poke(V, 73, 197);\n    poke(V, 74, 198);\n    poke(V, 75, 199);\n    poke(V, 76, 200);\n    poke(V, 77, 201);\n    poke(V, 78, 202);\n    poke(V, 79, 203);\n    poke(V, 80, 204);\n    poke(V, 81, 205);\n    poke(V, 82, 206);\n    poke(V, 83, 207);\n    poke(V, 84, 208);\n    poke(V, 85, 209);\n    poke(V, 86, 210);\n    poke(V, 87, 211);\n    poke(V, 88, 212);\n    poke(V, 89, 213);\n    poke(V, 90, 214);\n    poke(V, 91, 215);\n    poke(V, 92, 216);\n    poke(V, 93, 217);\n    poke(V, 94, 218);\n    poke(V, 95, 219);\n    poke(V, 96, 220);\n    poke(V, 97, 221);\n    poke(V, 98, 222);\n    poke(V, 99, 223);\n    poke(V, 100, 224);\n    poke(V, 101, 225);\n    poke(V, 102, 226);\n    poke(V, 20, 227);\n    poke(V, 343.2, 228);\n    poke(V, 1.204, 229);\n    poke(V, 0.00001506, 230);\n    poke(V, 1.4017, 231);\n    poke(V, 0.708, 232);\n    t1 = (sqrt(abs(peek(V, 230))) + ((peek(V, 231) - 1) * sqrt(abs((peek(V, 230) / peek(V, 232))))));\n    poke(V, t1, 233);\n    poke(V, 0, 234);\n    poke(V, 1, 235);\n    poke(V, 2, 236);\n    poke(V, 3, 237);\n    poke(V, 4, 238);\n    poke(V, 5, 239);\n    poke(V, 6, 240);\n    poke(V, 7, 241);\n    poke(V, 8, 242);\n    poke(V, 9, 243);\n    poke(V, 10, 244);\n    poke(V, 11, 245);\n    poke(V, 12, 246);\n    poke(V, 13, 247);\n    poke(V, 14, 248);\n    t2 = f_mat_def(V, M, mq, 0, 200, 7850, 0.0003, 0.1, 0.001, 1, 1, 1, 0.7, 0.74, 0.8, 16, 0);\n    t3 = f_mat_def(V, M, mq, 1, 110, 8500, 0.0008, 0.1, 0.002, 1, 0.9, 1, 0.88, 0.72, 0.3, 12, 0);\n    t4 = f_mat_def(V, M, mq, 2, 110, 8700, 0.0004, 0.1, 0.004, 1, 0.95, 1, 0.74, 0.5, 0.26, 20, 0);\n    t5 = f_mat_def(V, M, mq, 3, 69, 2700, 0.0003, 0.1, 0.001, 1, 0.8, 1.5, 0.84, 0.86, 0.88, 14, 0);\n    t6 = f_mat_def(V, M, mq, 4, 79, 19300, 0.003, 0.2, 0.002, 1, 0.5, 1, 1, 0.82, 0.25, 6, 0);\n    t7 = f_mat_def(V, M, mq, 5, 70, 2500, 0.0008, 0.1, 0.004, 0.9, 1, 3, 0.62, 0.86, 0.94, 10, 0);\n    t8 = f_mat_def(V, M, mq, 6, 80, 2650, 0.00008, 0, 0.002, 0.9, 1, 3, 0.86, 0.78, 1, 30, 0);\n    t9 = f_mat_def(V, M, mq, 7, 9, 917, 0.0025, 0.3, 0.02, 0.8, 0.7, 4, 0.8, 0.93, 1, 6, 0);\n    t10 = f_mat_def(V, M, mq, 8, 55, 2700, 0.003, 0.2, 0.012, 1, 1, 4, 0.92, 0.9, 0.88, 5, 0);\n    t11 = f_mat_def(V, M, mq, 9, 40, 2000, 0.005, 0.3, 0.02, 2.5, 0.9, 4, 0.8, 0.45, 0.3, 3, 0);\n    t12 = f_mat_def(V, M, mq, 10, 11, 440, 0.008, 0.4, 0.02, 1.5, 0.45, 3, 0.9, 0.76, 0.5, 3, 0);\n    t13 = f_mat_def(V, M, mq, 11, 16, 850, 0.006, 0.4, 0.015, 1.4, 0.55, 3, 0.55, 0.28, 0.16, 3, 0);\n    t14 = f_mat_def(V, M, mq, 12, 20, 700, 0.009, 0.4, 0.02, 1.3, 0.5, 2.5, 0.8, 0.78, 0.42, 3, 0);\n    t15 = f_mat_def(V, M, mq, 13, 18, 1900, 0.012, 0.3, 0.015, 1.6, 0.8, 3, 0.95, 0.92, 0.82, 2.5, 0);\n    t16 = f_mat_def(V, M, mq, 14, 4, 1300, 0.006, 0.5, 0.005, 1.3, 0.35, 1.3, 0.9, 0.84, 0.66, 5, 0);\n    t17 = f_mat_def(V, M, mq, 15, 3, 1140, 0.004, 0.5, 0.002, 1, 0.35, 1.3, 0.96, 0.96, 0.92, 6, 0);\n    t18 = f_mat_def(V, M, mq, 16, 150, 1600, 0.002, 0.2, 0.002, 1, 0.9, 1.5, 0.3, 0.31, 0.36, 8, 0);\n    t19 = f_mat_def(V, M, mq, 17, 0.05, 1100, 0.035, 0.3, 0.01, 1.2, 0.12, 2, 0.8, 0.25, 0.22, 1.2, 0.4);\n    t20 = f_mat_def(V, M, mq, 18, 3, 700, 0.03, 0.3, 0.03, 4, 0.2, 3, 0.86, 0.82, 0.72, 1.2, 0.15);\n    t21 = f_mat_def(V, M, mq, 19, 0.00005, 1050, 0.045, 0.2, 0.05, 1.2, 0.05, 6, 0.95, 0.25, 0.45, 1, 1);\n    t22 = f_mat_def(V, M, mq, 20, 2.3, 1050, 0.01, 0.3, 0.005, 1, 0.4, 2, 0.2, 0.55, 0.9, 2, 0);\n    t23 = f_mat_def(V, M, mq, 21, 3, 1400, 0.022, 0.3, 0.003, 1, 0.45, 2, 0.9, 0.9, 0.86, 2, 0);\n    t24 = f_mat_def(V, M, mq, 22, 12, 650, 0.007, 0.4, 0.02, 1.4, 0.6, 3, 0.78, 0.58, 0.36, 3, 0);\n    t25 = f_mat_def(V, M, mq, 23, 0.1, 900, 0.04, 0.3, 0.02, 2, 0.2, 3, 0.48, 0.3, 0.17, 1.2, 0.1);\n    t26 = f_mat_def(V, M, mq, 24, 3, 700, 0.04, 0.3, 0.03, 4, 0.25, 3, 0.7, 0.54, 0.36, 1.2, 0);\n    t27 = f_mat_def(V, M, mq, 25, 69, 2700, 0.02, 0.2, 0.05, 1.5, 0.6, 1, 0.86, 0.88, 0.91, 1.5, 0);\n    t28 = f_mat_def(V, M, mq, 26, 0.2, 920, 0.05, 0.3, 0.01, 1.5, 0.1, 4, 0.82, 0.92, 0.96, 1, 0.3);\n    t29 = f_mat_def(V, M, mq, 27, 207, 7850, 0.004, 0.1, 0.03, 1.2, 0.9, 1, 0.64, 0.68, 0.7, 3, 0);\n    t30 = f_mat_def(V, M, mq, 28, 207, 7850, 0.003, 0.1, 0.01, 1, 0.9, 1, 0.78, 0.12, 0.15, 2.5, 0);\n    t31 = f_mat_def(V, M, mq, 29, 200, 7850, 0.0015, 0.1, 0.03, 1, 1, 1, 0.62, 0.68, 0.62, 4, 0);\n    t32 = f_mat_def(V, M, mq, 30, 207, 7850, 0.0022, 0.1, 0.001, 1, 1, 1, 0.36, 0.38, 0.44, 8, 0);\n    t33 = trunc(peek(V, 103) + ((25 * peek(V, 104)) + peek(V, 247)) + 0.00001);\n    poke(M, 1, t33);\n    t34 = trunc(peek(V, 103) + ((26 * peek(V, 104)) + peek(V, 248)) + 0.00001);\n    poke(M, 1, t34);\n    t35 = trunc(peek(V, 103) + ((27 * peek(V, 104)) + peek(V, 248)) + 0.00001);\n    poke(M, 0.7, t35);\n    t36 = trunc(peek(V, 103) + ((28 * peek(V, 104)) + peek(V, 248)) + 0.00001);\n    poke(M, 0.3, t36);\n    t37 = trunc(peek(V, 103) + ((29 * peek(V, 104)) + peek(V, 248)) + 0.00001);\n    poke(M, 1, t37);\n    poke(V, 0, 250);\n    t38 = f_jz(V, M, mq, 2.4048, 0);\n    t39 = f_jz(V, M, mq, 3.8317, 1);\n    t40 = f_jz(V, M, mq, 5.1356, 2);\n    t41 = f_jz(V, M, mq, 5.5201, 0);\n    t42 = f_jz(V, M, mq, 6.3802, 3);\n    t43 = f_jz(V, M, mq, 7.0156, 1);\n    t44 = f_jz(V, M, mq, 7.5883, 4);\n    t45 = f_jz(V, M, mq, 8.4172, 2);\n    t46 = f_jz(V, M, mq, 8.6537, 0);\n    t47 = f_jz(V, M, mq, 8.7715, 5);\n    t48 = f_jz(V, M, mq, 9.761, 3);\n    t49 = f_jz(V, M, mq, 9.9361, 6);\n    t50 = f_jz(V, M, mq, 10.1735, 1);\n    t51 = f_jz(V, M, mq, 11.0647, 4);\n    t52 = f_jz(V, M, mq, 11.0864, 7);\n    t53 = f_jz(V, M, mq, 11.6198, 2);\n    t54 = f_jz(V, M, mq, 11.7915, 0);\n    t55 = f_jz(V, M, mq, 12.2251, 8);\n    t56 = f_jz(V, M, mq, 12.3386, 5);\n    t57 = f_jz(V, M, mq, 13.0152, 3);\n    t58 = f_jz(V, M, mq, 13.3237, 1);\n    t59 = f_jz(V, M, mq, 13.3543, 9);\n    t60 = f_jz(V, M, mq, 13.5893, 6);\n    t61 = f_jz(V, M, mq, 14.4755, 10);\n    t62 = trunc(peek(V, 111) + 0.00001);\n    poke(M, 4.73, t62);\n    t63 = trunc(peek(V, 111) + 1 + 0.00001);\n    poke(M, 7.8532, t63);\n    t64 = trunc(peek(V, 111) + 2 + 0.00001);\n    poke(M, 10.9956, t64);\n    t65 = trunc(peek(V, 111) + 3 + 0.00001);\n    poke(M, 14.1372, t65);\n    t66 = trunc(peek(V, 111) + 4 + 0.00001);\n    poke(M, 17.2788, t66);\n    t67 = trunc(peek(V, 111) + 5 + 0.00001);\n    poke(M, 20.4204, t67);\n    t68 = trunc(peek(V, 111) + 6 + 0.00001);\n    poke(M, 23.5619, t68);\n    t69 = trunc(peek(V, 111) + 7 + 0.00001);\n    poke(M, 26.7035, t69);\n    t70 = trunc(peek(V, 112) + 0.00001);\n    poke(M, 1.8751, t70);\n    t71 = trunc(peek(V, 112) + 1 + 0.00001);\n    poke(M, 4.6941, t71);\n    t72 = trunc(peek(V, 112) + 2 + 0.00001);\n    poke(M, 7.8548, t72);\n    t73 = trunc(peek(V, 112) + 3 + 0.00001);\n    poke(M, 10.9955, t73);\n    t74 = trunc(peek(V, 112) + 4 + 0.00001);\n    poke(M, 14.1372, t74);\n    t75 = trunc(peek(V, 112) + 5 + 0.00001);\n    poke(M, 17.2788, t75);\n    poke(V, 0, 250);\n    poke(V, 0, 250);\n    t76 = min(1048576, trunc(60));\n    for (t77 = 0; t77 < t76; t77 += 1) {\n      t78 = trunc(peek(V, 113) + peek(V, 250) + 0.00001);\n      poke(M, 0, t78);\n      t79 = (peek(V, 250) + 1);\n      poke(V, t79, 250);\n    }\n    poke(V, 0, 251);\n    poke(V, 1, 252);\n    t80 = min(1048576, trunc(8));\n    for (t81 = 0; t81 < t80; t81 += 1) {\n      poke(V, 1, 253);\n      t82 = min(1048576, trunc(8));\n      for (t83 = 0; t83 < t82; t83 += 1) {\n        t84 = ((peek(V, 252) * peek(V, 252)) + pow((peek(V, 253) / 0.73), 2));\n        poke(V, t84, 254);\n        t85 = min(peek(V, 251), 20);\n        poke(V, t85, 255);\n        t86 = peek(V, 255);\n        poke(V, t86, 256);\n        t87 = 0;\n        while (t87 < 1048576) {\n          if (!(abs((((abs((peek(V, 256) > 0 ? 1 : 0)) >= 0.00001) && (abs((peek(M, trunc(peek(V, 113) + ((peek(V, 256) - 1) * 3) + 0.00001)) > peek(V, 254) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n            break;\n          }\n          if ((abs((peek(V, 256) <= 19 ? 1 : 0)) >= 0.00001)) {\n            t88 = trunc(peek(V, 113) + (peek(V, 256) * 3) + 0.00001);\n            t89 = peek(M, trunc(peek(V, 113) + ((peek(V, 256) - 1) * 3) + 0.00001));\n            poke(M, t89, t88);\n            t90 = trunc(peek(V, 113) + ((peek(V, 256) * 3) + 1) + 0.00001);\n            t91 = peek(M, trunc(peek(V, 113) + (((peek(V, 256) - 1) * 3) + 1) + 0.00001));\n            poke(M, t91, t90);\n            t92 = trunc(peek(V, 113) + ((peek(V, 256) * 3) + 2) + 0.00001);\n            t93 = peek(M, trunc(peek(V, 113) + (((peek(V, 256) - 1) * 3) + 2) + 0.00001));\n            poke(M, t93, t92);\n          }\n          t94 = (peek(V, 256) - 1);\n          poke(V, t94, 256);\n          t87 += 1;\n        }\n        if ((abs((peek(V, 256) < 20 ? 1 : 0)) >= 0.00001)) {\n          t95 = trunc(peek(V, 113) + (peek(V, 256) * 3) + 0.00001);\n          t96 = peek(V, 254);\n          poke(M, t96, t95);\n          t97 = trunc(peek(V, 113) + ((peek(V, 256) * 3) + 1) + 0.00001);\n          t98 = peek(V, 252);\n          poke(M, t98, t97);\n          t99 = trunc(peek(V, 113) + ((peek(V, 256) * 3) + 2) + 0.00001);\n          t100 = peek(V, 253);\n          poke(M, t100, t99);\n        }\n        t101 = (peek(V, 251) + 1);\n        poke(V, t101, 251);\n        t102 = (peek(V, 253) + 1);\n        poke(V, t102, 253);\n      }\n      t103 = (peek(V, 252) + 1);\n      poke(V, t103, 252);\n    }\n    poke(V, (-0.9), 257);\n    poke(V, 0, 258);\n    poke(V, 0, 259);\n    poke(V, 5900, 260);\n    poke(V, 5950, 261);\n    t104 = (1 - (((2 * 3.141592653589793) * 10) / peek(V, 89)));\n    poke(V, t104, 262);\n    poke(V, 1, 263);\n    poke(V, 6400, 264);\n    poke(V, 6480, 265);\n    t105 = peek(V, 264);\n    t106 = min(trunc(100), 8388608);\n    for (t107 = 0; t107 < t106; t107 += 1) {\n      poke(M, 0, trunc(t105 + t107 + 0.00001));\n    }\n    t108 = f_trim_row(V, M, mq, 0, 0, (-10.1), (-19.1), (-14.5), (-12.6), (-20), (-2.5));\n    t109 = f_trim_row(V, M, mq, 0, 1, 1.1, (-10.4), (-2.7), (-2), (-11.3), (-4.3));\n    t110 = f_trim_row(V, M, mq, 0, 2, (-7.7), (-3.8), 8.5, 1.1, (-2.1), (-1.4));\n    t111 = f_trim_row(V, M, mq, 0, 3, (-5.2), (-1.7), 3.4, (-1.9), (-6.1), 11);\n    t112 = f_trim_row(V, M, mq, 0, 4, (-4), (-0.8), 12.5, 4.5, 2, 1.9);\n    t113 = f_trim_row(V, M, mq, 0, 5, (-6.2), (-3.7), 8.4, 2.2, (-2.1), (-0.2));\n    t114 = f_trim_row(V, M, mq, 1, 0, (-8.7), (-14.5), (-10.7), (-7.7), (-18), 0.6);\n    t115 = f_trim_row(V, M, mq, 1, 1, 2.6, (-5.6), 0, (-1.9), (-8.1), (-2.7));\n    t116 = f_trim_row(V, M, mq, 1, 2, 2, 5.1, 18.3, 11, 7.7, 8.9);\n    t117 = f_trim_row(V, M, mq, 1, 3, (-3.1), 3.7, 8.7, 4.1, (-0.7), 14.8);\n    t118 = f_trim_row(V, M, mq, 1, 4, 3.1, 6.5, 19.3, 11.8, 8.8, 9.6);\n    t119 = f_trim_row(V, M, mq, 1, 5, 14.3, 16.7, 20, 20, 19.5, 19.4);\n    poke(V, 0, 250);\n    t120 = min(1048576, trunc(13));\n    for (t121 = 0; t121 < t120; t121 += 1) {\n      t122 = trunc(peek(V, 265) + peek(V, 250) + 0.00001);\n      poke(M, 0, t122);\n      t123 = (peek(V, 250) + 1);\n      poke(V, t123, 250);\n    }\n    t124 = trunc(peek(V, 265) + 0.00001);\n    poke(M, 0, t124);\n    t125 = trunc(peek(V, 265) + 1 + 0.00001);\n    poke(M, 5.3, t125);\n    t126 = trunc(peek(V, 265) + 2 + 0.00001);\n    poke(M, 0.2, t126);\n    t127 = trunc(peek(V, 265) + 3 + 0.00001);\n    poke(M, 5, t127);\n    t128 = trunc(peek(V, 265) + 4 + 0.00001);\n    poke(M, 5.3, t128);\n    t129 = trunc(peek(V, 265) + 5 + 0.00001);\n    poke(M, 2, t129);\n    t130 = trunc(peek(V, 265) + 6 + 0.00001);\n    poke(M, 0.6, t130);\n    t131 = trunc(peek(V, 265) + 7 + 0.00001);\n    poke(M, 0, t131);\n    t132 = trunc(peek(V, 265) + 8 + 0.00001);\n    poke(M, (-0.1), t132);\n    t133 = trunc(peek(V, 265) + 9 + 0.00001);\n    poke(M, 0, t133);\n    t134 = trunc(peek(V, 265) + 10 + 0.00001);\n    poke(M, (-3.6), t134);\n    t135 = trunc(peek(V, 265) + 11 + 0.00001);\n    poke(M, (-2.5), t135);\n    t136 = trunc(peek(V, 265) + 12 + 0.00001);\n    poke(M, (-0.5), t136);\n    poke(V, 0.012, 267);\n    poke(V, 0.0003, 268);\n    poke(V, 12000, 269);\n    poke(V, 15, 270);\n    poke(V, 2700000, 271);\n    poke(V, 0.92, 272);\n    poke(V, 2, 273);\n    poke(V, 0.88, 274);\n    poke(V, 4000, 275);\n    poke(V, 0.6, 276);\n    poke(V, 2, 277);\n    poke(V, 3, 278);\n    poke(V, 1.5, 279);\n    poke(V, 6, 280);\n    poke(V, 0.8, 281);\n    poke(V, 0.015, 282);\n    poke(V, 25, 283);\n    poke(V, 0.12, 284);\n    poke(V, 0.06, 285);\n    poke(V, 0.04, 286);\n    poke(V, 0.6, 287);\n    poke(V, 0.25, 288);\n    poke(V, 0, 289);\n    poke(V, 1, 290);\n    poke(V, 0.2, 291);\n    poke(V, 2.5, 292);\n    poke(V, 0, 293);\n    poke(V, 0, 294);\n    poke(V, 3, 295);\n    poke(V, 3, 296);\n    poke(V, 0.7, 297);\n    poke(V, (-1), 298);\n    poke(V, 1, 299);\n    poke(V, 100, 300);\n    poke(V, 0.0045, 301);\n    poke(V, 124, 302);\n    poke(V, 113, 303);\n    poke(V, 148, 304);\n    poke(V, 1.5, 305);\n    poke(V, 0.5, 306);\n    poke(V, 1.333, 307);\n    poke(V, 0.3, 308);\n    poke(V, 16, 309);\n    poke(V, 7, 310);\n    poke(V, 6, 311);\n    poke(V, 5, 312);\n    t137 = (1 / peek(V, 89));\n    poke(V, t137, 313);\n    t138 = exp(((-1) / (0.05 * peek(V, 89))));\n    poke(V, t138, 314);\n    t139 = (900 / peek(V, 89));\n    poke(V, t139, 315);\n    t140 = exp(((-1) / (0.3 * peek(V, 89))));\n    poke(V, t140, 316);\n    poke(V, 0, 317);\n    t141 = (1 - exp(((-1) / (0.0005 * peek(V, 89)))));\n    poke(V, t141, 318);\n    t142 = exp(((-1) / (0.15 * peek(V, 89))));\n    poke(V, t142, 319);\n    poke(V, 0, 320);\n    poke(V, 0.35, 321);\n    poke(V, 1, 322);\n    poke(V, 1, 323);\n    t143 = (1 - exp(((-1) / (0.003 * peek(V, 89)))));\n    poke(V, t143, 324);\n    t144 = (1 - exp(((-1) / (0.2 * peek(V, 89)))));\n    poke(V, t144, 325);\n    poke(V, 1, 326);\n    poke(V, 1, 327);\n    poke(V, 1, 328);\n    poke(V, 0, 329);\n    poke(V, 0, 330);\n    poke(V, 0, 331);\n    poke(V, 0, 332);\n    poke(V, 0, 333);\n    poke(V, 0, 334);\n    poke(V, 0, 335);\n    poke(V, 0, 336);\n    poke(V, 0, 337);\n    poke(V, 0, 338);\n    poke(V, 0, 339);\n    poke(V, 0, 340);\n    poke(V, 0, 341);\n    poke(V, 1, 342);\n    t145 = peek(V, 121);\n    t146 = min(trunc(100), 8388608);\n    for (t147 = 0; t147 < t146; t147 += 1) {\n      poke(M, 0, trunc(t145 + t147 + 0.00001));\n    }\n    t148 = peek(V, 126);\n    t149 = min(trunc((8 * peek(V, 127))), 8388608);\n    for (t150 = 0; t150 < t149; t150 += 1) {\n      poke(M, 0, trunc(t148 + t150 + 0.00001));\n    }\n    t151 = peek(V, 261);\n    t152 = min(trunc(8), 8388608);\n    for (t153 = 0; t153 < t152; t153 += 1) {\n      poke(M, 0, trunc(t151 + t153 + 0.00001));\n    }\n    poke(V, 0, 343);\n    t154 = f_all_off(V, M, mq);\n    t155 = f_update_globals(V, M, mq);\n    poke(V, 690000, 439);\n    t156 = peek(V, 439);\n    poke(V, t156, 440);\n    t157 = (peek(V, 439) + 100);\n    poke(V, t157, 441);\n    t158 = (peek(V, 439) + 1200);\n    poke(V, t158, 442);\n    t159 = (peek(V, 439) + 2400);\n    poke(V, t159, 443);\n    t160 = (peek(V, 439) + 2420);\n    poke(V, t160, 444);\n    t161 = (peek(V, 439) + 2440);\n    poke(V, t161, 445);\n    poke(V, 700000, 446);\n    poke(V, 4000, 447);\n    poke(V, 725000, 448);\n    poke(V, 25000, 449);\n    poke(V, 14200, 450);\n    poke(V, 16, 451);\n    poke(V, 13100, 452);\n    poke(V, 20, 453);\n    poke(V, 19, 454);\n    t162 = f_pdef(V, M, mq, 0, 0, 0, 5, 12, 0, 12, 2, 0, 1, 2, 0, 0, 70, 100, 0, 100, 20, 50, 0);\n    t163 = f_pdef(V, M, mq, 1, 1, 3, 0, 7, 1, 7, 0, 1, 0, 0, 0, 4, 70, 100, 10, 100, 15, 60, 0);\n    t164 = f_pdef(V, M, mq, 2, 4, 5, 2, 8, 2, 8, 0, 1, 4, 2, 0, 1, 70, 100, 0, 100, 12, 60, 0);\n    t165 = f_pdef(V, M, mq, 3, 0, 1, 5, 5, 0, 5, 2, 0, 2, 3, 0, 2, 75, 100, 0, 100, 20, 50, 0);\n    t166 = f_pdef(V, M, mq, 4, 3, 4, 4, 6, 4, 6, 0, 1, 4, 2, 0, 1, 60, 100, 20, 100, 10, 50, 0);\n    t167 = f_pdef(V, M, mq, 5, 0, 1, 5, 17, 0, 17, 2, 0, 2, 2, 0, 0, 80, 200, 0, 100, 20, 50, 0);\n    t168 = f_pdef(V, M, mq, 6, 2, 4, 0, 13, 3, 13, 0, 3, 4, 1, 0, 4, 70, 100, 0, 100, 20, 40, 0);\n    t169 = f_pdef(V, M, mq, 7, 4, 5, 1, 9, 3, 9, 1, 2, 4, 0, 2, 0, 80, 100, 0, 100, 30, 60, 0);\n    t170 = f_pdef(V, M, mq, 8, 1, 5, 3, 19, 4, 19, 0, 1, 4, 0, 0, 1, 80, 150, 0, 150, 25, 50, 0);\n    t171 = f_pdef(V, M, mq, 9, 0, 1, 5, 0, 2, 0, 3, 1, 1, 2, 0, 0, 70, 100, 0, 100, 20, 40, 0);\n    t172 = f_pdef(V, M, mq, 10, 1, 3, 2, 7, 2, 7, 0, 1, 4, 2, 0, 4, 70, 100, 0, 100, 8, 50, 0);\n    t173 = f_pdef(V, M, mq, 11, 2, 2, 0, 4, 1, 10, 0, 1, 4, 1, 0, 1, 70, 100, 0, 100, 12, 50, 0);\n    t174 = f_pdef(V, M, mq, 12, 0, 0, 4, 18, 3, 18, 3, 1, 4, 2, 0, 4, 70, 100, 0, 100, 20, 50, 0);\n    t175 = f_pdef(V, M, mq, 13, 0, 1, 5, 16, 0, 16, 2, 0, 3, 3, 0, 0, 75, 100, 0, 100, 20, 50, 1);\n    t176 = f_pdef(V, M, mq, 14, 5, 2, 2, 3, 2, 3, 0, 3, 4, 2, 0, 4, 60, 100, 0, 100, 15, 50, 0);\n    t177 = f_pdef(V, M, mq, 15, 4, 2, 3, 2, 4, 2, 0, 1, 4, 2, 0, 1, 80, 100, 0, 200, 20, 50, 0);\n    t178 = f_pdef(V, M, mq, 16, 0, 1, 5, 20, 2, 20, 3, 1, 1, 2, 0, 0, 65, 100, 0, 100, 20, 40, 0);\n    t179 = f_pdef(V, M, mq, 17, 0, 1, 1, 26, 3, 24, 2, 1, 4, 2, 0, 0, 90, 100, 0, 100, 20, 50, 0);\n    t180 = f_pdef(V, M, mq, 18, 3, 4, 0, 0, 3, 27, 0, 2, 0, 0, 0, 3, 75, 100, 0, 100, 12, 50, 0);\n    poke(V, 0, 456);\n    poke(V, 2, 457);\n    poke(V, 60, 458);\n    poke(V, 1000000, 459);\n    poke(V, (-1), 460);\n    poke(V, (-1), 461);\n    poke(V, (-1), 462);\n    poke(V, 0, 463);\n    poke(V, 0, 464);\n    t181 = f_update_globals(V, M, mq);\n    poke(V, 1, 64);\n  }\n  // a moved slider runs @slider\n  moved = 0;\n  if (slider1 != peek(V, 65)) {\n    poke(V, slider1, 65);\n    poke(V, slider1, 0);\n    moved = 1;\n  }\n  if (slider2 != peek(V, 66)) {\n    poke(V, slider2, 66);\n    poke(V, slider2, 1);\n    moved = 1;\n  }\n  if (slider3 != peek(V, 67)) {\n    poke(V, slider3, 67);\n    poke(V, slider3, 2);\n    moved = 1;\n  }\n  if (slider4 != peek(V, 68)) {\n    poke(V, slider4, 68);\n    poke(V, slider4, 3);\n    moved = 1;\n  }\n  if (slider5 != peek(V, 69)) {\n    poke(V, slider5, 69);\n    poke(V, slider5, 4);\n    moved = 1;\n  }\n  if (slider6 != peek(V, 70)) {\n    poke(V, slider6, 70);\n    poke(V, slider6, 5);\n    moved = 1;\n  }\n  if (slider7 != peek(V, 71)) {\n    poke(V, slider7, 71);\n    poke(V, slider7, 6);\n    moved = 1;\n  }\n  if (slider8 != peek(V, 72)) {\n    poke(V, slider8, 72);\n    poke(V, slider8, 7);\n    moved = 1;\n  }\n  if (slider9 != peek(V, 73)) {\n    poke(V, slider9, 73);\n    poke(V, slider9, 8);\n    moved = 1;\n  }\n  if (slider10 != peek(V, 74)) {\n    poke(V, slider10, 74);\n    poke(V, slider10, 9);\n    moved = 1;\n  }\n  if (slider11 != peek(V, 75)) {\n    poke(V, slider11, 75);\n    poke(V, slider11, 10);\n    moved = 1;\n  }\n  if (slider12 != peek(V, 76)) {\n    poke(V, slider12, 76);\n    poke(V, slider12, 11);\n    moved = 1;\n  }\n  if (slider13 != peek(V, 77)) {\n    poke(V, slider13, 77);\n    poke(V, slider13, 12);\n    moved = 1;\n  }\n  if (slider14 != peek(V, 78)) {\n    poke(V, slider14, 78);\n    poke(V, slider14, 13);\n    moved = 1;\n  }\n  if (slider15 != peek(V, 79)) {\n    poke(V, slider15, 79);\n    poke(V, slider15, 14);\n    moved = 1;\n  }\n  if (slider16 != peek(V, 80)) {\n    poke(V, slider16, 80);\n    poke(V, slider16, 15);\n    moved = 1;\n  }\n  if (slider17 != peek(V, 81)) {\n    poke(V, slider17, 81);\n    poke(V, slider17, 16);\n    moved = 1;\n  }\n  if (slider18 != peek(V, 82)) {\n    poke(V, slider18, 82);\n    poke(V, slider18, 17);\n    moved = 1;\n  }\n  if (slider19 != peek(V, 83)) {\n    poke(V, slider19, 83);\n    poke(V, slider19, 18);\n    moved = 1;\n  }\n  if (slider20 != peek(V, 84)) {\n    poke(V, slider20, 84);\n    poke(V, slider20, 19);\n    moved = 1;\n  }\n  if (slider21 != peek(V, 85)) {\n    poke(V, slider21, 85);\n    poke(V, slider21, 20);\n    moved = 1;\n  }\n  if (slider22 != peek(V, 86)) {\n    poke(V, slider22, 86);\n    poke(V, slider22, 21);\n    moved = 1;\n  }\n  if (slider23 != peek(V, 87)) {\n    poke(V, slider23, 87);\n    poke(V, slider23, 22);\n    moved = 1;\n  }\n  if (moved != 0) {\n    t182 = f_update_globals(V, M, mq);\n  }\n  // @block, every 32 samples\n  if (peek(V, 465) <= 0) {\n    poke(V, 32, 465);\n    poke(V, tempo, 92);\n    poke(V, play_state, 466);\n    poke(V, beat_position, 467);\n    poke(V, beat_position * 60 / max(1, tempo), 468);\n    poke(V, ts_num, 93);\n    poke(V, ts_denom, 94);\n    poke(V, 0, 469);\n    t183 = 0;\n    while (t183 < 1048576) {\n      t184 = 0;\n      if (peek(V, 470) < peek(mq, 0)) {\n        t185 = 1 + 3 * eel_mod(peek(V, 470), 256);\n        t186 = peek(mq, t185);\n        t187 = peek(mq, t185 + 1);\n        t188 = peek(mq, t185 + 2);\n        poke(V, peek(V, 470) + 1, 470);\n        poke(V, 0, 471);\n        poke(V, t186, 472);\n        poke(V, t187, 473);\n        poke(V, t188, 474);\n        t184 = t186;\n      }\n      if (!(abs(t184) >= 0.00001)) {\n        break;\n      }\n      if ((abs((peek(V, 469) < peek(V, 123) ? 1 : 0)) >= 0.00001)) {\n        t189 = trunc(peek(V, 122) + (peek(V, 469) * 4) + 0.00001);\n        t190 = peek(V, 471);\n        poke(M, t190, t189);\n        t191 = trunc(peek(V, 122) + ((peek(V, 469) * 4) + 1) + 0.00001);\n        t192 = peek(V, 472);\n        poke(M, t192, t191);\n        t193 = trunc(peek(V, 122) + ((peek(V, 469) * 4) + 2) + 0.00001);\n        t194 = peek(V, 473);\n        poke(M, t194, t193);\n        t195 = trunc(peek(V, 122) + ((peek(V, 469) * 4) + 3) + 0.00001);\n        t196 = peek(V, 474);\n        poke(M, t196, t195);\n        t197 = (peek(V, 469) + 1);\n        poke(V, t197, 469);\n      }\n      t183 += 1;\n    }\n    if ((abs(peek(V, 475)) >= 0.00001)) {\n      if ((abs((peek(V, 469) < peek(V, 123) ? 1 : 0)) >= 0.00001)) {\n        t198 = trunc(peek(V, 122) + (peek(V, 469) * 4) + 0.00001);\n        poke(M, 0, t198);\n        t199 = trunc(peek(V, 122) + ((peek(V, 469) * 4) + 1) + 0.00001);\n        poke(M, 400, t199);\n        t200 = trunc(peek(V, 122) + ((peek(V, 469) * 4) + 2) + 0.00001);\n        t201 = peek(V, 458);\n        poke(M, t201, t200);\n        t202 = trunc(peek(V, 122) + ((peek(V, 469) * 4) + 3) + 0.00001);\n        poke(M, 100, t202);\n        t203 = (peek(V, 469) + 1);\n        poke(V, t203, 469);\n      }\n      poke(V, 0, 475);\n      t204 = (1.2 * peek(V, 89));\n      poke(V, t204, 476);\n      poke(V, 1, 477);\n    }\n    if ((abs(peek(V, 477)) >= 0.00001)) {\n      t205 = peek(V, 91);\n      t206 = (peek(V, 476) - t205);\n      poke(V, t206, 476);\n      if ((abs((peek(V, 476) <= 0 ? 1 : 0)) >= 0.00001)) {\n        if ((abs((peek(V, 469) < peek(V, 123) ? 1 : 0)) >= 0.00001)) {\n          t207 = trunc(peek(V, 122) + (peek(V, 469) * 4) + 0.00001);\n          poke(M, 0, t207);\n          t208 = trunc(peek(V, 122) + ((peek(V, 469) * 4) + 1) + 0.00001);\n          poke(M, 384, t208);\n          t209 = trunc(peek(V, 122) + ((peek(V, 469) * 4) + 2) + 0.00001);\n          t210 = peek(V, 458);\n          poke(M, t210, t209);\n          t211 = trunc(peek(V, 122) + ((peek(V, 469) * 4) + 3) + 0.00001);\n          poke(M, 0, t211);\n          t212 = (peek(V, 469) + 1);\n          poke(V, t212, 469);\n        }\n        poke(V, 0, 477);\n      }\n    }\n    if ((abs(peek(V, 478)) >= 0.00001)) {\n      t213 = f_update_globals(V, M, mq);\n      poke(V, 0, 478);\n    }\n    poke(V, 0, 479);\n    poke(V, 0, 480);\n    t214 = (peek(V, 327) * ((abs(peek(V, 329)) >= 0.00001) ? peek(V, 328) : 1));\n    poke(V, t214, 326);\n  }\n  poke(V, peek(V, 465) - 1, 465);\n  // @sample\n  poke(V, 0, 481);\n  poke(V, 0, 482);\n  t215 = 0;\n  while (t215 < 1048576) {\n    if (!(abs((((abs((peek(V, 479) < peek(V, 469) ? 1 : 0)) >= 0.00001) && (abs((peek(M, trunc(peek(V, 122) + (peek(V, 479) * 4) + 0.00001)) <= peek(V, 480) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      break;\n    }\n    t216 = (eel_band(peek(M, trunc(peek(V, 122) + ((peek(V, 479) * 4) + 1) + 0.00001)), 256) > 0 ? 1 : 0);\n    poke(V, t216, 483);\n    t217 = eel_band(peek(M, trunc(peek(V, 122) + ((peek(V, 479) * 4) + 1) + 0.00001)), 240);\n    poke(V, t217, 484);\n    t218 = peek(M, trunc(peek(V, 122) + ((peek(V, 479) * 4) + 2) + 0.00001));\n    poke(V, t218, 485);\n    t219 = peek(M, trunc(peek(V, 122) + ((peek(V, 479) * 4) + 3) + 0.00001));\n    poke(V, t219, 486);\n    if ((abs((((abs((abs(peek(V, 484) - 144) < 0.00001 ? 1 : 0)) >= 0.00001) && (abs((peek(V, 486) > 0 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n      t220 = f_note_on(V, M, mq, peek(V, 485), peek(V, 486), peek(V, 483));\n    }\n    else {\n      if ((abs((((abs((abs(peek(V, 484) - 128) < 0.00001 ? 1 : 0)) >= 0.00001) || (abs((((abs((abs(peek(V, 484) - 144) < 0.00001 ? 1 : 0)) >= 0.00001) && (abs((abs(peek(V, 486) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n        t221 = f_note_off(V, M, mq, peek(V, 485), peek(V, 483));\n      }\n      else {\n        if ((abs((abs(peek(V, 484) - 224) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n          t222 = ((((peek(V, 486) * 128) + peek(V, 485)) - 8192) / 8192);\n          poke(V, t222, 332);\n        }\n        else {\n          if ((abs((abs(peek(V, 484) - 208) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n            t223 = (peek(V, 485) / 127);\n            poke(V, t223, 330);\n          }\n          else {\n            if ((abs((abs(peek(V, 484) - 176) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n              if ((abs((abs(peek(V, 485) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n                t224 = (peek(V, 486) / 127);\n                poke(V, t224, 331);\n              }\n              else {\n                if ((abs((abs(peek(V, 485) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n                  t225 = (peek(V, 486) / 127);\n                  poke(V, t225, 328);\n                  poke(V, 1, 329);\n                  t226 = (peek(V, 327) * peek(V, 328));\n                  poke(V, t226, 326);\n                }\n                else {\n                  if ((abs((abs(peek(V, 485) - 11) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n                    t227 = (peek(V, 486) / 127);\n                    poke(V, t227, 327);\n                    t228 = (peek(V, 327) * ((abs(peek(V, 329)) >= 0.00001) ? peek(V, 328) : 1));\n                    poke(V, t228, 326);\n                  }\n                  else {\n                    if ((abs((abs(peek(V, 485) - 64) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n                      t229 = (peek(V, 486) >= 64 ? 1 : 0);\n                      poke(V, t229, 334);\n                      if ((abs(((abs(peek(V, 334)) >= 0.00001) ? 0 : 1)) >= 0.00001)) {\n                        t230 = f_pedal_up(V, M, mq);\n                      }\n                    }\n                    else {\n                      if ((abs((abs(peek(V, 485) - 67) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n                        t231 = (peek(V, 486) >= 64 ? 1 : 0);\n                        poke(V, t231, 335);\n                      }\n                      else {\n                        if ((abs((((abs((abs(peek(V, 485) - 120) < 0.00001 ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 485) - 123) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n                          t232 = f_all_off(V, M, mq);\n                        }\n                      }\n                    }\n                  }\n                }\n              }\n            }\n          }\n        }\n      }\n    }\n    t233 = (peek(V, 479) + 1);\n    poke(V, t233, 479);\n    t215 += 1;\n  }\n  t234 = (peek(V, 480) + 1);\n  poke(V, t234, 480);\n  t235 = (peek(V, 340) - 1);\n  poke(V, t235, 340);\n  if ((abs((peek(V, 340) <= 0 ? 1 : 0)) >= 0.00001)) {\n    poke(V, 16, 340);\n    t236 = (16 * peek(V, 313));\n    t237 = (peek(V, 339) + t236);\n    poke(V, t237, 339);\n    t238 = ((16 * peek(V, 313)) * 5.5);\n    t239 = (peek(V, 341) + t238);\n    poke(V, t239, 341);\n    if ((abs((peek(V, 341) >= 1 ? 1 : 0)) >= 0.00001)) {\n      t240 = (peek(V, 341) - 1);\n      poke(V, t240, 341);\n    }\n    t241 = ((abs((abs(peek(V, 357) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? ((-0.4) * peek(V, 331)) : ((abs((abs(peek(V, 357) - 3) < 0.00001 ? 1 : 0)) >= 0.00001) ? (2 * peek(V, 331)) : ((abs((abs(peek(V, 357) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? ((0.3 * peek(V, 331)) * sin(((2 * 3.141592653589793) * peek(V, 341)))) : 0)));\n    poke(V, t241, 333);\n    t242 = ((abs((abs(peek(V, 357) - 4) < 0.00001 ? 1 : 0)) >= 0.00001) ? (1 - ((0.3 * peek(V, 331)) * (0.5 + (0.5 * sin((((2 * 3.141592653589793) * peek(V, 341)) + 1.2)))))) : ((abs((abs(peek(V, 357) - 2) < 0.00001 ? 1 : 0)) >= 0.00001) ? (1 - (0.3 * peek(V, 331))) : 1));\n    poke(V, t242, 342);\n    poke(V, 0, 600);\n    poke(V, 0, 601);\n    poke(V, 0, 602);\n    t243 = min(1048576, trunc(peek(V, 99)));\n    for (t244 = 0; t244 < t243; t244 += 1) {\n      t245 = (peek(V, 97) + (peek(V, 600) * peek(V, 98)));\n      poke(V, t245, 603);\n      if ((abs(peek(M, trunc(peek(V, 603) + peek(V, 131) + 0.00001))) >= 0.00001)) {\n        t246 = f_voice_control(V, M, mq, peek(V, 603));\n        t247 = (peek(M, trunc(peek(V, 603) + peek(V, 141) + 0.00001)) * peek(M, trunc(peek(V, 603) + peek(V, 141) + 0.00001)));\n        poke(V, t247, 604);\n        t248 = peek(V, 604);\n        t249 = (peek(V, 601) + t248);\n        poke(V, t249, 601);\n        t250 = (peek(V, 604) * peek(V, 604));\n        t251 = (peek(V, 602) + t250);\n        poke(V, t251, 602);\n      }\n      t252 = (peek(V, 600) + 1);\n      poke(V, t252, 600);\n    }\n    t253 = ((abs((peek(V, 602) > 0 ? 1 : 0)) >= 0.00001) ? pow(max(1, ((peek(V, 601) * peek(V, 601)) / peek(V, 602))), (-peek(V, 321))) : 1);\n    poke(V, t253, 323);\n  }\n  t254 = ((peek(V, 323) - peek(V, 322)) * ((abs((peek(V, 323) < peek(V, 322) ? 1 : 0)) >= 0.00001) ? peek(V, 324) : peek(V, 325)));\n  t255 = (peek(V, 322) + t254);\n  poke(V, t255, 322);\n  poke(V, 0, 605);\n  poke(V, 0, 606);\n  poke(V, 0, 607);\n  poke(V, 0, 608);\n  poke(V, 0, 609);\n  poke(V, 0, 600);\n  t256 = min(1048576, trunc(peek(V, 99)));\n  for (t257 = 0; t257 < t256; t257 += 1) {\n    t258 = (peek(V, 97) + (peek(V, 600) * peek(V, 98)));\n    poke(V, t258, 603);\n    if ((abs(peek(M, trunc(peek(V, 603) + peek(V, 131) + 0.00001))) >= 0.00001)) {\n      t259 = f_voice_tick(V, M, mq, peek(V, 603));\n      t260 = (peek(V, 674) * peek(M, trunc(peek(V, 603) + peek(V, 175) + 0.00001)));\n      t261 = (peek(V, 605) + t260);\n      poke(V, t261, 605);\n      t262 = (peek(V, 674) * peek(M, trunc(peek(V, 603) + peek(V, 176) + 0.00001)));\n      t263 = (peek(V, 606) + t262);\n      poke(V, t263, 606);\n      t264 = (peek(V, 675) * peek(M, trunc(peek(V, 603) + peek(V, 175) + 0.00001)));\n      t265 = (peek(V, 607) + t264);\n      poke(V, t265, 607);\n      t266 = (peek(V, 675) * peek(M, trunc(peek(V, 603) + peek(V, 176) + 0.00001)));\n      t267 = (peek(V, 608) + t266);\n      poke(V, t267, 608);\n      t268 = (peek(V, 609) + 1);\n      poke(V, t268, 609);\n    }\n    t269 = (peek(V, 600) + 1);\n    poke(V, t269, 600);\n  }\n  t270 = peek(V, 322);\n  t271 = (peek(V, 605) * t270);\n  poke(V, t271, 605);\n  t272 = peek(V, 322);\n  t273 = (peek(V, 606) * t272);\n  poke(V, t273, 606);\n  t274 = peek(V, 322);\n  t275 = (peek(V, 607) * t274);\n  poke(V, t275, 607);\n  t276 = peek(V, 322);\n  t277 = (peek(V, 608) * t276);\n  poke(V, t277, 608);\n  if ((abs((((abs((abs(peek(V, 350) - 0) < 0.00001 ? 1 : 0)) >= 0.00001) || (abs((abs(peek(V, 350) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) ? 1 : 0)) >= 0.00001)) {\n    t278 = (peek(V, 605) + (peek(V, 363) * (peek(V, 607) - peek(V, 605))));\n    poke(V, t278, 676);\n    t279 = (peek(V, 606) + (peek(V, 363) * (peek(V, 608) - peek(V, 606))));\n    poke(V, t279, 677);\n    t280 = (peek(V, 120) + 5);\n    t281 = (peek(V, 121) + 4);\n    t282 = f_bq(V, M, mq, peek(V, 120), peek(V, 121), peek(V, 676));\n    t283 = f_bq(V, M, mq, t280, t281, t282);\n    poke(V, t283, 676);\n    t284 = (peek(V, 120) + 5);\n    t285 = (peek(V, 121) + 12);\n    t286 = f_bq(V, M, mq, peek(V, 120), (peek(V, 121) + 8), peek(V, 677));\n    t287 = f_bq(V, M, mq, t284, t285, t286);\n    poke(V, t287, 677);\n  }\n  else {\n    t288 = (peek(V, 120) + 5);\n    t289 = (peek(V, 121) + 4);\n    t290 = f_bq(V, M, mq, peek(V, 120), peek(V, 121), peek(V, 605));\n    t291 = f_bq(V, M, mq, t288, t289, t290);\n    poke(V, t291, 676);\n    t292 = (peek(V, 120) + 5);\n    t293 = (peek(V, 121) + 12);\n    t294 = f_bq(V, M, mq, peek(V, 120), (peek(V, 121) + 8), peek(V, 606));\n    t295 = f_bq(V, M, mq, t292, t293, t294);\n    poke(V, t295, 677);\n    t296 = (0.5 * (peek(V, 676) + peek(V, 677)));\n    poke(V, t296, 679);\n    t297 = (peek(V, 679) - peek(V, 680));\n    poke(V, t297, 681);\n    t298 = peek(V, 682);\n    poke(V, t298, 680);\n    t299 = peek(V, 679);\n    poke(V, t299, 682);\n    poke(V, 0, 683);\n    poke(V, 0, 684);\n    t300 = peek(V, 114);\n    poke(V, t300, 685);\n    t301 = min(1048576, trunc(peek(V, 259)));\n    for (t302 = 0; t302 < t301; t302 += 1) {\n      t303 = (((peek(M, trunc(peek(V, 685) + 0.00001)) * peek(M, trunc(peek(V, 685) + 2 + 0.00001))) - (peek(M, trunc(peek(V, 685) + 1 + 0.00001)) * peek(M, trunc(peek(V, 685) + 3 + 0.00001)))) + (peek(M, trunc(peek(V, 685) + 4 + 0.00001)) * peek(V, 681)));\n      poke(V, t303, 686);\n      t304 = trunc(peek(V, 685) + 3 + 0.00001);\n      t305 = peek(M, trunc(peek(V, 685) + 2 + 0.00001));\n      poke(M, t305, t304);\n      t306 = trunc(peek(V, 685) + 2 + 0.00001);\n      t307 = peek(V, 686);\n      poke(M, t307, t306);\n      t308 = (peek(V, 686) * peek(M, trunc(peek(V, 685) + 5 + 0.00001)));\n      t309 = (peek(V, 683) + t308);\n      poke(V, t309, 683);\n      t310 = (peek(V, 686) * peek(M, trunc(peek(V, 685) + 6 + 0.00001)));\n      t311 = (peek(V, 684) + t310);\n      poke(V, t311, 684);\n      t312 = peek(V, 115);\n      t313 = (peek(V, 685) + t312);\n      poke(V, t313, 685);\n    }\n    t314 = (peek(V, 363) * ((3 * peek(V, 683)) - peek(V, 676)));\n    t315 = (peek(V, 676) + t314);\n    poke(V, t315, 676);\n    t316 = (peek(V, 363) * ((3 * peek(V, 684)) - peek(V, 677)));\n    t317 = (peek(V, 677) + t316);\n    poke(V, t317, 677);\n  }\n  t318 = (peek(V, 120) + 10);\n  poke(V, t318, 687);\n  t319 = (peek(V, 687) + 10);\n  t320 = (peek(V, 121) + 36);\n  t321 = (peek(V, 687) + 5);\n  t322 = (peek(V, 121) + 32);\n  t323 = f_bq(V, M, mq, peek(V, 687), (peek(V, 121) + 28), peek(V, 676));\n  t324 = f_bq(V, M, mq, t321, t322, t323);\n  t325 = f_bq(V, M, mq, t319, t320, t324);\n  poke(V, t325, 688);\n  t326 = (peek(V, 687) + 10);\n  t327 = (peek(V, 121) + 48);\n  t328 = (peek(V, 687) + 5);\n  t329 = (peek(V, 121) + 44);\n  t330 = f_bq(V, M, mq, peek(V, 687), (peek(V, 121) + 40), peek(V, 677));\n  t331 = f_bq(V, M, mq, t328, t329, t330);\n  t332 = f_bq(V, M, mq, t326, t327, t331);\n  poke(V, t332, 689);\n  if ((abs((abs(peek(V, 353) - 0) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n    t333 = f_tanh_(V, M, mq, (1.3 * peek(V, 688)));\n    t334 = (t333 / 1.3);\n    poke(V, t334, 688);\n    t335 = f_tanh_(V, M, mq, (1.3 * peek(V, 689)));\n    t336 = (t335 / 1.3);\n    poke(V, t336, 689);\n  }\n  else {\n    if ((abs((abs(peek(V, 353) - 1) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n      t337 = peek(V, 688);\n      poke(V, t337, 690);\n      t338 = peek(V, 689);\n      poke(V, t338, 691);\n      poke(V, 0, 692);\n      t339 = min(1048576, trunc(4));\n      for (t340 = 0; t340 < t339; t340 += 1) {\n        t341 = (peek(V, 126) + (peek(V, 692) * peek(V, 127)));\n        poke(V, t341, 693);\n        t342 = peek(M, trunc(peek(V, 261) + peek(V, 692) + 0.00001));\n        poke(V, t342, 694);\n        t343 = peek(M, trunc(peek(V, 693) + eel_mod(((peek(V, 694) - peek(M, trunc(peek(V, 260) + peek(V, 692) + 0.00001))) + peek(V, 127)), peek(V, 127)) + 0.00001));\n        poke(V, t343, 695);\n        t344 = (peek(V, 690) + (0.6 * peek(V, 695)));\n        poke(V, t344, 696);\n        t345 = trunc(peek(V, 693) + peek(V, 694) + 0.00001);\n        t346 = peek(V, 696);\n        poke(M, t346, t345);\n        t347 = (peek(V, 695) - (0.6 * peek(V, 696)));\n        poke(V, t347, 690);\n        t348 = trunc(peek(V, 261) + peek(V, 692) + 0.00001);\n        t349 = eel_mod((peek(V, 694) + 1), peek(V, 127));\n        poke(M, t349, t348);\n        t350 = (peek(V, 126) + ((peek(V, 692) + 4) * peek(V, 127)));\n        poke(V, t350, 693);\n        t351 = peek(M, trunc(peek(V, 261) + (peek(V, 692) + 4) + 0.00001));\n        poke(V, t351, 694);\n        t352 = peek(M, trunc(peek(V, 693) + eel_mod(((peek(V, 694) - peek(M, trunc(peek(V, 260) + (peek(V, 692) + 4) + 0.00001))) + peek(V, 127)), peek(V, 127)) + 0.00001));\n        poke(V, t352, 695);\n        t353 = (peek(V, 691) + (0.6 * peek(V, 695)));\n        poke(V, t353, 696);\n        t354 = trunc(peek(V, 693) + peek(V, 694) + 0.00001);\n        t355 = peek(V, 696);\n        poke(M, t355, t354);\n        t356 = (peek(V, 695) - (0.6 * peek(V, 696)));\n        poke(V, t356, 691);\n        t357 = trunc(peek(V, 261) + (peek(V, 692) + 4) + 0.00001);\n        t358 = eel_mod((peek(V, 694) + 1), peek(V, 127));\n        poke(M, t358, t357);\n        t359 = (peek(V, 692) + 1);\n        poke(V, t359, 692);\n      }\n      t360 = ((0.6 * peek(V, 688)) + (0.55 * peek(V, 690)));\n      poke(V, t360, 688);\n      t361 = ((0.6 * peek(V, 689)) + (0.55 * peek(V, 691)));\n      poke(V, t361, 689);\n    }\n    else {\n      if ((abs((abs(peek(V, 353) - 2) < 0.00001 ? 1 : 0)) >= 0.00001)) {\n        t362 = (0.5 * (peek(V, 688) + peek(V, 689)));\n        poke(V, t362, 697);\n        t363 = (peek(V, 697) - peek(V, 698));\n        poke(V, t363, 699);\n        t364 = peek(V, 700);\n        poke(V, t364, 698);\n        t365 = peek(V, 697);\n        poke(V, t365, 700);\n        poke(V, 0, 701);\n        poke(V, 0, 702);\n        t366 = peek(V, 117);\n        poke(V, t366, 685);\n        t367 = min(1048576, trunc(peek(V, 118)));\n        for (t368 = 0; t368 < t367; t368 += 1) {\n          t369 = (((peek(M, trunc(peek(V, 685) + 0.00001)) * peek(M, trunc(peek(V, 685) + 2 + 0.00001))) - (peek(M, trunc(peek(V, 685) + 1 + 0.00001)) * peek(M, trunc(peek(V, 685) + 3 + 0.00001)))) + (peek(M, trunc(peek(V, 685) + 4 + 0.00001)) * peek(V, 699)));\n          poke(V, t369, 686);\n          t370 = trunc(peek(V, 685) + 3 + 0.00001);\n          t371 = peek(M, trunc(peek(V, 685) + 2 + 0.00001));\n          poke(M, t371, t370);\n          t372 = trunc(peek(V, 685) + 2 + 0.00001);\n          t373 = peek(V, 686);\n          poke(M, t373, t372);\n          t374 = (peek(V, 686) * peek(M, trunc(peek(V, 685) + 5 + 0.00001)));\n          t375 = (peek(V, 701) + t374);\n          poke(V, t375, 701);\n          t376 = (peek(V, 686) * peek(M, trunc(peek(V, 685) + 6 + 0.00001)));\n          t377 = (peek(V, 702) + t376);\n          poke(V, t377, 702);\n          t378 = (peek(V, 685) + 8);\n          poke(V, t378, 685);\n        }\n        t379 = (2 * peek(V, 701));\n        t380 = (peek(V, 688) + t379);\n        poke(V, t380, 688);\n        t381 = (2 * peek(V, 702));\n        t382 = (peek(V, 689) + t381);\n        poke(V, t382, 689);\n      }\n      else {\n        t383 = f_tanh_(V, M, mq, (2 * peek(V, 688)));\n        t384 = (t383 * 0.5);\n        poke(V, t384, 688);\n        t385 = f_tanh_(V, M, mq, (2 * peek(V, 689)));\n        t386 = (t385 * 0.5);\n        poke(V, t386, 689);\n      }\n    }\n  }\n  t387 = (((peek(V, 367) * peek(V, 342)) * peek(V, 263)) * peek(V, 290));\n  poke(V, t387, 703);\n  t388 = peek(V, 703);\n  t389 = (peek(V, 688) * t388);\n  poke(V, t389, 688);\n  t390 = peek(V, 703);\n  t391 = (peek(V, 689) * t390);\n  poke(V, t391, 689);\n  t392 = max(abs(peek(V, 688)), abs(peek(V, 689)));\n  poke(V, t392, 704);\n  t393 = ((abs((peek(V, 704) > peek(V, 320) ? 1 : 0)) >= 0.00001) ? peek(V, 704) : (peek(V, 320) * peek(V, 319)));\n  poke(V, t393, 320);\n  t394 = ((abs((peek(V, 320) > 0.7 ? 1 : 0)) >= 0.00001) ? (0.7 / peek(V, 320)) : 1);\n  poke(V, t394, 705);\n  t395 = peek(V, 705);\n  t396 = (peek(V, 688) * t395);\n  poke(V, t396, 688);\n  t397 = peek(V, 705);\n  t398 = (peek(V, 689) * t397);\n  poke(V, t398, 689);\n  t399 = abs(peek(V, 688));\n  poke(V, t399, 704);\n  if ((abs((peek(V, 704) > 0.9 ? 1 : 0)) >= 0.00001)) {\n    t400 = peek(V, 688);\n    t401 = (t400 > 0 ? 1 : (t400 < 0 ? -1 : 0));\n    t402 = f_tanh_(V, M, mq, ((peek(V, 704) - 0.9) * 10));\n    t403 = (t401 * (0.9 + (0.1 * t402)));\n    poke(V, t403, 688);\n  }\n  t404 = abs(peek(V, 689));\n  poke(V, t404, 704);\n  if ((abs((peek(V, 704) > 0.9 ? 1 : 0)) >= 0.00001)) {\n    t405 = peek(V, 689);\n    t406 = (t405 > 0 ? 1 : (t405 < 0 ? -1 : 0));\n    t407 = f_tanh_(V, M, mq, ((peek(V, 704) - 0.9) * 10));\n    t408 = (t406 * (0.9 + (0.1 * t407)));\n    poke(V, t408, 689);\n  }\n  t409 = peek(V, 688);\n  poke(V, t409, 481);\n  t410 = peek(V, 689);\n  poke(V, t410, 482);\n  t411 = max(abs(peek(V, 688)), (peek(V, 317) * peek(V, 316)));\n  poke(V, t411, 317);\n  t412 = trunc(peek(V, 124) + peek(V, 343) + 0.00001);\n  t413 = (0.5 * (peek(V, 688) + peek(V, 689)));\n  poke(M, t413, t412);\n  t414 = eel_band((peek(V, 343) + 1), (peek(V, 125) - 1));\n  poke(V, t414, 343);\n  keep = in1 * 0;   // gen~ keeps its left inlet for messages\nout1 = peek(V, 481);\nout2 = peek(V, 482);\n",
         "fontface": 0,
         "fontname": "<Monospaced>",
         "fontsize": 12.0
        }
       },
       {
        "box": {
         "id": "obj-3",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          20.0,
          520.0,
          40.0,
          22.0
         ],
         "text": "out 1"
        }
       },
       {
        "box": {
         "id": "obj-4",
         "maxclass": "newobj",
         "numinlets": 1,
         "numoutlets": 0,
         "patching_rect": [
          140.0,
          520.0,
          40.0,
          22.0
         ],
         "text": "out 2"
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
          "obj-2",
          1
         ],
         "destination": [
          "obj-4",
          0
         ]
        }
       }
      ]
     }
    }
   },
   {
    "box": {
     "id": "obj-14",
     "maxclass": "newobj",
     "numinlets": 2,
     "numoutlets": 0,
     "patching_rect": [
      20.0,
      360.0,
      70.0,
      22.0
     ],
     "text": "plugout~"
    }
   },
   {
    "box": {
     "id": "obj-15",
     "maxclass": "newobj",
     "numinlets": 1,
     "numoutlets": 2,
     "patching_rect": [
      420.0,
      300.0,
      160.0,
      22.0
     ],
     "outlettype": [
      "",
      ""
     ],
     "text": "buffer~ ---mq @samps 1024"
    }
   },
   {
    "box": {
     "id": "obj-16",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      420.0,
      260.0,
      200.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "mqname ---mq"
    }
   },
   {
    "box": {
     "id": "obj-17",
     "maxclass": "message",
     "numinlets": 1,
     "numoutlets": 1,
     "patching_rect": [
      220.0,
      220.0,
      100.0,
      22.0
     ],
     "outlettype": [
      ""
     ],
     "text": "mq ---mq"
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
      1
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
      1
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
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      1
     ],
     "destination": [
      "obj-5",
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
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      2
     ],
     "destination": [
      "obj-7",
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
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      0
     ],
     "destination": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      1
     ],
     "destination": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      0
     ],
     "destination": [
      "obj-11",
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
      "obj-3",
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
      "obj-14",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      1
     ],
     "destination": [
      "obj-14",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-3",
      3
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
      "obj-2",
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
      "obj-3",
      1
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
      "obj-13",
      0
     ]
    }
   }
  ],
  "parameters": {
   "obj-5": [
    "state",
    "state",
    0
   ],
   "inherited_shortname": 1
  },
  "dependency_cache": [
   {
    "name": "InstrumentCreator.js",
    "bootpath": ".",
    "type": "TEXT",
    "implicit": 1
   }
  ],
  "autosave": 0,
  "devicewidth": 260.0,
  "description": "",
  "digest": "",
  "tags": "",
  "style": "",
  "latency": 0,
  "is_mpe": 0
 }
}
