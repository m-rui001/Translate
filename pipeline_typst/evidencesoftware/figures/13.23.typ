// =====================================================================
// 图 13.23 —— 性能差异百分比随添加到环境的字符数的变化
// 原图：figures/13.23.png（727×755）
// 红色 + 为观测点（含灰色误差棒），整体呈上升趋势。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 727
#let H = 755
#let wcm = 12.6
#let K = kit(W, H, wcm)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let redc = rgb("#e01010")
  let x0 = 130
  let x1 = 660
  let yb = 650
  let yt = 30
  let X(v) = x0 + v / 105 * (x1 - x0)
  let Y(v) = yb - (v + 1) / 6.2 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0"), (X(20), "20"), (X(40), "40"), (X(60), "60"), (X(80), "80"), (X(100), "100")),
    yt: ((Y(-1), "-1"), (Y(0), "0"), (Y(1), "1"), (Y(2), "2"), (Y(3), "3"), (Y(4), "4"), (Y(5), "5")),
    w: 3.0, tick: 12, px: 29, xlabel: [添加到环境的字符], ylabel: [性能差异百分比])
  // 观测点：随字符增加而上升，加噪声；带灰色竖向误差棒
  for i in range(70) {
    let r1 = calc.fract(calc.sin(i * 12.9898 + 0.9) * 43758.5453)
    let r2 = calc.fract(calc.sin(i * 78.233 + 2.4) * 12345.678)
    let xv = 2 + calc.abs(r1) * 98
    let base = -0.5 + 0.016 * xv + 0.9 * calc.exp(-calc.pow((xv - 55) / 12, 2)) * 2.0
    let yv = base + 0.7 * (calc.abs(r2) - 0.5) * 2
    let err = 0.15 + 0.1 * calc.abs(r1)
    draw.line(P(X(xv), Y(yv - err)), P(X(xv), Y(yv + err)), stroke: st(c: rgb("#808080"), w: 1.8))
    mark(X(xv), Y(yv), kind: "plus", r: 7.5, c: redc, w: 2.8)
  }
})
