// 图 5.14  Zgoubi 输出：磁场缩放因子（Field has been * by scaling factor）
// 原图为单行等宽终端文本（1056×40）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 0.51cm, margin: 0pt)
#let W = 1056
#let H = 40
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(8, 12), anchor: "north-west",
    text(font: ("Courier New", "Consolas"), size: 8pt,
      raw("磁场 has been * 由 scaling 因子 788.32335697")))
})
