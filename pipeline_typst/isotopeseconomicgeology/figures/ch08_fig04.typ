// 图 8.4 SHRIMP SI 原位硫同位素分馏：Δ33S–Δ36S
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 950 / 1062, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1062
#let H = 950
#let u = 13cm / W

#let tri(x, y, r, fill) = { pg(u, ((x, y - r), (x + r, y + r*0.9), (x - r, y + r*0.9)), fill: fill, stroke: black, sw: 1pt) }
#let circ(x, y, r, fill) = { dk(u, x, y, r, fill: fill, stroke: black, sw: 1pt) }

#context canvas({
  bg(u, W, H)
  frame(u, 95, 25, 930, 830, sw: 1.4pt)
  txt(u, 45, 440, [$Δ^(36)"S"$ (‰)], size: 14pt, rot: -90deg, weight: "bold")
  txt(u, 560, 910, [$Δ^(33)"S"$ (‰)], size: 14pt, weight: "bold")
  for (v, x) in ((-3, 95), (-2, 250), (-1, 400), (0, 555), (1, 710), (2, 865), (3, 1025)) {
    ln(u, x, 855, x, 842, w: 1pt); txt(u, x, 880, str(v), size: 11pt)
    ln(u, x, 25, x, 855, c: rgb("#dddddd"), w: 0.4pt)
  }
  for (v, y) in ((-4, 835), (-3, 710), (-2, 585), (-1, 460), (0, 340), (1, 215), (2, 90), (3, 25)) {
    ln(u, 88, y, 103, y, w: 1pt); txt(u, 75, y, str(v), size: 11pt, anchor: "east")
    ln(u, 95, y, 1025, y, c: rgb("#dddddd"), w: 0.4pt)
  }
  // 质量相关分馏线
  ln(u, 350, 25, 600, 855, c: black, w: 1.6pt)
  // Archean 相关线
  ln(u, 120, 70, 1010, 770, c: black, w: 1.6pt, dash: "dashed")
  txt(u, 520, 52, [生物地球化学阵列], size: 10pt); txt(u, 520, 86, [质量相关分馏], size: 10pt)
  txt(u, 790, 660, [太古宙阵列：质量非相关分馏], size: 9.5pt, rot: 38deg)
  // 数据点
  for (x, y) in ((650, 50), (680, 160), (700, 240)) { circ(x, y, 12, rgb("#7fc77f")) }
  for (x, y) in ((560, 500), (575, 530), (585, 480), (590, 560), (600, 520), (610, 590), (605, 555), (515, 270)) { circ(x, y, 11, rgb("#e08a6a")) }
  for (x, y) in ((570, 545), (600, 500), (615, 520), (635, 450), (640, 480), (655, 510), (660, 620), (660, 600), (665, 650), (680, 690), (700, 810)) { circ(x, y, 11, rgb("#6fc0c0")) }
  for (x, y) in ((375, 215), (380, 240), (390, 190), (400, 250), (410, 220), (420, 260), (430, 200), (440, 180), (450, 260), (460, 220),
    (640, 350), (650, 380), (665, 410), (680, 330), (690, 360), (700, 420), (715, 380), (730, 340), (740, 400), (755, 360),
    (980, 610), (1000, 660)) { tri(x, y, 12, rgb("#b07ab0")) }
  // 图例
  circ(120, 690, 11, rgb("#6fc0c0")); txt(u, 145, 690, [黄铁矿化菊石，早侏罗世], size: 10pt, anchor: "west")
  circ(120, 732, 11, rgb("#7fc77f")); txt(u, 145, 732, [Dollar 黄铁矿，石炭纪], size: 10pt, anchor: "west")
  circ(120, 774, 11, rgb("#e08a6a")); txt(u, 145, 774, [密西西比谷型 Fork 方铅矿，早二叠世], size: 10pt, anchor: "west")
  tri(120, 816, 11, rgb("#b07ab0")); txt(u, 145, 816, [巴西太古宙硫化物], size: 10pt, anchor: "west")
  // 误差
  ln(u, 930, 55, 930, 105, c: black, w: 1.2pt); ln(u, 918, 80, 942, 80, w: 1.2pt)
  txt(u, 955, 80, [2σ], size: 12pt)
})
