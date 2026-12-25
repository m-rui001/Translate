// 图 13.7：滤波器 2×2、步幅 2 的最大池化
#import "../fig_common.typ": *
#let W = 1384
#let H = 267
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#f8cbad")
  let b = rgb("#bdd7ee")
  let g = rgb("#c6e0b4")
  let y = rgb("#ffd966")
  let inp = ((3, 3, 4, 6), (7, 4, 5, 8), (5, 4, 3, 2), (3, 4, 5, 6))
  let ic = ((o, o, b, b), (o, o, b, b), (g, g, y, y), (g, g, y, y))
  cgridmat(P, 6, 8, 143, 60, inp, ic, size: 21pt)
  let out = ((7, 8), (5, 6))
  let oc = ((o, b), (g, y))
  cgridmat(P, 1040, 54, 143, 60, out, oc, size: 21pt, color: rgb("#7f8a94"))
  block-arrow(P, 620, 135, 1020, 34, fill: black)
})
