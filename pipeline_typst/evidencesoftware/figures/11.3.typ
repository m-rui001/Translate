// =====================================================================
// 图 11.3 —— IT 预算与持续时间
// 原图：figures/11.3.png（768×762）
// 棕色 + 为各项目；红/绿/蓝实线与虚线为分位数拟合曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 768
#let H = 762
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#995522")
  let grn = rgb("#00a000")
  let x0 = 72
  let x1 = 740
  let yb = 668
  let yt = 26
  let X(v) = x0 + (calc.log(v, base: 10) - calc.log(5, base: 10)) / (calc.log(260, base: 10) - calc.log(5, base: 10)) * (x1 - x0)
  let Y(v) = yb - v / 14 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(5), "5"), (X(10), "10"), (X(20), "20"), (X(50), "50"), (X(100), "100"), (X(200), "200")),
    yt: ((Y(2), "2"), (Y(4), "4"), (Y(6), "6"), (Y(8), "8"), (Y(10), "10"), (Y(12), "12"), (Y(14), "14")),
    w: 2.0, tick: 7, px: 18, xlabel: [IT 预算（百万欧元）], ylabel: [持续时间（年）])

  // 拟合线（对数 x 下的直线）
  line(((X(5), Y(1.9)), (X(260), Y(8.4))), c: red, w: 2.6)
  line(((X(5), Y(3.25)), (X(260), Y(9.8))), c: grn, w: 2.4)
  line(((X(5), Y(0.6)), (X(260), Y(7.0))), c: grn, w: 2.4)
  line(((X(5), Y(6.7)), (X(260), Y(13.3))), c: blue, w: 2.4)
  line(((X(5), Y(0.15)), (X(260), Y(3.5))), c: blue, w: 2.4)

  // 棕色 + 数据点
  let pts = (
    (6, 0.4), (7, 0.5), (7.5, 0.9), (8, 0.4), (9, 1.1), (11, 1.2), (12, 1.8), (13, 1.4),
    (14, 2.6), (15, 1.9), (17, 2.2), (18, 3.2), (20, 2.4), (22, 3.8), (25, 2.8), (28, 4.6),
    (30, 3.1), (33, 5.2), (36, 3.6), (40, 4.1), (45, 5.9), (50, 4.4), (55, 6.3), (62, 5.0),
    (70, 7.1), (78, 5.5), (88, 7.8), (95, 6.2), (105, 8.2), (115, 6.8), (130, 9.1), (145, 7.6),
    (160, 10.2), (175, 8.4), (195, 11.0), (220, 9.0), (250, 12.2), (280, 9.8),
  )
  for (xv, yv) in pts {
    mark(X(xv), Y(yv), kind: "plus", r: 7.5, c: brn, w: 2.2)
  }
})
