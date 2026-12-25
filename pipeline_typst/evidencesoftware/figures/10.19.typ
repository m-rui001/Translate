// =====================================================================
// 图 10.19 —— 污染正态 / 混合分布密度示意
// 原图：figures/10.19.png（2008×1523，裁去正文文字，只保留右下密度图）
// 红：受污染分布密度；青：理论正态密度；竖线标出两组峰位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 1028
#let H = 830
#let ox = 980
#let oy = 665
#let wcm = 16.6
#let K = kit(W, H, wcm, ox: ox, oy: oy)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(24), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00dce6")
  let x0 = 55
  let x1 = 990
  let yb = 760
  let yt = 30
  let X(v) = x0 + (v + 4) / 8 * (x1 - x0)
  let Y(v) = yb - v / 0.40 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(-4), "-4"), (X(-2), "-2"), (X(0), "0"), (X(2), "2"), (X(4), "4")),
    yt: ((Y(0.0), "0.0"), (Y(0.1), "0.1"), (Y(0.2), "0.2"), (Y(0.3), "0.3"), (Y(0.4), "0.4")),
    w: 2.2, tick: 9, px: 24)

  // 两条密度曲线
  let c1 = ()
  let c2 = ()
  for i in range(161) {
    let v = -4 + i / 160 * 8
    // 污染分布：主正态（略有偏左）+ 小峰
    let d1 = 0.355 * calc.exp(-0.5 * calc.pow((v + 1.72) / 0.68, 2)) + 0.02 * calc.exp(-0.5 * calc.pow((v - 1.5) / 0.55, 2))
    let d2 = 0.40 * calc.exp(-0.5 * calc.pow((v + 1.72) / 0.55, 2))
    c1.push((X(v), Y(d1)))
    c2.push((X(v), Y(d2)))
  }
  line(c1, c: red, w: 3.0)
  line(c2, c: cyan, w: 3.0)

  // 两组峰位置的竖直标线
  draw.line(P(X(-2), yb), P(X(-2), Y(0.325)), stroke: st(c: cyan, w: 2.4))
  draw.line(P(X(2), yb), P(X(2), Y(0.325)), stroke: st(c: cyan, w: 2.4))
  draw.line(P(X(-3.4), yb), P(X(-3.4), Y(0.10)), stroke: st(c: red, w: 2.4))
  draw.line(P(X(3.4), yb), P(X(3.4), Y(0.10)), stroke: st(c: red, w: 2.4))
})
