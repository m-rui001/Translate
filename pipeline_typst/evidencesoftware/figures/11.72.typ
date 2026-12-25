// =====================================================================
// 图 11.72 —— NetBSD 与 FreeBSD 前 100 周代码行对齐可视化
// 原图：figures/11.72.png（772×729）
// 红线：FreeBSD；青色虚线：NetBSD；灰色点线连接对应周。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 772
#let H = 729
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(27), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#1ad0e8")
  let x0 = 140
  let x1 = 734
  let yb = 620
  let yt = 32
  let X(v) = x0 + v / 102 * (x1 - x0)
  let Y(v) = yb - v / 2850 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(20), "20"), (X(40), "40"), (X(60), "60"), (X(80), "80"), (X(100), "100")),
    yt: ((Y(0), "0"), (Y(500), "500"), (Y(1000), "1000"), (Y(1500), "1500"), (Y(2000), "2000"), (Y(2500), "2500")),
    w: 3.2, tick: 12, px: 30, xlabel: [周], ylabel: [KLOC])
  // 红色 FreeBSD 阶梯曲线
  let redpt = ((0, 10), (12, 10), (13, 250), (24, 250), (28, 300), (30, 360), (32, 380), (60, 385), (61, 1350), (75, 1355), (78, 1450), (82, 1650), (86, 1800), (92, 1820), (96, 1900), (100, 2000))
  line(redpt.map(p => (X(p.at(0)), Y(p.at(1)))), c: red, w: 3.2)
  // 青色虚线 NetBSD
  let cypt = ((0, 500), (6, 720), (10, 780), (13, 920), (18, 1040), (24, 1180), (30, 1480), (35, 1650), (42, 1780), (50, 2000), (58, 2250), (64, 2480), (70, 2600), (80, 2670), (90, 2720), (98, 2780), (100, 2750))
  line(cypt.map(p => (X(p.at(0)), Y(p.at(1)))), c: cyan, w: 3.2, dash: "dashed")
  // 灰色点线对齐连接：将 FreeBSD 曲线按位移映射到 NetBSD
  let seed = 29
  for i in range(22) {
    let w = 10 + i * 4
    let rv = if w < 12 { 8 } else if w < 60 { 300 + (w - 12) * 3 } else if w < 76 { 1350 + (w - 60) * 20 } else { 1500 + (w - 76) * 20 }
    let nv = 450 + w * 24
    let xr = X(w)
    let xn = X(calc.min(100, w + 6 + calc.rem(i, 3) * 2))
    draw.line(P(xr, Y(rv)), P(xn, Y(nv)), stroke: st(c: rgb("#707070"), w: 1.6, dash: (1pt, 3pt)))
  }
})
