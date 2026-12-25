// 图 4.7：直接、透镜化与光子环发射的前三个传递函数
#set page(width: 12cm, height: (12 * 417 / 629) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 629
#let H = 417
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 60
  let x1 = 590
  let y0 = 30
  let y1 = 360
  let X(v) = x0 + (v - 2) / 9 * (x1 - x0)
  let Y(v) = y0 + (10 - v) / 10 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (2, 4, 6, 8, 10), (0, 2, 4, 6, 8, 10), xlab: $b slash M$, ylab: $x_m slash M$, fs: 8pt)
  // 三条传递函数：蓝（直接）、橙（透镜化）、绿（光子环）
  plot-line(X, Y, P, ((3.0, 2.1), (4.0, 3.0), (5.0, 3.9), (5.27, 4.25), (6.0, 4.9), (7.0, 5.8), (8.0, 6.6), (9.0, 7.4), (10.0, 8.1)), blue, smooth: true)
  plot-line(X, Y, P, ((5.3, 2.0), (5.35, 2.6), (5.45, 3.5), (5.55, 4.5), (5.65, 5.8), (5.72, 7.5), (5.78, 10.0)), orange, smooth: true)
  plot-line(X, Y, P, ((5.25, 2.0), (5.27, 3.0), (5.28, 5.0), (5.29, 7.5), (5.30, 10.0)), green, smooth: true)
  draw.line(P(X(5.27), y0), P(X(5.27), y1), stroke: (paint: gray, thickness: 0.6pt, dash: "dotted"))
  draw.content(P(X(5.27), y1 + 22), text(size: 8pt)[$b_c$])
})
