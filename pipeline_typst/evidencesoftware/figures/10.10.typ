// =====================================================================
// 图 10.10 —— 样本量 3 与 12 时样本均值的密度（各重复 1,000 次）
// 原图：figures/10.10.png（750×705）
// 红：每次抽 3 项；青：每次抽 12 项。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 750
#let H = 705
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00dce6")
  // 坐标：x 0..6e10；y 0..0.16
  let x0 = 88
  let x1 = 735
  let y0 = 635
  let y1 = 28
  let X(v) = x0 + v / 6.0e10 * (x1 - x0)
  let Y(v) = y0 - v / 0.16 * (y0 - y1)

  axes(x0, y0, x1, y1,
    xt: ((X(0), "0e+00"), (X(2e10), "2e+10"), (X(4e10), "4e+10"), (X(6e10), "6e+10")),
    yt: ((Y(0.00), "0.00"), (Y(0.02), "0.02"), (Y(0.04), "0.04"), (Y(0.06), "0.06"), (Y(0.08), "0.08"), (Y(0.10), "0.10"), (Y(0.12), "0.12"), (Y(0.14), "0.14")),
    w: 2.0, tick: 7, px: 18, xlabel: [样本均值], ylabel: [密度（10⁻⁹）])
  draw.line(P(x0, 16), P(x0, y0), stroke: st(c: ink, w: 2.0))

  // 两条正态密度曲线
  let c1 = ()
  let c2 = ()
  for i in range(161) {
    let v = i / 160 * 5.8e10
    let d1 = 0.075 * calc.exp(-0.5 * calc.pow((v - 1.15e10) / (0.28e10), 2)) + 0.016 * calc.exp(-0.5 * calc.pow((v - 2.55e10) / (0.55e10), 2))
    let d2 = 0.150 * calc.exp(-0.5 * calc.pow((v - 1.50e10) / (0.22e10), 2))
    c1.push((X(v), Y(d1)))
    c2.push((X(v), Y(d2)))
  }
  line(c1, c: red, w: 2.8)
  line(c2, c: cyan, w: 2.8)

  // 图例（右上）
  rect(X(4.55e10), Y(0.128), X(4.73e10), Y(0.120), fill: red, c: red, w: 0.5)
  txt(X(4.77e10), Y(0.124), [3 项], px: 20, anchor: "west")
  rect(X(4.55e10), Y(0.096), X(4.73e10), Y(0.088), fill: cyan, c: cyan, w: 0.5)
  txt(X(4.77e10), Y(0.092), [12 项], px: 20, anchor: "west")
})
