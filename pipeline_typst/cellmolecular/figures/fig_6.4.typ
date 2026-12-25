// =====================================================================
// 图 6.4 —— 糖酵解总览（An overview of glycolysis）
// 原图：figures/fig_6.4.png（1274×899）
// 细胞膜外侧葡萄糖进入细胞，经 Stage 1（耗 ATP，6C → 2×3C）与
// Stage 2（产 ATP，CH2O 氧化）生成 2 分子丙酮酸；紫色标注各步酶。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1274
#let H = 899
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.33pt, lang: "zh", region: "cn")

#let purple = rgb("#8a3fa8")
#let red = rgb("#e01010")
#let blue = rgb("#1a2ae0")
#let green = rgb("#1a7a1a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(620, 40, [糖酵解概述], size: 11.65pt, weight: "bold")

  // ---------------- 细胞膜 ----------------
  curve(((5, 145), (150, 120), (350, 112), (600, 108), (850, 112), (1050, 122), (1235, 150)),
        stroke: st(ink, 1.4pt))
  curve(((5, 168), (150, 148), (350, 140), (600, 136), (850, 140), (1050, 150), (1235, 175)),
        stroke: st(ink, 1.4pt))
  txt(610, 105, [细胞膜], size: 7.9pt, weight: "bold")
  txt(1205, 105, [出], size: 10.4pt, weight: "bold")
  txt(1210, 188, [入], size: 10.4pt, weight: "bold")

  // 葡萄糖进入
  txt(55, 105, [葡萄糖], size: 8.73pt, weight: "bold")
  arr((62, 130), (128, 170), t: 2.4pt, scale: 0.6)

  // ---------------- Stage 1 ----------------
  // 背景圆角框与右侧标注
  rect(760, 150, 1120, 362, fill: none, stroke: st(rgb("#c8c8c8"), 1pt), radius: 10pt)
  txt(910, 255, [消耗的ATP，], size: 8.32pt, weight: "bold", fill: blue)
  txt(860, 288, [6C], size: 8.32pt, weight: "bold")
  arr((920, 288), (1000, 288), t: 2.4pt, scale: 0.6)
  txt(1055, 288, [2 (3C)], size: 8.32pt, weight: "bold")
  txt(1180, 270, [第1阶段], size: 11.23pt, weight: "bold")
  ln((1130, 270), (1150, 270), stroke: st(ink, 1.6pt))

  // 第一步：glucose → G-6-P
  txt(120, 168, [葡萄糖], size: 8.73pt, weight: "bold")
  txt(50, 195, [ATP], size: 9.98pt, weight: "bold", fill: red)
  arr((95, 198), (165, 208), t: 2.2pt, scale: 0.55)
  arr((145, 190), (230, 222), t: 2.4pt, scale: 0.55)
  txt(255, 190, [己糖激酶], size: 7.49pt, weight: "bold", fill: purple)
  txt(215, 245, [葡萄糖-6-磷酸], size: 8.73pt, weight: "bold")

  // 第二步：G-6-P → F-6-P
  arr((255, 262), (330, 285), t: 2.2pt, scale: 0.55, both: true)
  txt(420, 265, [葡萄糖-6-磷酸异构酶], size: 7.28pt, weight: "bold", fill: purple)
  txt(280, 315, [果糖-6-磷酸], size: 8.73pt, weight: "bold")

  // 第三步：F-6-P → F-1,6-BP
  txt(305, 345, [ATP], size: 9.98pt, weight: "bold", fill: red)
  arr((355, 348), (435, 358), t: 2.2pt, scale: 0.55)
  arr((355, 325), (455, 372), t: 2.4pt, scale: 0.55)
  txt(465, 335, [磷酸果糖激酶], size: 7.49pt, weight: "bold", fill: purple)
  txt(440, 388, [果糖-1,6-二磷酸], size: 8.73pt, weight: "bold")

  // 第四步：裂解为两分子三碳糖
  arr((460, 405), (565, 438), t: 2.2pt, scale: 0.55, both: true)
  txt(650, 412, [果糖二磷酸醛醇酶], size: 7.49pt, weight: "bold", fill: purple)
  txt(420, 462, [二羟丙酮磷酸酯 + 甘油醛-3-磷酸酯 (2x)], size: 7.9pt, weight: "bold")

  // ---------------- Stage 2 ----------------
  // 大括号（左侧示意 Stage 2 范围）
  curve(((175, 465), (150, 520), (150, 640), (170, 730), (190, 770)), stroke: st(ink, 1.3pt))
  txt(85, 610, [第2阶段], size: 11.23pt, weight: "bold")
  txt(275, 612, [ATP生成，], size: 8.73pt, weight: "bold", fill: blue)
  txt(260, 650, [CH#sub[2]O 被氧化], size: 8.73pt, weight: "bold", fill: blue)

  // 磷酸丙糖异构酶（三碳糖互变）
  ln((215, 480), (215, 500), stroke: st(ink, 1.6pt))
  ln((525, 465), (525, 500), stroke: st(ink, 1.6pt))
  ln((215, 500), (525, 500), stroke: st(ink, 1.6pt))
  arr((215, 500), (215, 478), t: 1.6pt, scale: 0.45)
  arr((525, 500), (525, 468), t: 1.6pt, scale: 0.45)
  txt(355, 492, [磷酸丙糖异构酶], size: 7.07pt, weight: "bold", fill: purple)
  txt(400, 520, [甘油醛磷酸脱氢酶], size: 7.07pt, weight: "bold", fill: purple)

  // G3P → 1,3-BPG
  arr((440, 472), (640, 545), t: 2.4pt, scale: 0.6)
  txt(700, 560, [2 x 1,3-二磷酸甘油酸], size: 8.73pt, weight: "bold")

  // 氧化还原：2NAD+ + 2Pi → 2NADH
  arr((610, 460), (838, 460), t: 2.2pt, scale: 0.55)
  txt(900, 460, [2NAD#super[+] + 2Pi], size: 7.07pt, weight: "bold", fill: green)
  txt(710, 486, [氧化还原反应], size: 7.49pt, weight: "bold", fill: green)
  arr((640, 505), (838, 505), t: 2.2pt, scale: 0.55)
  txt(900, 500, [2NADH], size: 7.49pt, weight: "bold", fill: green)

  // 1,3-BPG → 2×3-PG
  arr((730, 578), (855, 625), t: 2.2pt, scale: 0.55)
  txt(600, 592, [磷酸甘油酸激酶], size: 7.28pt, weight: "bold", fill: purple)
  txt(730, 610, [2 x 3-磷酸甘油酸], size: 8.73pt, weight: "bold")
  // 生成 2ATP（底物水平磷酸化）
  arr((815, 578), (955, 578), t: 2.2pt, scale: 0.55)
  draw.content(P(1025, 588), anchor: "center", text(size: 10.4pt, weight: "bold")[
    #text(fill: red)[ATP]
  ])
  txt(1095, 575, [2], size: 9.15pt, weight: "bold")  // 占位“2”与 ATP 组合在左侧
  ln((1085, 590), (1135, 680), stroke: st(ink, 1.2pt))
  txt(1190, 700, [底物水平\磷酸化], size: 7.07pt, weight: "bold", fill: blue)

  // 3-PG → 2-PG
  arr((800, 628), (880, 655), t: 2.2pt, scale: 0.55)
  txt(650, 670, [磷酸甘油酸变位酶], size: 7.28pt, weight: "bold", fill: purple)
  txt(840, 712, [2 x 2-磷酸甘油酸], size: 8.73pt, weight: "bold")

  // 2-PG → PEP
  arr((935, 720), (995, 755), t: 2.2pt, scale: 0.55)
  txt(900, 755, [烯醇化酶], size: 7.28pt, weight: "bold", fill: purple)
  txt(900, 797, [2 x 磷酸烯醇丙酮酸], size: 8.73pt, weight: "bold")

  // PEP → 丙酮酸 + 2ATP
  txt(940, 840, [丙酮酸激酶], size: 7.28pt, weight: "bold", fill: purple)
  arr((985, 812), (1075, 845), t: 2.2pt, scale: 0.55)
  arr((1000, 815), (1060, 865), t: 2.2pt, scale: 0.55)
  txt(1150, 835, [2ATP], size: 9.57pt, weight: "bold", fill: red)
  txt(1080, 882, [2个丙酮酸], size: 8.73pt, weight: "bold")
})
