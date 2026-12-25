// =====================================================================
// 图 6.18 —— 糖酵解与糖异生的比较（Glycolysis vs. Gluconeogenesis）
// 原图：figures/fig_6.18.png（1316×1181）
// 黑色：糖酵解（向下）；棕色：糖异生旁路（向上）；紫色：酶；红/绿：ATP/NAD。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1316
#let H = 1181
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, arr, poly, curve, txt, u) = (k.P, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.33pt, lang: "zh", region: "cn")

#let purple = rgb("#7a3fa0")
#let red = rgb("#e01010")
#let green = rgb("#1a8a1a")
#let brown = rgb("#8a4a1a")

// 双向粗箭头
#let dbl(a, b) = {
  ln((a.at(0), a.at(1)), (b.at(0), b.at(1)), stroke: st(ink, 2.6pt),
     mark: (start: "stealth", end: "stealth", scale: 0.55, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(660, 55, [糖酵解与糖原异生], size: 12.06pt, weight: "bold")

  // ---------------- 主路径文字 ----------------
  txt(80, 105, [葡萄糖], size: 9.15pt, weight: "bold")
  txt(100, 178, [己糖激酶], size: 8.32pt, weight: "bold", fill: purple)
  txt(100, 212, [ATP], size: 8.73pt, weight: "bold", fill: red)
  // glucose → G-6-P 粗箭头
  arr((95, 120), (225, 245), t: 3pt, scale: 0.6)
  // ATP → 箭头 的弧线
  poly(((145, 215), (170, 225), (190, 232)), stroke: st(ink, 2pt),
       mark: (end: "stealth", scale: 0.45, fill: ink))

  txt(225, 275, [葡萄糖-6-磷酸], size: 8.73pt, weight: "bold")
  txt(168, 290, [葡萄糖-6-磷酸\异构酶], size: 8.32pt, weight: "bold", fill: purple)
  dbl((305, 290), (345, 335))
  txt(300, 355, [果糖-6-磷酸], size: 8.73pt, weight: "bold")

  txt(195, 408, [磷酸果糖激酶], size: 8.32pt, weight: "bold", fill: purple)
  txt(340, 405, [ATP], size: 8.73pt, weight: "bold", fill: red)
  arr((350, 372), (440, 458), t: 3pt, scale: 0.6)
  poly(((385, 408), (398, 420), (412, 428)), stroke: st(ink, 2pt),
       mark: (end: "stealth", scale: 0.45, fill: ink))

  txt(435, 460, [果糖-1,6-二磷酸], size: 8.73pt, weight: "bold")
  txt(690, 470, [果糖二磷酸醛醇酶], size: 8.32pt, weight: "bold", fill: purple)
  dbl((490, 485), (535, 505))

  txt(400, 540, [二羟丙酮磷酸酯 + 甘油醛-3-磷酸酯 (2x)], size: 8.32pt, weight: "bold")
  txt(250, 565, [磷酸丙糖\异构酶], size: 8.32pt, weight: "bold", fill: purple)
  // 磷酸丙糖异构酶括线
  ln((370, 555), (370, 592), stroke: st(ink, 2pt))
  ln((555, 555), (555, 592), stroke: st(ink, 2pt))
  ln((370, 592), (555, 592), stroke: st(ink, 2pt))
  arr((370, 592), (370, 558), t: 2pt, scale: 0.45)
  arr((555, 592), (555, 558), t: 2pt, scale: 0.45)

  txt(430, 625, [甘油醛磷酸\脱氢酶], size: 8.32pt, weight: "bold", fill: purple)
  dbl((570, 560), (668, 642))

  // 氧化还原：2NAD+ + 2Pi → 2NADH
  draw.content(P(920, 552), anchor: "west", text(size: 8.73pt, weight: "bold")[
    #text(fill: green)[2NAD#super[+]] + 2 #text(fill: red)[Pi]
  ])
  txt(975, 620, [2NADH], size: 8.73pt, weight: "bold", fill: green)
  poly(((700, 568), (850, 555), (940, 560)), stroke: st(ink, 2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
  poly(((700, 622), (850, 618), (950, 620)), stroke: st(ink, 2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))

  txt(720, 690, [2 x 1,3-二磷酸甘油酸], size: 8.73pt, weight: "bold")
  txt(890, 725, [磷酸甘油酸激酶], size: 8.32pt, weight: "bold", fill: purple)
  arr((820, 695), (860, 762), t: 3pt, scale: 0.6)
  // 生成 2 ATP
  poly(((810, 728), (900, 742), (1000, 745)), stroke: st(ink, 2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.content(P(1010, 750), anchor: "west", text(size: 8.73pt, weight: "bold")[
    2 #text(fill: red)[ATP]
  ])

  txt(800, 805, [2 x 3-磷酸甘油酸], size: 8.73pt, weight: "bold")
  txt(980, 800, [磷酸甘油酸变位酶], size: 8.32pt, weight: "bold", fill: purple)
  dbl((878, 812), (950, 828))

  txt(855, 900, [2 x 2-磷酸甘油酸], size: 8.73pt, weight: "bold")
  txt(1110, 890, [烯醇化酶], size: 8.32pt, weight: "bold", fill: purple)
  dbl((978, 902), (1045, 926))

  txt(985, 1005, [2 x 磷酸烯醇丙酮酸], size: 8.73pt, weight: "bold")
  txt(1120, 1065, [丙酮酸\激酶], size: 8.32pt, weight: "bold", fill: purple)
  arr((1060, 1012), (1092, 1100), t: 3pt, scale: 0.6)
  poly(((1075, 1040), (1120, 1050), (1165, 1052)), stroke: st(ink, 2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.content(P(1172, 1048), anchor: "west", text(size: 8.73pt, weight: "bold")[
    2 #text(fill: red)[ATP]
  ])
  txt(1235, 1110, [2个丙酮酸], size: 9.15pt, weight: "bold")

  // ---------------- 棕色糖异生旁路 ----------------
  // 1) 葡萄糖-6-磷酸酶
  curve(((395, 268), (480, 185), (560, 130), (640, 140), (655, 200), (640, 250),
         (560, 285), (450, 292)), stroke: st(brown, 2.6pt))
  poly(((450, 292), (380, 280), (280, 215), (175, 108)), stroke: st(brown, 2.6pt),
       mark: (end: "stealth", scale: 0.55, fill: brown))
  txt(330, 120, [葡萄糖-6-磷酸\磷酸酶], size: 8.32pt, weight: "bold", fill: brown)

  // 2) 果糖-1,6-二磷酸酶
  poly(((460, 458), (600, 440), (680, 420), (690, 400), (680, 385), (500, 360), (395, 345)),
       stroke: st(brown, 2.6pt), mark: (end: "stealth", scale: 0.55, fill: brown))
  txt(645, 300, [果糖-1,6\二磷酸盐\磷酸酶], size: 8.32pt, weight: "bold", style: "italic", fill: brown)

  // 3) 丙酮酸羧化酶 / PEP 羧激酶
  arr((1160, 1100), (855, 1108), col: brown, t: 2.6pt, scale: 0.55)
  txt(1080, 1138, [丙酮酸羧化酶], size: 8.32pt, weight: "bold", fill: brown)
  txt(755, 1115, [2 草酰乙酸], size: 9.15pt, weight: "bold")
  arr((855, 1080), (945, 995), col: brown, t: 2.6pt, scale: 0.55)
  txt(840, 1010, [磷酸烯醇丙酮酸\羧激酶], size: 7.9pt, weight: "bold", fill: brown, angle: -38deg)

  // ---------------- 左下说明文字 ----------------
  draw.content(P(130, 825), anchor: "north-west", text(size: 9.57pt, weight: "bold")[
    糖异生#text(fill: brown, style: "italic")[旁路途径]与\ #text(fill: brown, style: "italic")[旁路酶]以棕色显示。
  ])
  txt(130, 940, [糖酵解和糖原异生], size: 9.57pt, weight: "bold", anchor: "north-west")
  txt(130, 995, [代谢途径共享中间体，但以下情况除外：], size: 9.57pt, weight: "bold", anchor: "north-west")
  txt(130, 1050, [对于草酰乙酸（仅存在于], size: 9.57pt, weight: "bold", anchor: "north-west")
  txt(130, 1105, [糖原异生）。], size: 9.57pt, weight: "bold", anchor: "north-west")
})
