// 图 10.2：计算 delta log Z(n) 的围道
#set page(width: 10cm, height: (10 * 251 / 422) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 422
#let H = 251
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 40
  let x1 = 400
  let y0 = 30
  let y1 = 220
  let Xp = (v) => x0 + (v + 2.5) / 5 * (x1 - x0)
  let Yp = (v) => y0 + (2.0 - v) / 4 * (y1 - y0)
  axis-box(P, x0, y0, x1, y1, (-2, -1, 0, 1, 2), (-2, 0, 2), xlab: $t_E$, ylab: $x$, fs: 8pt)
  // 围道：沿实轴的割线（红）与绕原点的半圆（黑）
  draw.line(P(Xp(-2.5), Yp(0)), P(Xp(2.5), Yp(0)), stroke: 1.1pt + red)
  draw.catmull(P(Xp(-2.0), Yp(0)), P(Xp(-1.2), Yp(1.75)), P(Xp(0), Yp(2.1)), P(Xp(1.2), Yp(1.75)), P(Xp(2.0), Yp(0)), stroke: 1.1pt + ink)
  // 分支点与小圆
  draw.circle(P(Xp(-0.55), Yp(0)), radius: 3.2 * u, fill: ink)
  draw.circle(P(Xp(0.55), Yp(0)), radius: 3.2 * u, fill: ink)
  draw.content(P(Xp(-0.55), Yp(-0.55)), text(size: 8pt)[$z_1$])
  draw.content(P(Xp(0.55), Yp(-0.55)), text(size: 8pt)[$z_2$])
  draw.content(P(Xp(0), Yp(1.35)), text(size: 9pt)[$cal(C)$])
})
