// =====================================================================
// 图 13.32 —— Ubench CPU 性能随时间（2009–2010）的变化（两组量纲）
// 原图：figures/13.32.png（766×1471）
// 上：0~5e+05；下：0~120000；青色 + 点分布在若干水平带。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 766
#let H = 1471
#let wcm = 11.8
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cyan = rgb("#18d8e8")
  let redc = rgb("#e01818")
  // 上面板
  let x0 = 150
  let x1 = 700
  let yb1 = 640
  let yt1 = 40
  let X(v) = x0 + (v - 0) / 55 * (x1 - x0)
  let Y1(v) = yb1 - v / 550000 * (yb1 - yt1)
  axes(x0, yb1, x1, yt1,
    xt: ((X(0), "0"), (X(10), "10"), (X(20), "20"), (X(30), "30"), (X(40), "40"), (X(50), "50")),
    yt: ((Y1(0), "0e+00"), (Y1(1e5), "1e+05"), (Y1(2e5), "2e+05"), (Y1(3e5), "3e+05"), (Y1(4e5), "4e+05"), (Y1(5e5), "5e+05")),
    w: 2.8, tick: 10, px: 25, xlabel: [2009–2010], ylabel: [Ubench CPU 性能])
  for i in range(240) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.4) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 1.8) * 12345.678)
    let xv = calc.abs(r1) * 50
    let band = if calc.abs(r2) < 0.16 { 20000 + 15000 * calc.abs(r2) * 5 } else if calc.abs(r2) < 0.72 { 225000 + 60000 * calc.abs(r1) } else { 490000 + 50000 * calc.abs(r1) }
    mark(X(xv), Y1(if calc.abs(r2) < 0.12 { 12000 } else { band }), kind: "plus", r: 6.0, c: cyan, w: 2.0)
  }
  // 下面板
  let yb2 = 1360
  let yt2 = 790
  let Y2(v) = yb2 - v / 125000 * (yb2 - yt2)
  axes(x0, yb2, x1, yt2,
    xt: ((X(0), "0"), (X(10), "10"), (X(20), "20"), (X(30), "30"), (X(40), "40"), (X(50), "50")),
    yt: ((Y2(0), "0"), (Y2(20000), "20000"), (Y2(40000), "40000"), (Y2(60000), "60000"), (Y2(80000), "80000"), (Y2(100000), "100000"), (Y2(120000), "120000")),
    w: 2.8, tick: 10, px: 25, xlabel: [2009–2010], ylabel: [Ubench CPU 性能])
  for i in range(240) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.9) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 2.8) * 12345.678)
    let xv = calc.abs(r1) * 50
    let band = if calc.abs(r2) < 0.18 { 800 + 1500 * calc.abs(r1) } else if calc.abs(r2) < 0.5 { 56000 + 6000 * calc.abs(r1) } else { 114000 + 8000 * calc.abs(r1) }
    mark(X(xv), Y2(if calc.abs(r2) < 0.12 { 600 } else { band }), kind: "plus", r: 6.0, c: cyan, w: 2.0)
  }
})
