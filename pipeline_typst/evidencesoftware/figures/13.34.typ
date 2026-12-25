// =====================================================================
// 图 13.34 —— 编写代码行数（千行）与经验（年）的三种回归拟合
// 原图：figures/13.34.png（761×741）
// 棕 + 为样本；红：二次项；绿：局部加权回归；蓝：指数。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 761
#let H = 741
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, smooth, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c06040")
  let redc = rgb("#e01010")
  let grn = rgb("#10c010")
  let blu = rgb("#1020e0")
  let x0 = 150
  let x1 = 720
  let yb = 640
  let yt = 30
  let X(v) = x0 + v / 32 * (x1 - x0)
  let Y(v) = yb - v / 220 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(5), "5"), (X(10), "10"), (X(15), "15"), (X(20), "20"), (X(25), "25"), (X(30), "30")),
    yt: ((Y(0), "0"), (Y(50), "50"), (Y(100), "100"), (Y(150), "150"), (Y(200), "200")),
    w: 3.0, tick: 12, px: 29, xlabel: [经验（年）], ylabel: [编写代码（千行）])
  // 样本：低经验段主要在 20~150，少数 200
  for i in range(180) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.4) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 1.7) * 12345.678)
    let xv = 1 + calc.abs(r1) * 29
    let base = 35 + 92 * calc.pow(1 - calc.exp(-xv / 10), 0.75)
    let yv = base * (0.2 + 1.35 * calc.abs(r2))
    if calc.abs(r1) > 0.93 { yv = 200 }
    mark(X(xv), Y(calc.max(15, calc.min(205, yv))), kind: "plus", r: 7.0, c: brn, w: 2.6)
  }
  // 拟合曲线
  let quad = ()
  let loess = ()
  let expo = ()
  for i in range(41) {
    let t = i / 40 * 31
    quad.push((X(t), Y(calc.min(200, 15 + 12.5 * t - 0.12 * t * t))))
    loess.push((X(t), Y(calc.min(200, 25 + 140 * (1 - calc.exp(-t / 9)) - 0.11 * calc.max(0, t - 15) * t))))
    expo.push((X(t), Y(calc.min(200, 28 + 100 * (1 - calc.exp(-t / 7))))))
  }
  line(smooth(quad, sub: 4), c: redc, w: 3.0)
  line(smooth(loess, sub: 4), c: grn, w: 3.0)
  line(smooth(expo, sub: 4), c: blu, w: 3.0)
  // 图例（右下）
  let leg = ((redc, [二次项]), (grn, [局部加权回归]), (blu, [指数]))
  for (i, (col, lab)) in leg.enumerate() {
    rect(470, 440 + i * 48, 500, 470 + i * 48, fill: col, c: black, w: 2.2)
    txt(514, 455 + i * 48, lab, px: 29, anchor: "west")
  }
})
