// =====================================================================
// 图 11.34 —— 1962–1984 年美国空军 Fortran 代码的 KLOC 与开发成本
// 原图：figures/11.34.png（748×752）
// 绿色 + 为项目；红/蓝实线为移除离群值前的拟合，虚线为移除后（红色
// 圆圈标出离群点）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 748
#let H = 752
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, circle, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.circle, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let x0 = 94
  let x1 = 728
  let yb = 660
  let yt = 24
  let X(v) = x0 + (calc.log(v, base: 10) - calc.log(3, base: 10)) / (calc.log(2000, base: 10) - calc.log(3, base: 10)) * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) - calc.log(0.05, base: 10)) / (calc.log(30, base: 10) - calc.log(0.05, base: 10)) * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(5), "5"), (X(10), "10"), (X(20), "20"), (X(50), "50"), (X(200), "200"), (X(500), "500")),
    yt: ((Y(0.1), "0.1"), (Y(0.2), "0.2"), (Y(0.5), "0.5"), (Y(1.0), "1.0"), (Y(2.0), "2.0"), (Y(5.0), "5.0"), (Y(10.0), "10.0"), (Y(20.0), "20.0")),
    w: 2.2, tick: 8, px: 21, xlabel: [KLOC], ylabel: [开发成本（百万美元）])

  // 蓝色实线/虚线、红色实线/虚线
  line(((X(3), Y(2.0)), (X(2000), Y(11.0))), c: blue, w: 2.6)
  line(((X(3), Y(0.75)), (X(2000), Y(12.5))), c: blue, w: 2.6, dash: "dashed")
  line(((X(3), Y(0.17)), (X(2000), Y(10.2))), c: red, w: 2.6)
  line(((X(3), Y(0.105)), (X(2000), Y(10.7))), c: red, w: 2.6, dash: "dashed")

  // 绿色 + 数据点
  let pts = ((3.2, 0.07), (18, 0.11), (50, 1.05), (50, 1.35), (50, 1.55), (50, 1.75), (50, 1.9), (53, 1.1), (70, 1.52), (95, 1.72), (100, 1.85), (100, 3.0), (120, 1.9), (140, 2.0), (270, 0.10), (300, 3.7), (420, 14.5), (480, 9.3), (480, 6.5), (520, 20.0), (590, 11.8), (680, 4.0), (700, 7.4), (800, 14.8), (960, 8.9), (1000, 12.8), (1050, 3.15), (1100, 15.0), (1200, 10.3), (1350, 2.7), (1700, 1.2), (1900, 9.0), (2000, 11.2))
  for (xv, yv) in pts { mark(X(xv), Y(yv), kind: "plus", r: 10, c: grn, w: 2.6) }
  // 红色圆圈标出离群点 (约 50 KLOC, 25 百万美元)
  circle(X(50), Y(24.5), 20, fill: none, c: red, w: 3.2)
  mark(X(50), Y(24.5), kind: "plus", r: 10, c: grn, w: 2.6)
})
