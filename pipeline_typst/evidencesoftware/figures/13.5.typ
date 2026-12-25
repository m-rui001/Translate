// =====================================================================
// 图 13.5 —— 十进制与十六进制表示的整型字面量（数值 vs 整型字面量数）
// 原图：figures/13.5.png（753×751）
// 红 +：十进制；青 +：十六进制；双对数坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 753
#let H = 751
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#e01010")
  let cyan = rgb("#10d8e0")
  let x0 = 140
  let x1 = 720
  let yb = 640
  let yt = 30
  let X(v) = x0 + (calc.log(v, base: 10) - 0.1) / 3.4 * (x1 - x0)
  let Y(v) = yb - (calc.log(v, base: 10) - 1) / 4.3 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(1), "1"), (X(5), "5"), (X(10), "10"), (X(50), "50"), (X(500), "500")),
    yt: ((Y(1e1), "1e+01"), (Y(1e2), "1e+02"), (Y(1e3), "1e+03"), (Y(1e4), "1e+04"), (Y(1e5), "1e+05")),
    w: 3.0, tick: 12, px: 29, xlabel: [数值], ylabel: [整型字面量])
  // 散点：随数值增大而下降，数值 > 300 后出现分支带
  for i in range(260) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.7) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 2.2) * 12345.678)
    let xv = calc.pow(10, 0.15 + 2.8 * calc.abs(r1))
    let logy = 5.0 - 0.55 * calc.log(xv + 1, base: 10) + 0.25 * (calc.abs(r2) - 0.5)
    if xv > 250 { logy = logy - 1.1 + 0.9 * calc.abs(r2) }
    let yv = calc.pow(10, calc.max(1.0, calc.min(5.3, logy)))
    mark(X(xv), Y(yv), kind: "plus", r: 8, c: if i < 130 { redc } else { cyan }, w: 2.6)
  }
  // 图例
  rect(490, 60, 520, 84, fill: redc, c: black, w: 2.2); txt(532, 72, [十进制], px: 30, anchor: "west")
  rect(490, 108, 520, 132, fill: cyan, c: black, w: 2.2); txt(532, 120, [十六进制], px: 30, anchor: "west")
})
