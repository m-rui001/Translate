// =====================================================================
// 图 11.15 —— 每两周报告的产品召回数（2006–2011）
// 原图：figures/11.15.png（756×755）
// 青色 + 为双周计数；红线线性拟合；绿线为两条边界；黄线为平滑曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 756
#let H = 755
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(21), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00e0f0")
  let grn = rgb("#00e000")
  let yel = rgb("#f0e000")
  let x0 = 65
  let x1 = 735
  let yb = 680
  let yt = 28
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = yb - (v - 8) / 54 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0.0), "2006-05-16"), (X(0.42), "2008-11-25"), (X(0.80), "2010-06-30")),
    yt: ((Y(10), "10"), (Y(20), "20"), (Y(30), "30"), (Y(40), "40"), (Y(50), "50"), (Y(60), "60")),
    w: 2.0, tick: 7, px: 20, xlabel: [两周])

  // 年刻度小齿
  for i in range(0, 72) {
    let xx = x0 + i / 72 * (x1 - x0)
    draw.line(P(xx, yb), P(xx, yb + 5), stroke: st(c: ink, w: 1.3))
  }

  // 三条拟合线
  line(((X(0.0), Y(9.5)), (X(1.0), Y(24))), c: red, w: 2.6)
  line(((X(0.0), Y(15.5)), (X(1.0), Y(28.5))), c: grn, w: 2.4)
  line(((X(0.0), Y(4.5)), (X(1.0), Y(20))), c: grn, w: 2.4)
  // 黄色平滑曲线
  let yp = ((0.0, 12), (0.10, 12.5), (0.20, 10.5), (0.30, 15), (0.40, 23), (0.44, 22), (0.47, 14), (0.50, 13), (0.53, 16), (0.58, 14), (0.63, 14.5), (0.68, 13.5), (0.72, 15), (0.78, 21), (0.85, 30), (0.89, 28), (0.92, 25), (0.95, 22), (1.0, 26))
  line(smooth(yp.map(p => (X(p.at(0)), Y(p.at(1)))), sub: 8), c: yel, w: 2.6)

  // 青色 + 散点
  let seed = 53
  for i in range(105) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let u = seed / 2147483648
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let base = 11 + 15 * u
    let v = base + (seed / 2147483648 - 0.5) * 24
    let v2 = calc.max(9, calc.min(62, v))
    mark(X(u), Y(v2), kind: "plus", r: 10, c: cyan, w: 2.6)
  }
  // 显眼的高值点
  for (u, v) in ((0.43, 33), (0.52, 62), (0.88, 41), (0.91, 46), (0.97, 36), (0.99, 34)) {
    mark(X(u), Y(v), kind: "plus", r: 11, c: cyan, w: 2.8)
  }
})
