// =====================================================================
// 图 11.38 —— 路径覆盖与杀死突变体百分比（不同 LOC 规模）
// 原图：figures/11.38.png（757×762）
// 空心圆圈按 LOC 规模着色（黄/绿/青/蓝）；红/绿/蓝曲线为逻辑斯蒂
// 型拟合及置信界。右下角图例为 1e1 / 1e2 / 1e3 三档。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 757
#let H = 762
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, circle, txt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.circle, K.txt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(23), lang: "zh", region: "cn")

#context canvas({
  bg()
  let x0 = 128
  let x1 = 736
  let yb = 682
  let yt = 22
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0.0), "0.0"), (X(0.2), "0.2"), (X(0.4), "0.4"), (X(0.6), "0.6"), (X(0.8), "0.8"), (X(1.0), "1.0")),
    yt: ((Y(0.0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 2.2, tick: 8, px: 23, xlabel: [路径覆盖], ylabel: [杀死突变体百分比])

  // 颜色按 LOC 规模
  let grn = rgb("#00e000")
  let csmall = rgb("#88d800")
  let cmid = rgb("#00d0a0")
  let clarge = rgb("#0030e0")
  // 拟合曲线
  let sig(v) = 0.98 * (1 - calc.exp(-3.6 * calc.pow(calc.max(0, v), 0.85)))
  let up = ()
  let lo = ()
  let mid = ()
  for i in range(71) {
    let v = i / 70
    mid.push((X(v), Y(sig(v))))
    up.push((X(v), Y(calc.min(1.0, sig(v) + 0.06))))
    lo.push((X(v), Y(calc.max(0.0, sig(v) - 0.06))))
  }
  line(up, c: blue, w: 2.4)
  line(lo, c: blue, w: 2.4)
  line(mid, c: red, w: 2.4)
  // 绿色拟合（略高）
  line(mid.map(p => (p.at(0), p.at(1) - 0)), c: grn, w: 2.4)

  // 空心圆圈散点
  let seed = 61
  for i in range(120) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let v = seed / 2147483648
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let r = seed / 2147483648
    let base = sig(v)
    let yv = calc.max(0.01, calc.min(0.99, base + (r - 0.5) * 0.62 * calc.max(0.15, 1 - 0.4 * v)))
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let kind = calc.rem(calc.floor(seed / 2147483648 * 3), 3)
    let col = (csmall, cmid, clarge).at(kind)
    circle(X(v), Y(yv), 8.0, fill: none, c: col, w: 2.3)
  }

  // 图例（右下）
  circle(X(0.80), Y(0.115), 7.5, fill: none, c: csmall, w: 2.3)
  txt(X(0.855), Y(0.115), [LOC ≈ 10¹], px: 21, anchor: "west")
  circle(X(0.80), Y(0.065), 7.5, fill: none, c: cmid, w: 2.3)
  txt(X(0.855), Y(0.065), [代码行数 ≈ 103], px: 21, anchor: "west")
  circle(X(0.80), Y(0.015), 7.5, fill: none, c: clarge, w: 2.3)
  txt(X(0.855), Y(0.015), [LOC ≈ 10³], px: 21, anchor: "west")
})
