// =====================================================================
// 图 14.6 —— 运行时间直方图：2 位有效数字（上）与 6 位有效数字（下）
// 原图：figures/14.6.png（761×1486）
// 横轴：运行时间（秒）0.5~1.0；纵轴：出现数量 0~1000。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 761
#let H = 1486
#let wcm = 11.6
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(27), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#901820")
  let x0 = 150
  let x1 = 720
  let X(v) = x0 + (v - 0.5) / 0.5 * (x1 - x0)
  let panels = ((40, 640, [2 位有效数字]), (800, 1400, [6 位有效数字]))
  for pi in range(2) {
    let (yt, yb, title) = panels.at(pi)
    let Y(v) = yb - v / 1050 * (yb - yt)
    axes(x0, yb, x1, yt,
      xt: ((X(0.5), "0.5"), (X(0.6), "0.6"), (X(0.7), "0.7"), (X(0.8), "0.8"), (X(0.9), "0.9"), (X(1.0), "1.0")),
      yt: ((Y(0), "0"), (Y(200), "200"), (Y(400), "400"), (Y(600), "600"), (Y(800), "800"), (Y(1000), "1000")),
      w: 2.8, tick: 10, px: 26, xlabel: [运行时间（秒）], ylabel: [出现数量])
    txt((x0 + x1) / 2, yt + 30, title, px: 28)
    // 约 60 根细柱，高度随运行时间指数下降
    for i in range(60) {
      let seg = if pi == 0 { 0.5 + calc.floor(i / 8) * 0.01 } else { 0.5 + calc.floor(i / 8) * 0.01 }
      let bx = x0 + 12 + i * 9.2
      let r = calc.fract(calc.sin((i + pi * 70) * 12.9898 + 0.5) * 43758.5453)
      let base = 1010 * calc.exp(-(i / 60) * 2.6) * (0.75 + 0.45 * calc.abs(r))
      rect(bx, Y(base), bx + 6.5, Y(0), fill: brn, c: rgb(0, 0, 0, 0), w: 0.4)
    }
  }
})
