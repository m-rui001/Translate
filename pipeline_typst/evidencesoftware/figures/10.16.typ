// =====================================================================
// 图 10.16 —— 偏态分布（执行时间）的众数、中位数与均值
// 原图：figures/10.16.png（761×622）
// 橙色密度曲线；蓝线为众数，绿线为中位数，红线为均值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue, green

#let W = 761
#let H = 622
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, rtxt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.rtxt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(19), lang: "zh", region: "cn")

#context canvas({
  bg()
  let org = rgb("#d2691e")
  let x0 = 100
  let x1 = 742
  let yb = 580
  let yt = 22
  let X(v) = x0 + v / 1.2e11 * (x1 - x0)
  let Y(v) = yb - v / 5.5e-11 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(2e10), "2×10¹⁰"), (X(4e10), "4×10¹⁰"), (X(6e10), "6×10¹⁰"), (X(8e10), "8×10¹⁰"), (X(1e11), "1×10¹¹")),
    yt: ((Y(0), "0"), (Y(1e-11), "1×10⁻¹¹"), (Y(2e-11), "2×10⁻¹¹"), (Y(3e-11), "3×10⁻¹¹"), (Y(4e-11), "4×10⁻¹¹"), (Y(5e-11), "5×10⁻¹¹")),
    w: 2.0, tick: 7, px: 17, xlabel: [执行时间])
  rtxt(26, (yb + yt) / 2, 90deg, [密度], px: 19)

  // 右偏密度曲线（对数正态形状）
  let pts = ()
  for i in range(121) {
    let v = i / 120 * 1.15e11
    let z = calc.log(calc.max(v, 1), base: 10)
    // 峰值约在 1.35e10，长尾向右
    let d = if v < 1e8 { 0 } else {
      4.7e-11 * calc.exp(-0.5 * calc.pow((calc.ln(v) - calc.ln(1.35e10)) / 0.78, 2))
    }
    pts.push((X(v), Y(d)))
  }
  line(pts, c: org, w: 2.8)

  // 三条竖线：众数（蓝）、中位数（绿）、均值（红）
  draw.line(P(X(1.35e10), yb), P(X(1.35e10), Y(3.9e-11)), stroke: st(c: blue, w: 2.6))
  draw.line(P(X(1.48e10), yb), P(X(1.48e10), Y(4.5e-11)), stroke: st(c: green, w: 2.6))
  draw.line(P(X(1.62e10), yb), P(X(1.62e10), Y(5.0e-11)), stroke: st(c: red, w: 2.6))
  txt(X(0.90e10), Y(4.55e-11), [众数], px: 22, c: blue, anchor: "center")
  txt(X(2.18e10), Y(5.15e-11), [中位数], px: 22, c: green, anchor: "center")
  txt(X(3.05e10), Y(4.25e-11), [均值], px: 22, c: red, anchor: "center")
})
