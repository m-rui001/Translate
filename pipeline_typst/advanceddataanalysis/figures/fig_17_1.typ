// 图 17.1：凹函数曲线（实线 log(x)）与其弦（点线）示意
#set page(width: 11cm, height: (11 * 377 / 414) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 414
#let H = 377
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 坐标映射：x 0.5..2.0；y -1..1
#let X(x) = 96.0 + (x - 0.5) * (295.0 / 1.5)
#let Y(y) = 190.0 - y * (155.0 / 1.0)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(58, 9), P(404, 319), stroke: 0.9pt + ink)
  xaxis(P, 319, ((96, [0.5]), (194, [1.0]), (293, [1.5]), (391, [2.0])), len: 6, size: 7pt)
  yaxis(P, 58, ((35, [1.0]), (112, [0.5]), (190, [0.0]), (268, [-0.5]), (345, [-1.0])), len: 6, size: 7pt)
  draw.content(P(230, 358), text(size: 9pt)[x], anchor: "center")
  draw.content(P(22, 160), text(size: 9pt, rotate(-90deg, reflow: true)[log(x)]), anchor: "center")
  // 实线曲线（对数函数，仅绘制在 y 范围内的部分）
  let pts2 = ()
  for i in range(0, 121) {
    let x = 0.52 + i * (1.5 / 120)
    let y = calc.ln(x) * 0.95
    if y > -1 and y < 1 { pts2.push(P(X(x), Y(y))) }
  }
  draw.line(..pts2, stroke: 0.9pt + ink)
  // 点线（两端连线，弦）
  draw.line(P(X(0.52), Y(calc.ln(0.52) * 0.95)), P(X(2.0), Y(calc.ln(2.0) * 0.95)), stroke: (paint: ink, thickness: 0.9pt, dash: "dotted"))
})
