// 图 13.10：滤波器 3×3、步幅 1 的最大池化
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
  let inp = ((5, 5, 4, 3, 2), (2, 2, 3, 5, 3), (5, 3, 4, 4, 5), (4, 2, 2, 4, 4), (4, 2, 2, 2, 3))
  let ic = ((o, o, o, b, b), (o, o, o, b, b), (o, o, o, b, b), (g, g, g, y, y), (g, g, g, y, y))
  cgridmat(P, 6, 4, 104, 50, inp, ic, size: 17pt)
  let out = ((5, 5, 5), (5, 5, 5), (5, 4, 5))
  let oc = ((o, b, b), (g, y, y), (g, y, y))
  cgridmat(P, 1000, 50, 104, 50, out, oc, size: 17pt, color: rgb("#7f8a94"))
  block-arrow(P, 590, 125, 985, 34, fill: black)
})
