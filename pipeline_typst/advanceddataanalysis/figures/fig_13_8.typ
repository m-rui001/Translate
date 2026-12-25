// 图 13.8：回归树的偏差（deviance）随树大小（规模）的阶梯下降曲线，顶部为大小对应的第二标尺
#set page(width: 11cm, height: (11 * 786 / 809) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 809
#let H = 786
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(sz) = 132.0 + (sz - 1) * 9.582
#let Y(dv) = 634.0 - (dv - 3500) * 0.17333
// 各 规模 对应的 deviance（从原图阶梯曲线量取）
#let steps = ((1, 6700), (2, 4700), (3, 4340), (4, 4070), (5, 3980), (6, 3880), (7, 3840), (8, 3740), (10, 3560), (11, 3530), (12, 3500), (13, 3480), (14, 3450), (15, 3430), (16, 3380), (68, 3380))
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(107, 59), P(799, 679), stroke: 0.9pt + ink)
  // 下轴：规模
  xaxis(P, 679, ((132.5, [1]), (219, [10]), (314, [20]), (410, [30]), (506, [40]), (601.5, [50]), (697, [60]), (774, [68])))
  yaxis(P, 107, ((634, [3500]), (547, [4000]), (461, [4500]), (374, [5000]), (287, [5500]), (201, [6000]), (114, [6500])))
  draw.content(P(453, 760), text(size: 9pt)[规模], anchor: "center")
  draw.content(P(40, 370), text(size: 9pt, rotate(-90deg, reflow: true)[偏差]), anchor: "center")
  // 顶部标尺：许多小刻度及对应的另一种 规模 标度
  for i in range(0, 40) {
    let x = 132 + i * (642.0 / 39)
    draw.line(P(x, 59), P(x, 70), stroke: 0.7pt + ink)
  }
  for (x, lab) in ((132, [670.0]), (219, [100.0]), (314, [66.0]), (410, [32.0]), (506, [26.0]), (601, [16.0]), (660, [14.0]), (700, [9.6]), (740, [8.4]), (774, [7.7])) {
    draw.content(P(x, 40), text(size: 7.5pt, fill: ink, lab), anchor: "center")
  }
  // 阶梯曲线
  let spts = ()
  for i in range(0, steps.len() - 1) {
    let a = steps.at(i)
    let b = steps.at(i + 1)
    spts.push(P(X(a.at(0)), Y(a.at(1))))
    spts.push(P(X(b.at(0)), Y(a.at(1))))
  }
  spts.push(P(X(steps.at(-1).at(0)), Y(steps.at(-1).at(1))))
  draw.line(..spts, stroke: 0.9pt + ink)
})
