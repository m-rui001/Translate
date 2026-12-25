// 图 13.8：滤波器 2×2、步幅 1 的平均池化
#import "../fig_common.typ": *
#let W = 1384
#let H = 254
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
  cgridmat(P, 6, 6, 143, 60, inp, ic, size: 21pt)
  let out = ((4.25, 4, 5.75), (5, 4, 4.5), (4, 4, 4))
  let oc = ((o, b, b), (g, y, y), (g, y, y))
  cgridmat(P, 760, 56, 143, 60, out, oc, size: 21pt, color: rgb("#7f8a94"))
  block-arrow(P, 620, 130, 745, 34, fill: black)
})
