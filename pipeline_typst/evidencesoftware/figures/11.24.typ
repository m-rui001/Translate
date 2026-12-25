// =====================================================================
// 图 11.24 —— 每两周报告的产品召回数（折线拟合对比）
// 原图：figures/11.24.png（761×1558）
// 绿色折线为原始数据；红线为分段线性拟合；蓝线为整体线性拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 761
#let H = 1558
#let wcm = 11.4
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(23), lang: "zh", region: "cn")

#context canvas({
  bg()
  let grn = rgb("#00e000")
  let x0 = 78
  let x1 = 738
  let yb = 1490
  let yt = 30
  let X(v) = x0 + v / 73 * (x1 - x0)
  let Y(v) = yb - v / 66 * (yb - yt)

  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(10), "10"), (X(20), "20"), (X(30), "30"), (X(40), "40"), (X(50), "50"), (X(60), "60"), (X(70), "70")),
    yt: ((Y(10), "10"), (Y(20), "20"), (Y(30), "30"), (Y(40), "40"), (Y(50), "50"), (Y(60), "60")),
    w: 2.2, tick: 8, px: 23, xlabel: [两周], ylabel: [报告的产品召回])
  draw.line(P(x0, 16), P(x0, yb), stroke: st(c: ink, w: 2.2))

  // 绿色折线（双周计数，含 33、66 附近大峰）
  let pts = ()
  for i in range(73) {
    let base = 13.0 + 0.10 * i + 5.2 * calc.sin(i * 1.7) + 3.0 * calc.sin(i * 0.73 + 1.0)
    let v = calc.max(3, 17 + (base - 17) * 0.85)
    if i == 32 { v = 62.0 }
    if i == 65 { v = 46.5 }
    if i == 66 { v = 40.5 }
    if i == 63 { v = 38.5 }
    if i == 64 { v = 41.0 }
    pts.push((X(i), Y(v)))
  }
  line(pts, c: grn, w: 2.2)
  // 蓝色整体线性
  line(((X(1), Y(14.2)), (X(72), Y(34.5))), c: blue, w: 2.6)
  // 红色分段线性
  line(((X(1), Y(13.0)), (X(55), Y(16.8))), c: red, w: 2.8)
  line(((X(55), Y(16.8)), (X(72), Y(32.0))), c: red, w: 2.8)
})
