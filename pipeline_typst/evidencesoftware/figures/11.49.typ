// =====================================================================
// 图 11.49 —— Linux 内核每个非错误修复版本代码行数的逻辑方程拟合
// 原图：figures/11.49.png（763×1985，裁去上方留白，保留下方散点图）
// 青色 + 为各版本 MLOC；红线为逻辑方程拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 763
#let H = 920
#let oy = 1020
#let wcm = 9.0
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(24), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00eef0")
  let x0 = 56
  let x1 = 748
  let yb = 858
  let yt = 42
  let X(v) = x0 + v / 6100 * (x1 - x0)
  let Y(v) = yb - v / 8.5 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(1000), "1000"), (X(2000), "2000"), (X(3000), "3000"), (X(4000), "4000"), (X(5000), "5000"), (X(6000), "6000")),
    yt: ((Y(0), "0"), (Y(2), "2"), (Y(4), "4"), (Y(6), "6"), (Y(8), "8")),
    w: 2.6, tick: 9, px: 25, xlabel: [1.0 版本发布天数], ylabel: [代码总行数（MLOC）])

  // 逻辑曲线
  let rp = ()
  for i in range(121) {
    let v = i / 120 * 6050
    let yv = 7.75 / (1 + calc.exp(-(v - 2900) / 880))
    rp.push((X(v), Y(yv)))
  }
  line(rp, c: red, w: 3.0)

  // 青色 + 密集版本点（沿曲线分布，末尾略高）
  let seed = 73
  for i in range(260) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let v = 60 + seed / 2147483648 * 5200
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let base = 7.75 / (1 + calc.exp(-(v - 2900) / 880))
    let yv = base * (0.92 + 0.14 * seed / 2147483648)
    mark(X(v), Y(calc.min(8.3, yv)), kind: "plus", r: 6.0, c: cyan, w: 2.0)
  }
  for (v, yv) in ((4400, 6.0), (4700, 7.0), (5100, 8.15), (5300, 8.2), (5600, 7.4)) {
    mark(X(v), Y(yv), kind: "plus", r: 8.0, c: cyan, w: 2.4)
  }
})
