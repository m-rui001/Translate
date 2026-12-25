// =====================================================================
// 图 11.20 —— 每两周报告的产品召回数（分段均值，上下两幅）
// 原图：figures/11.20.png（759×1186）
// 上图：青色折线为原始双周计数，红线为 PELT 检测到的分段均值；
// 下图：同一数据叠加模型拟合与分段直线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red, blue

#let W = 759
#let H = 1186
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#00e0f0")
  // 构造 72 个双周计数的锯齿序列（确定性，含第 33 与 66 个尖峰）
  let vals = ()
  for i in range(72) {
    let base = 13.0 + 0.11 * i + 5.5 * calc.sin(i * 1.7) + 3.2 * calc.sin(i * 0.73 + 1.0)
    let v = calc.max(3, 17 + (base - 17) * 0.9)
    if i == 32 { v = 62.0 }
    if i == 65 { v = 46.5 }
    if i == 66 { v = 40.5 }
    if i == 63 { v = 39.5 }
    if i == 64 { v = 41.0 }
    vals.push(v)
  }

  // ---------------- 上图 ----------------
  let x0 = 72
  let x1 = 738
  let yb = 520
  let yt = 24
  let X(v) = x0 + v / 72 * (x1 - x0)
  let Y(v) = yb - v / 68 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(10), "10"), (X(20), "20"), (X(30), "30"), (X(40), "40"), (X(50), "50"), (X(60), "60"), (X(70), "70")),
    yt: ((Y(10), "10"), (Y(20), "20"), (Y(30), "30"), (Y(40), "40"), (Y(50), "50"), (Y(60), "60")),
    w: 2.0, tick: 7, px: 21, xlabel: [两周], ylabel: [报告的产品召回])
  let pts = ()
  for i in range(72) { pts.push((X(i), Y(vals.at(i)))) }
  line(pts, c: cyan, w: 2.4)
  // 严格分段常数均值（红色水平段）
  draw.line(P(X(1), Y(13.6)), P(X(62), Y(13.6)), stroke: st(c: red, w: 2.8))
  draw.line(P(X(62), Y(29.2)), P(X(72), Y(29.2)), stroke: st(c: red, w: 2.8))

  // ---------------- 下图 ----------------
  let yb2 = 1130
  let yt2 = 610
  let Y2(v) = yb2 - v / 48 * (yb2 - yt2)
  axes(x0, yb2, x1, yt2,
    xt: ((X(0), "0"), (X(10), "10"), (X(20), "20"), (X(30), "30"), (X(40), "40"), (X(50), "50"), (X(60), "60"), (X(70), "70")),
    yt: ((Y2(10), "10"), (Y2(20), "20"), (Y2(30), "30"), (Y2(40), "40")),
    w: 2.0, tick: 7, px: 21, xlabel: [两周], ylabel: [报告的产品召回])
  let pts2 = ()
  for i in range(72) { pts2.push((X(i), Y2(vals.at(i)))) }
  line(pts2, c: cyan, w: 2.0)
  // 分段均值（红）与平滑趋势（蓝）
  let segs = ((1, 14.0), (10, 12.5), (20, 14.2), (32, 15.5), (42, 16.5), (55, 17.3), (66, 26.0), (72, 25.0))
  let sp = ()
  for i in range(72) {
    let vv = 13.5 + 0.18 * i
    sp.push((X(i), Y2(vv)))
  }
  line(sp, c: blue, w: 2.2)
  let redp = ((1, 13.5), (32, 15.2), (52, 16.5), (56, 20.0), (72, 31.0))
  line(redp.map(p => (X(p.at(0)), Y2(p.at(1)))), c: red, w: 2.4)
})
