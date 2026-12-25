// =====================================================================
// 图 11.16 —— 每两周报告的产品召回数（分段拟合）
// 原图：figures/11.16.png（746×729）
// 青色 + 为双周计数；红/绿线为分段线性与平滑拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 746
#let H = 729
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(21), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00e0f0")
  let grn = rgb("#00e000")
  let x0 = 65
  let x1 = 733
  let yb = 654
  let yt = 26
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = yb - (v - 4) / 37 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0.0), "2006-05-16"), (X(0.45), "2008-10-27"), (X(0.82), "2010-04-26")),
    yt: ((Y(5), "5"), (Y(10), "10"), (Y(15), "15"), (Y(20), "20"), (Y(25), "25"), (Y(30), "30"), (Y(35), "35"), (Y(40), "40")),
    w: 2.0, tick: 7, px: 20, xlabel: [两周])
  for i in range(0, 72) {
    let xx = x0 + i / 72 * (x1 - x0)
    draw.line(P(xx, yb), P(xx, yb + 5), stroke: st(c: ink, w: 1.3))
  }

  // 下段红/绿线与上段红/绿线
  line(((X(0.0), Y(12.5)), (X(0.85), Y(17.5))), c: red, w: 2.6)
  line(((X(0.84), Y(28.5)), (X(1.0), Y(24.7))), c: red, w: 2.6)
  let g1 = ((0.0, 17.5), (0.15, 17.0), (0.30, 17.0), (0.50, 19.0), (0.75, 22.0), (0.84, 22.2))
  line(smooth(g1.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 6), c: grn, w: 2.4)
  let g2 = ((0.0, 7.5), (0.15, 10.5), (0.30, 12.5), (0.50, 13.0), (0.75, 12.5), (0.84, 12.2))
  line(smooth(g2.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 6), c: grn, w: 2.4)
  let g3 = ((0.84, 38.5), (0.90, 34.5), (0.94, 32.0), (0.96, 32.5), (1.0, 34.5))
  line(smooth(g3.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 6), c: grn, w: 2.4)
  let g4 = ((0.84, 19.0), (0.90, 21.5), (0.94, 21.7), (0.98, 17.0), (1.0, 15.0))
  line(smooth(g4.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 6), c: grn, w: 2.4)

  // 青色 + 散点
  let seed = 67
  for i in range(110) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let u = seed / 2147483648
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let base = 9 + 8 * u + (if u > 0.84 { 8 } else { 0 })
    let v = base + (seed / 2147483648 - 0.5) * 12
    mark(X(u), Y(calc.max(5, calc.min(40, v))), kind: "plus", r: 9.5, c: cyan, w: 2.5)
  }
  for (u, v) in ((0.46, 33), (0.88, 40), (0.93, 36), (0.96, 30), (0.90, 27), (0.88, 26)) {
    mark(X(u), Y(v), kind: "plus", r: 10.5, c: cyan, w: 2.7)
  }
})
