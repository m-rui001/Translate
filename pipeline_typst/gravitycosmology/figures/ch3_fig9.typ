// 图 3.9：强/弱 JNW 奇点与 Schwarzschild 黑洞的零测地线有效势
#set page(width: 13cm, height: (13 * 512 / 875) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 875
#let H = 512
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 80
  let x1 = 800
  let y0 = 40
  let y1 = 470
  let X(v) = x0 + v / 6.0 * (x1 - x0)
  let Y(v) = y0 + (0.22 - v) / 0.22 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (0, 1, 2, 3, 4, 5, 6), (0, 0.05, 0.1, 0.15, 0.2), xlab: $r slash M$, ylab: $V_"eff" (r)$, fs: 8pt)
  // 三条有效势曲线：Schwarzschild（黑）、弱 JNW（蓝）、强 JNW（橙）
  plot-line(X, Y, P, ((0.6, 0.19), (0.8, 0.092), (1.0, 0.075), (1.5, 0.074), (2.0, 0.078), (3.0, 0.092), (4.0, 0.10), (6.0, 0.09)), red, smooth: true)
  plot-line(X, Y, P, ((1.2, 0.2), (1.5, 0.075), (2.0, 0.02), (2.4, 0.012), (3.0, 0.01), (4.0, 0.008), (6.0, 0.006)), blue, smooth: true)
  plot-line(X, Y, P, ((1.5, 0.2), (1.8, 0.03), (2.0, 0.015), (2.4, 0.006), (3.0, 0.004), (4.0, 0.003), (6.0, 0.002)), orange, smooth: true)
  draw.line(P(X(1.0), y0), P(X(1.0), y1), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
  draw.line(P(X(2.0), y0), P(X(2.0), y1), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
  draw.line(P(X(2.6), y0), P(X(2.6), y1), stroke: (paint: gray, thickness: 0.6pt, dash: "dotted"))
  draw.content(P(X(1.1), Y(0.16)), text(size: 8pt)[$gamma = 0.52$])
  draw.content(P(X(2.07), Y(0.19)), text(size: 8pt)[$gamma = 0.51$])
  draw.content(P(X(3.0), Y(0.2)), text(size: 8pt)[Schwarzschild, $gamma = 1$])
  draw.content(P(X(4.6), Y(0.14)), text(size: 7pt)[$r_"cs"$ / $r_h$])
  draw.line(P(X(4.4), Y(0.11)), P(X(4.9), Y(0.15)), stroke: 0.6pt + ink)
})
