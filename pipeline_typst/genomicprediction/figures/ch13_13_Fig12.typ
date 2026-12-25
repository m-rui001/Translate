// 图 13.12：卷积层（卷积 + ReLU + 池化）降低输入维度的示意
#import "../fig_common.typ": *
#let W = 1381
#let H = 273
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let box(x, w, lines, fill: rgb("#e8eef7")) = {
    rrect(P, x, 28, x + w, 210, fill: fill, stroke: rgb("#5a7ab0"), w: 1.4pt, r: 0.1)
    ctext-lines(P, x + w / 2, 108, lines, size: 15pt, lh: 30, font: ("Arial",))
  }
  box(10, 225, ("输入", "一维张量"))
  box(295, 245, ("卷积", "操作"))
  box(600, 150, ("ReLU",))
  box(810, 170, ("池化",))
  box(1040, 330, ("降维后的", "一维张量"))
  for (x1, x2) in ((235, 293), (540, 598), (750, 808), (980, 1038)) {
    arrow(P, x1, 118, x2, 118, w: 2pt, size: 8pt)
  }
})
