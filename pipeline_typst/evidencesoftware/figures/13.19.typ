// =====================================================================
// 图 13.19 —— 带宽（MB/s）随偏移量（GB）的变化（两组实验）
// 原图：figures/13.19.png（763×1294）
// 上：偏移量 0~35 GB；下：偏移量 0~150 GB；多色散点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 763
#let H = 1294
#let wcm = 11.6
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(28), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cols = (rgb("#f0d020"), rgb("#e05090"), rgb("#10d8e0"), rgb("#f08040"), rgb("#b040a0"))
  // 上面板
  let x0 = 150
  let x1 = 720
  let yb1 = 600
  let yt1 = 40
  let X1(v) = x0 + v / 38 * (x1 - x0)
  let Y1(v) = yb1 - (v - 38) / 34 * (yb1 - yt1)
  axes(x0, yb1, x1, yt1,
    xt: ((X1(0), "0"), (X1(5), "5"), (X1(10), "10"), (X1(15), "15"), (X1(20), "20"), (X1(25), "25"), (X1(30), "30"), (X1(35), "35")),
    yt: ((Y1(40), "40"), (Y1(45), "45"), (Y1(50), "50"), (Y1(55), "55"), (Y1(60), "60"), (Y1(65), "65"), (Y1(70), "70")),
    w: 2.8, tick: 10, px: 27, xlabel: [偏移量（GB）], ylabel: [带宽（MB/s）])
  for i in range(170) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.4) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 1.9) * 12345.678)
    let off = 0.5 + i * 0.21
    let base = 69 - 0.34 * calc.pow(off, 1.55)
    let v = base + 3.5 * (calc.abs(r1) - 0.5) - (if off > 26 { 1.4 } else { 0 })
    mark(X1(off), Y1(calc.max(38, calc.min(72, v))), kind: "plus", r: 6.5, c: cols.at(calc.rem(i, 4)), w: 2.4)
  }
  // 下面板
  let yb2 = 1230
  let yt2 = 690
  let X2(v) = x0 + v / 160 * (x1 - x0)
  let Y2(v) = yb2 - (v - 28) / 55 * (yb2 - yt2)
  axes(x0, yb2, x1, yt2,
    xt: ((X2(0), "0"), (X2(50), "50"), (X2(100), "100"), (X2(150), "150")),
    yt: ((Y2(30), "30"), (Y2(40), "40"), (Y2(50), "50"), (Y2(60), "60"), (Y2(70), "70"), (Y2(80), "80")),
    w: 2.8, tick: 10, px: 27, xlabel: [偏移量（GB）], ylabel: [带宽（MB/s）])
  for i in range(260) {
    let r1 = calc.fract(calc.sin(i * 21.989 + 0.7) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 51.233 + 2.4) * 12345.678)
    let off = 1 + calc.abs(r1) * 150
    let base = 82 - 0.0058 * off - 0.0017 * calc.pow(off, 1.35) + (if off < 12 { 8 } else { 0 })
    let v = base + 5.0 * (calc.abs(r2) - 0.55)
    mark(X2(off), Y2(calc.max(28, calc.min(84, v))), kind: "plus", r: 5.5, c: cols.at(calc.rem(i, 5)), w: 2.0)
  }
})
