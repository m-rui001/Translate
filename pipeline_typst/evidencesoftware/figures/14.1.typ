// =====================================================================
// 图 14.1 —— 代码评审时间（分钟）与代码行数 LOC 的关系（双对数）
// 原图：figures/14.1.png（762×756）
// 棕色 + 为样本；蓝线为随 LOC 增长的拟合；红竖线 LOC=1e4；绿线 y=0.5。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 762
#let H = 756
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c06040")
  let blu = rgb("#1820d0")
  let grn = rgb("#30d030")
  let x0 = 150
  let x1 = 720
  let yb = 640
  let yt = 30
  let X(v) = x0 + (calc.log(v, base: 10) + 0.2) / 6.2 * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) + 1.0) / 3.9 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(1), "1e+00"), (X(1e2), "1e+02"), (X(1e4), "1e+04"), (X(1e6), "1e+06")),
    yt: ((Y(0.1), "0.1"), (Y(0.5), "0.5"), (Y(1.0), "1.0"), (Y(5.0), "5.0"), (Y(10.0), "10.0"), (Y(50.0), "50.0"), (Y(100.0), "100.0"), (Y(500.0), "500.0")),
    w: 3.0, tick: 12, px: 29, xlabel: [LOC], ylabel: [评审时间（分钟）])
  // 散点云：LOC 1~1e6，时间围绕 0.5*LOC^0.28 分布
  for i in range(650) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.3) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 1.9) * 12345.678)
    let r3 = calc.fract(calc.sin(i * 37.719 + 4.1) * 24680.135)
    let xv = calc.pow(10, -0.1 + 5.4 * calc.abs(r1))
    let base = 0.25 * calc.pow(xv, 0.32)
    let yv = base * calc.pow(10, (calc.abs(r2) - 0.5) * 2.2) * (if calc.abs(r3) > 0.9 { 3.0 } else { 1 })
    mark(X(xv), Y(calc.max(0.1, calc.min(600, yv))), kind: "plus", r: 6.0, c: brn, w: 2.2)
  }
  // 蓝线：幂律增长
  line(((X(3), Y(0.12)), (X(30), Y(0.6)), (X(300), Y(2.2)), (X(3000), Y(8)), (X(3e4), Y(28)), (X(3e5), Y(95)), (X(2e6), Y(500))), c: blu, w: 3.0)
  // 红竖线
  draw.line(P(X(1e4), Y(0.1)), P(X(1e4), Y(500)), stroke: st(c: rgb("#e01818"), w: 3.0))
  // 绿水平线 y=0.5（LOC ≤ 1e4）
  draw.line(P(X(1), Y(0.5)), P(X(1e4), Y(0.5)), stroke: st(c: grn, w: 3.0))
})
