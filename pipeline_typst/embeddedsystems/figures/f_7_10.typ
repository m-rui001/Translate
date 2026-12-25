// 图 7.10 Generate/Filter 进程的代码清单（SpecC 风格）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 1280 / 731, margin: 0pt)
#set text(font: ("Courier New", "Noto Sans SC"), size: 6.5pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(731, 1280, wcm: 14)
  bg()
  // 两段进程代码（等宽字体逐行排版）
  let code = "PROCESS Generate (inport DATA, outport DEF);\nDEF: port; DATA: port;\nint c;\nwhile(1) {\n  for (c=0; c<4; c++) {\n    DEF = c;\n    DATA = samples[c];\n    WRITE(DATA, sample, 1);\n    WRITE(DEF, samp, 1);\n  }\n}\n\nPROCESS Filter(inport DATA,\n                outport DEF,\n                inport CNT);\nCNT: port; DATA: port;\nint c, c0, c1;\nwhile(1) {\n  case DATA:READ(DATA);\n    DATA = sample;\n    WRITE(CNT, 4);\n    READ(DATA);\n    c = DATA;\n    c0 = 0;\n    break;\n  case CNT:READ(CNT, c1); break;\n  case DEF:READ(COP, x, 1);\n  ...\n}"
  draw.content(P(10, 16), anchor: "north-west", text(size: 7pt, fill: ink, code))
})
