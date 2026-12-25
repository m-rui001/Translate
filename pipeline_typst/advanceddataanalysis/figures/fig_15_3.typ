// 图 15.3：主成分方差（碎石图），单位置 1..10 的方差迅速衰减
#set page(width: 11cm, height: (11 * 344 / 407) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 407
#let H = 344
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 绘图区：x 1..10 映射 px74..391；y 0..7.2 映射 px300..15
#let X(i) = 74.0 + (i - 1) * (317.0 / 9.0)
#let Y(v) = 300.0 - v * (285.0 / 7.2)
#let vals = ((1,7.15),(2,1.9),(3,0.85),(4,0.39),(5,0.28),(6,0.2),(7,0.16),(8,0.11),(9,0.08),(10,0.05))
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 只画左、下两条轴（R 风格）
  draw.line(P(74, 15), P(74, 300), stroke: 0.8pt + ink)
  draw.line(P(74, 300), P(391, 300), stroke: 0.8pt + ink)
  for i in range(1, 11) {
    draw.line(P(X(i), 300), P(X(i), 308), stroke: 0.8pt + ink)
    draw.content(P(X(i), 318), text(size: 7.5pt, fill: ink, str(i)), anchor: "center")
  }
  for (v, lab) in ((0, [0]), (1, [1]), (2, [2]), (3, [3]), (4, [4]), (5, [5]), (6, [6]), (7, [7])) {
    draw.line(P(74, Y(v)), P(65, Y(v)), stroke: 0.8pt + ink)
    draw.content(P(55, Y(v)), text(size: 7.5pt, fill: ink, rotate(-90deg, reflow: true, lab)), anchor: "center")
  }
  draw.content(P(232, 335), text(size: 8.5pt)[索引], anchor: "center")
  draw.content(P(20, 160), text(size: 8.5pt, rotate(-90deg, reflow: true)[方差]), anchor: "center")
  // 折线与空心圆
  let pts2 = vals.map(p => P(X(p.at(0)), Y(p.at(1))))
  draw.line(..pts2, stroke: 0.7pt + ink)
  for (i, v) in vals {
    draw.circle(P(X(i), Y(v)), radius: 2.0pt, fill: white, stroke: 0.6pt + ink)
  }
})
