// =====================================================================
// 图 12.4 —— 置信度与支持度散点（规则挖掘）
// 原图：figures/12.4.png（762×1080，裁去上方留白，保留散点图）
// 不同颜色 + 表示规则阶数（2~5 阶）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 762
#let H = 850
#let oy = 230
#let wcm = 13.3
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, rect, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let x0 = 150
  let x1 = 730
  let yb = 760
  let yt = 40
  let X(v) = x0 + v / 0.00042 * (x1 - x0)
  let Y(v) = yb - v * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0.0000"), (X(0.0001), "0.0001"), (X(0.0002), "0.0002"), (X(0.0003), "0.0003"), (X(0.0004), "0.0004")),
    yt: ((Y(0.0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 3.0, tick: 12, px: 29, xlabel: [支持], ylabel: [置信度])
  // 各阶规则点
  let cols = (rgb("#e01818"), rgb("#18c818"), rgb("#18c8c8"), rgb("#b018d8"), rgb("#f0a000"))
  let pts = ((0.00015, 1.0, 0), (0.00015, 0.4, 0), (0.00029, 0.67, 1), (0.00030, 0.33, 2), (0.00035, 0.5, 3), (0.00017, 0.6, 4), (0.00032, 0.8, 4))
  for (sx, cy, ci) in pts {
    mark(X(sx), Y(cy), kind: "circle", r: 9, c: cols.at(ci), w: 3.0, fill: cols.at(ci))
  }
  // 图例（右下）
  rect(430, 560, 720, 730, fill: white, c: rgb("#b0b0b0"), w: 2.0)
  let names = ("5 阶", "4 阶", "3 阶", "2 阶", "1 阶")
  for i in range(5) {
    mark(460, 585 + i * 30, kind: "circle", r: 8, c: cols.at(i), w: 3.0, fill: cols.at(i))
    txt(486, 585 + i * 30, names.at(i), px: 25, anchor: "west")
  }
})
