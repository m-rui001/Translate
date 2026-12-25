// =====================================================================
// 图 13.30 —— 七种处理器在不同优化级别下的时钟时间（秒）
// 原图：figures/13.30.png（751×736）
// 横轴 -O0、-O1、-Os、-O2、-O3；彩色折线带 + 点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 751
#let H = 736
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cols = (rgb("#e01010"), rgb("#d8d010"), rgb("#40e010"), rgb("#10b010"), rgb("#10d8e8"), rgb("#1020e0"), rgb("#d010d0"))
  let names = ("1.6GHz Nano X2", "600MHz ARM", "3.2GHz P4", "3.4GHz i7", "3.3GHz i5", "1.6GHz P4", "1.6GHz P4")
  let levels = ("-O0", "-O1", "-Os", "-O2", "-O3")
  let x0 = 160
  let x1 = 720
  let yb = 640
  let yt = 30
  let X(k) = x0 + (k + 0.3) / 5.0 * (x1 - x0)
  let Y(v) = yb - v / 440 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: range(5).map(k => (X(k), levels.at(k))),
    yt: ((Y(50), "50"), (Y(100), "100"), (Y(150), "150"), (Y(200), "200"), (Y(250), "250"), (Y(300), "300"), (Y(350), "350"), (Y(400), "400")),
    w: 3.0, tick: 12, px: 29, xlabel: [优化级别], ylabel: [时钟时间（秒）])
  let data = (
    (420, 198, 198, 198, 198),
    (200, 130, 120, 117, 115),
    (290, 135, 133, 127, 122),
    (182, 112, 108, 110, 108),
    (160, 82, 80, 79, 78),
    (156, 102, 99, 100, 99),
    (174, 110, 105, 100, 95),
  )
  for c in range(7) {
    let ys = data.at(c)
    let pts = ()
    for k in range(5) { pts.push((X(k), Y(ys.at(k)))) }
    line(pts, c: cols.at(c), w: 2.8)
    for (k, p) in pts.enumerate() { mark(p.at(0), p.at(1), kind: "plus", r: 7.5, c: cols.at(c), w: 2.8) }
  }
  // 图例（右上）
  for c in range(7) {
    rect(380, 50 + c * 30, 410, 74 + c * 30, fill: cols.at(c), c: black, w: 1.8)
    txt(420, 62 + c * 30, names.at(c), px: 24, anchor: "west")
  }
})
