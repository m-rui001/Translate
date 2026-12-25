// =====================================================================
// 图 10.23 —— SPECint 结果的核密度估计
// 原图：figures/10.23.png（760×818）
// 橙红实线为密度曲线，两侧点线为置信带。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 760
#let H = 818
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(19), lang: "zh", region: "cn")

#context canvas({
  bg()
  let oc = rgb("#cc5c3a")
  let x0 = 185
  let x1 = 745
  let yb = 660
  let yt = 78
  let X(v) = x0 + v / 86 * (x1 - x0)
  let Y(v) = yb - v / 0.033 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(20), "20"), (X(40), "40"), (X(60), "60"), (X(80), "80")),
    yt: ((Y(0.000), "0.000"), (Y(0.005), "0.005"), (Y(0.010), "0.010"), (Y(0.015), "0.015"), (Y(0.020), "0.020"), (Y(0.025), "0.025"), (Y(0.030), "0.030")),
    w: 2.0, tick: 8, px: 20, xlabel: [SPECint 结果], ylabel: [密度])

  let ctrl = (
    (0, 0.0000), (5, 0.0010), (10, 0.0042), (15, 0.0100), (20, 0.0180), (24, 0.0240),
    (28, 0.0258), (32, 0.0260), (36, 0.0272), (40, 0.0260), (45, 0.0220), (50, 0.0170),
    (55, 0.0125), (60, 0.0085), (64, 0.0048), (68, 0.0020), (72, 0.0008), (78, 0.0002), (82, 0.0000),
  )
  let sm = smooth(ctrl, sub: 4)
  line(sm.map(p => (X(p.at(0)), Y(p.at(1)))), c: oc, w: 2.8)
  // 置信带（上下各偏 0.0042，截断到 0）
  let up = sm.map(p => (X(p.at(0)), Y(calc.min(0.032, p.at(1) + 0.0042))))
  let lo = sm.map(p => (X(p.at(0)), Y(calc.max(0.0000, p.at(1) - 0.0042))))
  line(up, c: oc, w: 1.8, dash: "dotted")
  line(lo, c: oc, w: 1.8, dash: "dotted")
})
