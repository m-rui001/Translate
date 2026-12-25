// 图 3.2：Schwarzschild 零测地线偏转角随碰撞参数的变化
#set page(width: 13cm, height: (13 * 862 / 882) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 882
#let H = 862
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 100
  let x1 = 840
  let y0 = 50
  let y1 = 800
  let X(v) = x0 + v / 25 * (x1 - x0)
  let Y(v) = y0 + (3.2 - v) / 3.2 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.7pt + ink)
  // 红色阴影区：b < b_crit 附近
  draw.rect(P(x0, y0), P(X(2.6), y1), fill: rgb("#f4c7c3"), stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.7pt + ink)
  plot-line(X, Y, P, ((2.4, 3.2), (2.6, 2.35), (3.0, 1.75), (3.8, 1.28), (5.0, 0.95), (7.0, 0.68), (10, 0.48), (15, 0.32), (20, 0.24), (25, 0.19)), ink, smooth: true)
  plot-line(X, Y, P, ((2.55, 2.35), (3.0, 1.72), (3.8, 1.25), (5.0, 0.93), (7.0, 0.67), (10, 0.47), (15, 0.31), (20, 0.23), (25, 0.18)), red, smooth: true)
  draw.line(P(X(2.5), y0), P(X(2.5), y1), stroke: (paint: gray, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(x0, Y(2.35)), P(X(2.5), Y(2.35)), stroke: (paint: gray, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(x0, Y(0.2)), P(x1, Y(0.2)), stroke: (paint: gray, thickness: 0.7pt, dash: "dotted"))
  draw.content(P(X(1.3), Y(1.4)), text(size: 8pt)[红区：良好近似])
  for v in (0, 5, 10, 15, 20, 25) { draw.content(P(X(v), y1 + 14), text(size: 7.5pt, str(v))) }
  for v in (0, 0.5, 1, 1.5, 2, 2.5, 3) { draw.content(P(x0 - 8, Y(v)), anchor: "east", text(size: 7.5pt, str(v))) }
  draw.content(P((x0 + x1) / 2, y1 + 42), text(size: 9pt)[$b slash M$])
  draw.content(P(x0 - 45, (y0 + y1) / 2), text(size: 9pt, rotate(-90deg, reflow: true)[$alpha (b) "rad"$]))
  draw.line(P(X(18), Y(2.7)), P(X(20), Y(2.7)), stroke: 1pt + ink)
  draw.content(P(X(20.5), Y(2.7)), anchor: "west", text(size: 7.5pt)[精确解])
  draw.line(P(X(18), Y(2.4)), P(X(20), Y(2.4)), stroke: 1pt + red)
  draw.content(P(X(20.5), Y(2.4)), anchor: "west", text(size: 7.5pt)[近似式])
})
