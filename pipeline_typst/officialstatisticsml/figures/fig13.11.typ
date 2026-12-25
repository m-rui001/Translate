// 图 13.11　2022 年 12 月调查数据与模型估计对比
// 横轴 Turnover (survey data)，纵轴 Turnover (estimation with ML)，红线为对角线/回归线。
#set page(width: 13cm, height: 13cm * 619 / 1244, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1244
#let H = 619
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 100
  let x1 = 1190
  let y0 = 55
  let y1 = 520
  let X(v) = x0 + v / 2.1e9 * (x1 - x0)
  let Y(v) = y1 - v / 2.2e9 * (y1 - y0)
  draw.content(P(640, 24), text(size: 11.5pt, fill: luma(15))[Survey data vs. Model Estimation. December 2022])
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.5pt + luma(110))
  for (v, lab) in ((0.0, "0.0e+00"), (0.5e9, "5.0e+08"), (1.0e9, "1.0e+09"), (1.5e9, "1.5e+09"), (2.0e9, "2.0e+09")) {
    draw.line(P(X(v), y0), P(X(v), y1), stroke: 0.4pt + luma(225))
    draw.content(P(X(v), y1 + 14), text(size: 7.4pt, fill: luma(25), lab))
  }
  for (v, lab) in ((0.0, "0.0"), (0.5e9, "0.5"), (1.0e9, "1.0"), (1.5e9, "1.5"), (2.0e9, "2.0")) {
    draw.line(P(x0, Y(v)), P(x1, Y(v)), stroke: 0.4pt + luma(225))
    draw.content(P(x0 - 10, Y(v)), anchor: "east", text(size: 7.4pt, fill: luma(25), lab))
  }
  draw.content(P((x0 + x1) / 2, y1 + 46), text(size: 10.5pt, fill: luma(15))[Turnover (survey data)])
  draw.content(P(14, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.6pt, fill: luma(15))[Turnover (estimation with ML) [×10⁹]]))
  // 红色对角线（略高于对角线）
  draw.line(P(X(0), Y(0)), P(X(2.1e9), Y(2.18e9)), stroke: 1.5pt + rgb("#d0403a"))
  // 点：小企业密集在原点附近，大企业沿直线
  for i in range(100) {
    let sv = 0.015e9 + (i / 100) * 0.18e9 + 0.006e9 * calc.sin(i * 6.3)
    let mv = sv * (0.95 + 0.12 * calc.sin(i * 1.7))
    draw.circle(P(X(sv), Y(mv)), radius: 2.8 * u, fill: luma(10), stroke: none)
  }
  for (sv, mv) in ((0.30e9, 0.32e9), (0.36e9, 0.38e9), (0.42e9, 0.45e9), (0.52e9, 0.56e9), (0.62e9, 0.64e9), (0.80e9, 0.84e9), (1.34e9, 1.40e9), (1.74e9, 1.82e9), (1.94e9, 2.0e9), (2.02e9, 2.06e9)) {
    draw.circle(P(X(sv), Y(mv)), radius: 3.2 * u, fill: luma(10), stroke: none)
  }
})
