// 图 1.8：由式 (1.36) 给出的电解池电池电压负值 −V_cell 随电流密度 j 的变化
// 灰色总电压、蓝色活化过电位、橙色浓差过电位、黄色欧姆项、底部浅灰水平线。
// 原图 1526 × 877 px
#set page(width: 16cm, height: 16 * 877 / 1526 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1526
#let H = 877
#let CW = 16
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-grey = rgb("#cccccc")
#let c-grey-l = rgb("#e9e9e9")
#let c-blue = rgb("#bcd6ed")
#let c-yellow = rgb("#fff2cc")
#let c-orange = rgb("#cd6017")

// 实心箭头线段
#let _arrow(a, b, thickness: 2.2pt, scale: 1.1) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}
#let pts(list) = list.map(((x, y)) => P(x, y))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框
  draw.line(..pts(((205, 32), (1472, 32), (1472, 741), (205, 741), (205, 32))),
    stroke: 1.3pt + c-ink)
  // x 轴刻度（0..1，每 0.1 一格，向下伸出）
  for i in range(11) {
    let x = 205 + i * 126.7
    draw.line(P(x, 741), P(x, 753), stroke: 2.0pt + c-ink)
  }
  // y 轴刻度（1.2..2.4 V，每 0.2 V 一格，向左伸出）
  for i in range(7) {
    let y = 739.5 - i * 116.7
    draw.line(P(205, y), P(193, y), stroke: 2.0pt + c-ink)
  }

  // 底部浅灰水平基准线
  draw.line(P(205, 727), P(1472, 727), stroke: 2.6pt + c-grey-l)

  // 黄色线性项（欧姆压降）：由左下角直达右上方
  draw.line(P(205, 741), P(1472, 441), stroke: 2.4pt + c-yellow)

  // 橙色浓差过电位曲线
  let orange = ((205, 735), (210, 730), (218, 723), (226, 715), (236, 706),
    (246, 699), (256, 692.5), (266, 687.5), (276, 682.5), (286, 679),
    (296, 676), (306, 673), (316, 670.5), (326, 668), (410, 653),
    (510, 640), (610, 631), (710, 626), (810, 619), (910, 615),
    (1010, 612), (1110, 606), (1210, 603), (1310, 601), (1410, 601),
    (1472, 601))
  draw.line(..pts(orange), stroke: 2.4pt + c-orange)

  // 蓝色活化过电位曲线
  let blue = ((205, 691), (209, 665), (213, 637), (218, 613), (226, 597),
    (236, 588.5), (246, 575.5), (256, 567.5), (266, 561), (276, 555),
    (286, 550.5), (296, 546.5), (306, 542.5), (316, 539), (326, 536),
    (410, 520), (510, 507), (610, 497), (710, 489.5), (810, 484),
    (910, 480), (1010, 478), (1110, 478.5), (1210, 479), (1310, 477),
    (1410, 473), (1472, 470))
  draw.line(..pts(blue), stroke: 2.4pt + c-blue)

  // 灰色总电压曲线
  let grey = ((205, 741), (207, 692), (211, 653), (215, 631), (218, 615),
    (226, 602.5), (236, 566.5), (246, 537.5), (256, 514.5), (266, 495),
    (276, 479.5), (286, 467), (296, 456), (306, 446.5), (316, 438),
    (326, 430.5), (410, 381.5), (510, 338.5), (610, 299), (710, 261),
    (810, 225), (910, 192), (1010, 163), (1110, 134.5), (1210, 106),
    (1310, 78.5), (1410, 52), (1460, 38.5), (1472, 33))
  draw.line(..pts(grey), stroke: 2.4pt + c-grey)

  // 总电压公式
  draw.content(P(1002, 379), text(size: 14pt)[
    $-V_"cell" = -V_"eq" + b_"a" ln frac(j, j_(*"a")) + b_"c" ln frac(j, j_(*"c")) + frac(j l, kappa) + j A R$
  ], anchor: "center")

  // 公式到各分项的指示箭头
  _arrow(P(631, 363), P(631, 300))          // 指向灰色总电压曲线
  _arrow(P(967, 419), P(967, 611))          // 指向橙色浓差项
  _arrow(P(1175, 417), P(1175, 477))        // 指向蓝色活化项
  _arrow(P(1328, 411), P(1366, 460))        // 指向黄色欧姆项
  _arrow(P(1438, 417), P(1438, 722))        // 指向底部灰色基准线

  // 坐标轴标签与刻度值
  draw.content(P(72, 350), text(size: 17pt, rotate(-90deg, reflow: true)[$-V_("cell")$ [V]]),
    anchor: "center")
  draw.content(P(897, 828), text(size: 17pt)[$j$ [A/cm²]], anchor: "center")
  draw.content(P(140, 46), text(size: 14pt)[2.4], anchor: "center")
  draw.content(P(144, 632), text(size: 14pt)[1.4], anchor: "center")
  draw.content(P(207, 786), text(size: 14pt)[0], anchor: "center")
  draw.content(P(1473, 790), text(size: 14pt)[1], anchor: "center")
})
