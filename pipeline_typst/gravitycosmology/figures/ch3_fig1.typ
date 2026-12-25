// 图 3.1：Schwarzschild 黑洞零测地线的有效势与光子轨迹
#set page(width: 13cm, height: (13 * 458 / 718) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 718
#let H = 458
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 70
  let x1 = 690
  let y0 = 40
  let y1 = 420
  let X(v) = x0 + v / 3.5 * (x1 - x0)
  let Y(v) = y0 + (2.0 - v) / 2.0 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (0, 0.5, 1, 1.5, 2, 2.5, 3, 3.5), (0, 0.5, 1.0, 1.5, 2.0), xlab: $r slash M$, ylab: $tilde(V)_"eff" (r)$, fs: 8pt)
  draw.line(P(x0, Y(1.5)), P(x1, Y(1.5)), stroke: (paint: gray, thickness: 0.7pt, dash: "dashed"))
  draw.content(P(x1 - 8, Y(1.56)), anchor: "east", text(size: 7pt)[$tilde V = 1 slash b_c^2$])
  // 有效势曲线：小 r 发散，r=3M 处最大，向外衰减
  plot-line(X, Y, P, ((0.55, 2.0), (0.8, 1.3), (1.1, 0.92), (1.5, 0.76), (2.0, 0.70), (2.5, 0.68), (3.0, 0.675), (3.5, 0.67), (5.0, 0.64), (7.0, 0.6), (10, 0.52)), ink, smooth: true)
  // 入射光子轨迹（上方和下方）
  draw.catmull(P(X(0.6), Y(1.85)), P(X(1.3), Y(1.75)), P(X(2.2), Y(1.55)), P(X(3.1), Y(1.35)), P(X(4.4), Y(1.3)), P(X(6.0), Y(1.38)), P(X(8.0), Y(1.55)), stroke: 1pt + blue)
  draw.catmull(P(X(0.6), Y(0.8)), P(X(1.3), Y(0.65)), P(X(2.1), Y(0.55)), P(X(2.9), Y(0.52)), P(X(4.2), Y(0.58)), P(X(6.0), Y(0.72)), P(X(8.0), Y(0.9)), stroke: 1pt + blue)
  // 落入黑洞的轨迹
  draw.catmull(P(X(0.6), Y(1.2)), P(X(1.4), Y(1.12)), P(X(2.2), Y(1.0)), P(X(2.7), Y(0.85)), P(X(2.55), Y(0.6)), P(X(2.0), Y(0.45)), P(X(1.2), Y(0.42)), stroke: 1pt + red)
  draw.circle(P(X(1.0), Y(1.0)), radius: 16 * u, fill: ink)
  draw.content(P(X(0.75), Y(1.75)), text(size: 7pt)[$b > b_"crit"$])
  draw.content(P(X(0.75), Y(0.35)), text(size: 7pt)[$b < b_"crit"$])
  draw.content(P(X(2.2), Y(0.18)), text(size: 7pt)[光子球])
})
