// 图 13.16：CNN 中局部滤波器与特征图的说明
#import "../fig_common.typ": *
#let W = 1381
#let H = 958
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左侧特征图（蓝色大板）与右侧多个小特征图
  poly(P, ((80, 80), (300, 80), (360, 20), (140, 20)), fill: rgb("#8fd0e8"), stroke: black, w: 1.4pt, close: true)
  poly(P, ((80, 80), (300, 80), (300, 520), (80, 520)), fill: rgb("#8a9fc0"), stroke: black, w: 1.4pt, close: true)
  poly(P, ((300, 80), (360, 20), (360, 460), (300, 520)), fill: rgb("#a8d8e8"), stroke: black, w: 1.4pt, close: true)
  draw.content(P(190, 300), text(font: sans-font, size: 17pt, "特征"), anchor: "center", padding: 0pt)
  draw.content(P(190, 340), text(font: sans-font, size: 17pt, "图"), anchor: "center", padding: 0pt)
  // 特征图上的局部感受野
  draw.rect(P(120, 250), P(200, 330), fill: none, stroke: rgb("#e03020"), w: 2pt)
  draw.line(P(200, 290), P(520, 290), stroke: (paint: rgb("#e03020"), thickness: 2pt))
  // 右侧小特征图网格
  let cell = 58
  for r in range(3) {
    for c in range(3) {
      let x = 530 + c * cell
      let y = 120 + r * cell
      draw.rect(P(x, y), P(x + cell, y + cell), fill: rgb("#bdd7ee"), stroke: (paint: rgb("#5a7ab0"), thickness: 1pt))
    }
  }
  draw.content(P(620, 320), text(font: sans-font, size: 17pt, "滤波器"), anchor: "center", padding: 0pt)
  // 下方文字
  draw.content(P(690, 480), text(font: sans-font, size: 16pt, "局部滤波器"), anchor: "center", padding: 0pt)
  draw.content(P(690, 760), text(font: sans-font, size: 16pt, "卷积"), anchor: "center", padding: 0pt)
  // 输出特征图（绿色板）
  poly(P, ((780, 560), (1000, 560), (1060, 500), (840, 500)), fill: rgb("#7fe06a"), stroke: black, w: 1.4pt, close: true)
  poly(P, ((780, 560), (1000, 560), (1000, 900), (780, 900)), fill: rgb("#5ac83a"), stroke: black, w: 1.4pt, close: true)
  poly(P, ((1000, 560), (1060, 500), (1060, 840), (1000, 900)), fill: rgb("#8fe87a"), stroke: black, w: 1.4pt, close: true)
  block-arrow(P, 650, 800, 770, 40, fill: black)
})
