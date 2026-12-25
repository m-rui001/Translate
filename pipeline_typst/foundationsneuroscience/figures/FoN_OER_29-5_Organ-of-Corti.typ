// ============================================================
//  图：柯蒂器（FoN_OER_29-5_Organ-of-Corti，1281x~550）
//  左：耳蜗管剖面（小图）；右放大框：基底膜上的柯蒂器——
//  内/外毛细胞（紫色）、支持细胞（橙黄）、盖膜（蓝色）与静纤毛。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  // ---------- 左：耳蜗管剖面（小图） ----------
  draw.circle(P(220, 300), radius: (150 * u, 180 * u), fill: rgb("#f0c8b8"), stroke: 2pt + black)
  draw.circle(P(220, 300), radius: (95 * u, 120 * u), fill: rgb("#f4f4f4"), stroke: 1.6pt + black)
  draw.line(P(140, 310), P(300, 320), stroke: 2pt + black)
  // 柯蒂器（小）
  draw.bezier(P(170, 330), P(200, 280), P(182, 310), P(192, 292), stroke: 2pt + black)
  draw.bezier(P(200, 280), P(250, 320), P(225, 290), P(240, 305), stroke: 2pt + black)
  // 盖膜（蓝）
  draw.bezier(P(180, 260), P(250, 250), P(205, 250), P(235, 248), stroke: 2.4pt + rgb("#3f9fd0"))
  // 放大引线
  draw.line(P(290, 250), P(420, 100), stroke: 1.6pt + black)
  draw.line(P(290, 420), P(420, 500), stroke: 1.6pt + black)

  // ---------- 右：放大框 ----------
  draw.rect(P(420, 100), P(1180, 500), fill: white, stroke: 2pt + black)
  // 基底膜（底部长条）
  draw.rect(P(450, 400), P(1140, 430), fill: rgb("#f0e0e0"), stroke: 2pt + black)
  // 支持细胞（橙黄色隆丘）
  draw.bezier(P(520, 400), P(600, 320), P(550, 360), P(580, 330), stroke: 2pt + black)
  draw.bezier(P(600, 320), P(760, 310), P(660, 320), P(720, 312), stroke: 2pt + black)
  draw.bezier(P(760, 310), P(900, 380), P(820, 340), P(870, 360), stroke: 2pt + black)
  draw.bezier(P(900, 380), P(1050, 395), P(960, 390), P(1010, 400), stroke: 2pt + black)
  draw.line(P(900, 380), P(900, 400), stroke: 2pt + black)
  // 支持细胞填充（橙黄）——用多个小圆点表示细胞
  for (x, y) in ((600, 350), (650, 340), (700, 335), (750, 335), (800, 350), (840, 370), (980, 390), (1020, 392), (540, 385)) {
    draw.circle(P(x, y), radius: 0.10, fill: rgb("#f2c050"), stroke: 1pt + black)
  }
  // 内毛细胞（紫色，内侧）
  draw.circle(P(880, 340), radius: (12 * u, 28 * u), fill: rgb("#8a4aa0"), stroke: 1.4pt + black)
  // 外毛细胞（紫色，三排）
  for (x, y) in ((640, 310), (690, 302), (740, 300)) {
    draw.circle(P(x, y), radius: (11 * u, 26 * u), fill: rgb("#8a4aa0"), stroke: 1.4pt + black)
  }
  // 静纤毛（黑色小线）
  for x in (640, 690, 740, 880) {
    draw.line(P(x, 285), P(x - 6, 250), stroke: 1.4pt + black)
  }
  // 盖膜（蓝色舌状，覆盖毛细胞上方）
  draw.bezier(P(560, 250), P(760, 200), P(650, 230), P(710, 210), stroke: 2.4pt + rgb("#3f9fd0"))
  draw.bezier(P(760, 200), P(980, 230), P(870, 205), P(935, 215), stroke: 2.4pt + rgb("#3f9fd0"))
  draw.bezier(P(980, 230), P(1020, 280), P(1005, 250), P(1015, 268), stroke: 2.4pt + rgb("#3f9fd0"))
  draw.bezier(P(1020, 280), P(860, 260), P(950, 265), P(900, 255), stroke: 2.4pt + rgb("#3f9fd0"))
  draw.bezier(P(860, 260), P(560, 250), P(700, 250), P(620, 246), stroke: 2.4pt + rgb("#3f9fd0"))

  // ---------- 标签 ----------
  T(P(760, 60), [静纤毛], size: 11pt)
  ARR(P(760, 75), P(700, 245), stroke: 0.9pt + black, scale: 0.42)
  T(P(900, 50), [盖膜], size: 11pt)
  T(P(900, 78), [膜], size: 11pt)
  ARR(P(900, 92), P(900, 220), stroke: 0.9pt + black, scale: 0.42)
  T(P(620, 540), [外], size: 11pt)
  T(P(620, 568), [毛细胞], size: 11pt)
  ARR(P(640, 530), P(690, 330), stroke: 0.9pt + black, scale: 0.42)
  T(P(870, 540), [内], size: 11pt)
  T(P(870, 568), [毛细胞], size: 11pt)
  ARR(P(880, 530), P(880, 372), stroke: 0.9pt + black, scale: 0.42)
  T(P(1060, 540), [基底], size: 11pt)
  T(P(1060, 568), [膜], size: 11pt)
  ARR(P(1060, 530), P(1000, 430), stroke: 0.9pt + black, scale: 0.42)
})
