// =====================================================================
// 图 10.21 —— 错误报告数与正确报告数的关系
// 原图：figures/10.21.png（723×777）
// 绿色 + 为各项目；红线为线性拟合；蓝线为两条非线性边界曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue, green

#let W = 723
#let H = 777
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(20), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let x0 = 95
  let x1 = 712
  let yb = 680
  let yt = 30
  let X(v) = x0 + v / 24 * (x1 - x0)
  let Y(v) = yb - v / 5 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(5), "5"), (X(10), "10"), (X(15), "15"), (X(20), "20")),
    yt: ((Y(0), "0"), (Y(1), "1"), (Y(2), "2"), (Y(3), "3"), (Y(4), "4"), (Y(5), "5")),
    w: 2.2, tick: 8, px: 20, xlabel: [错误报告], ylabel: [正确报告])

  // 线性拟合红线
  line(((X(0.3), Y(1.9)), (X(21.2), Y(5.0))), c: red, w: 2.6)
  // 上蓝曲线
  let up = ((0.5, 2.5), (2.0, 2.75), (4.0, 3.15), (5.5, 3.6), (7.0, 4.05), (8.5, 4.45), (10.0, 4.85), (11.2, 5.0))
  line(smooth(up.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: blue, w: 2.6)
  // 下蓝曲线
  let lo = ((0.5, 1.3), (1.5, 1.6), (2.5, 1.78), (4.0, 1.92), (6.0, 2.0), (9.0, 2.05), (14.0, 2.09), (18.0, 2.11), (24.0, 2.13))
  line(smooth(lo.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: blue, w: 2.6)

  // 绿色 + 数据点
  let pts = (
    (0, 0), (0.5, 0), (4, 0),
    (0.2, 1),
    (0.2, 2), (2.2, 2), (3.3, 2),
    (0.2, 3), (1.0, 3), (2.2, 3), (4.0, 3),
    (0.2, 4), (1.0, 4), (2.2, 4), (5.7, 4), (11.4, 4), (23.2, 4),
    (2.2, 5), (9.8, 5),
  )
  for (xv, yv) in pts {
    mark(X(xv), Y(yv), kind: "plus", r: 10, c: grn, w: 2.6)
  }
})
