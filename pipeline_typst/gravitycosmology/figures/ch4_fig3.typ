// 图 4.3：Schwarzschild 有效势、碰撞参数 b=6.5 的光子轨迹与 b_c
#set page(width: 14cm, height: (14 * 577 / 972) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 972
#let H = 577
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 90
  let x1 = 920
  let y0 = 50
  let y1 = 520
  let X(v) = x0 + (v - 0.5) / 4.5 * (x1 - x0)
  let Y(v) = y0 + (0.14 - v) / 0.14 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (0.5, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0, 4.5, 5.0), (0, 0.02, 0.04, 0.06, 0.08, 0.10, 0.12, 0.14), xlab: $r slash M$, ylab: $V_"eff" (r)$, fs: 8pt)
  // 有效势曲线（黑）
  plot-line(X, Y, P, ((1.0, 0.135), (1.1, 0.10), (1.3, 0.065), (1.6, 0.043), (2.0, 0.032), (2.5, 0.027), (3.0, 0.026), (3.5, 0.027), (4.0, 0.03), (4.5, 0.031), (5.0, 0.031)), ink, smooth: true)
  // 水平线：b_crit 与 b=6.5
  draw.line(P(x0, Y(0.074)), P(x1, Y(0.074)), stroke: 1pt + red)
  draw.line(P(x0, Y(0.047)), P(x1, Y(0.047)), stroke: 1pt + rgb("#2e6da4"))
  // 光子轨迹示意（蓝）与黑洞
  draw.circle(P(X(1.0), Y(0.02)), radius: 12 * u, fill: ink)
  draw.catmull(P(X(0.55), Y(0.115)), P(X(1.0), Y(0.105)), P(X(1.6), Y(0.085)), P(X(2.2), Y(0.064)), P(X(2.8), Y(0.047)), P(X(3.5), Y(0.04)), P(X(4.3), Y(0.042)), P(X(5.0), Y(0.05)), stroke: 1.1pt + blue)
  draw.content(P(X(3.4), Y(0.088)), text(size: 7.5pt)[$b = b_c$])
  draw.content(P(X(3.8), Y(0.058)), text(size: 7.5pt)[$b = 6.5$])
  draw.content(P(X(2.0), Y(0.12)), text(size: 7.5pt)[最近接近半径])
  draw.line(P(X(2.45), Y(0.12)), P(X(2.85), Y(0.047)), stroke: 0.6pt + ink)
})
