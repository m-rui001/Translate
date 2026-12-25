// =====================================================================
// 图 10.22 —— 误报与正确报告数量的二维密度与回归线
// 原图：figures/10.22.png（760×760）
// 分层密度带（黄→橙→红）沿白色回归线分布，空心黑圈为观测点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 760
#let H = 760
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, circle, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.circle, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let x0 = 86
  let x1 = 740
  let yb = 700
  let yt = 26
  let X(v) = x0 + v / 12.6 * (x1 - x0)
  let Y(v) = yb - v / 8.7 * (yb - yt)

  // 网格
  for v in (0, 2.5, 5, 7.5, 10, 12.5) {
    draw.line(P(X(v), yb), P(X(v), yt), stroke: st(c: rgb("#e5e5e5"), w: 1.2))
  }
  for v in (0, 2, 4, 6, 8) {
    draw.line(P(x0, Y(v)), P(x1, Y(v)), stroke: st(c: rgb("#e5e5e5"), w: 1.2))
  }

  // 沿回归线的分层密度带：y = 1.6 + 0.21 x
  let band(hw0, hw1, col, alpha) = {
    let up = ()
    let lo = ()
    for i in range(41) {
      let xv = i / 40 * 12.0
      let c = 1.62 + 0.208 * xv
      let hw = hw0 + hw1 * xv
      up.push((X(xv), Y(c + hw)))
      lo.push((X(xv), Y(c - hw)))
    }
    let poly = up
    for j in range(41) { poly.push(lo.at(40 - j)) }
    line(poly, close: true, fill: col.transparentize(alpha), c: col.transparentize(alpha), w: 0.2)
  }
  band(0.95, 0.24, rgb("#f5d76e"), 55%)
  band(0.60, 0.20, rgb("#f39c12"), 55%)
  band(0.34, 0.11, rgb("#e74c3c"), 50%)
  band(0.14, 0.05, rgb("#c0392b"), 60%)

  // 白色回归线
  line(((X(0), Y(1.62)), (X(11.6), Y(1.62 + 0.208 * 11.6))), c: white, w: 2.8)

  // 空心黑圈观测点
  let pts = (
    (0, 0), (0, 1), (0, 2), (0, 3), (0, 4),
    (1, 0), (1, 4), (2, 2), (2.4, 4), (3, 3), (3.2, 5),
    (4, 0), (4.2, 2), (4.5, 3), (5, 3), (6, 4), (8.3, 3),
    (10, 5), (12, 4),
  )
  for (xv, yv) in pts {
    circle(X(xv), Y(yv), 4.2, fill: white, c: black, w: 1.6)
  }

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0.0"), (X(2.5), "2.5"), (X(5), "5.0"), (X(7.5), "7.5"), (X(10), "10.0"), (X(12.5), "12.5")),
    yt: ((Y(0), "0"), (Y(2), "2"), (Y(4), "4"), (Y(6), "6"), (Y(8), "8")),
    w: 2.0, tick: 7, px: 18, xlabel: [误报], ylabel: [正确报告])
  // 上、右边框
  draw.line(P(x1, yt), P(x1, yb), stroke: st(c: rgb("#444444"), w: 1.8))
  draw.line(P(x0, yt), P(x1, yt), stroke: st(c: rgb("#444444"), w: 1.8))
})
