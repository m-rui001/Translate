// =====================================================================
// 图 15.1 —— 七个字母（d e h l o r w）的出现频次（柱状图）
// 原图：figures/15.1.png（760×893）
// 灰色柱：高度分别为 1,1,1,3,2,1,1。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 760
#let H = 893
#let wcm = 10.5
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let gry = rgb("#c0c0c0")
  let x0 = 150
  let x1 = 720
  let yb = 760
  let yt = 40
  let Y(v) = yb - v / 3.2 * (yb - yt)
  let letters = ("d", "e", "h", "l", "o", "r", "w")
  let vals = (1, 1, 1, 3, 2, 1, 1)
  axes(x0, yb, x1, yt,
    xt: range(7).map(i => (x0 + (i + 0.5) * (x1 - x0) / 7, letters.at(i))),
    yt: ((Y(0), "0.0"), (Y(0.5), "0.5"), (Y(1.0), "1.0"), (Y(2.0), "2.0"), (Y(2.5), "2.5"), (Y(3.0), "3.0")),
    w: 3.0, tick: 12, px: 30, xlabel: [字母], ylabel: [频次])
  for i in range(7) {
    let cx = x0 + (i + 0.5) * (x1 - x0) / 7
    rect(cx - 36, Y(vals.at(i)), cx + 36, Y(0), fill: gry, c: ink, w: 3.0)
  }
})
