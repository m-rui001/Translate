// 图 3.0  早期回旋加速器实物、磁轭与对称平面示意（组合图，简化矢量重绘）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 5.21cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 4.2pt)
#let W = 327
#let H = 142
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let gray = rgb("#9aa0a6")
#let blue = rgb("#3b6fc4")
#let red = rgb("#c0392b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左：早期回旋加速器整体照片（灰度示意）
  draw.rect(P(4, 18), P(150, 138), fill: rgb("#e8e8e8"), stroke: (paint: rgb("#bbb"), thickness: 0.4pt))
  draw.circle(P(76, 84), radius: 34 * u, fill: rgb("#c4c4c4"), stroke: (paint: gray, thickness: 0.5pt))
  draw.circle(P(76, 84), radius: 22 * u, fill: rgb("#b0b0b0"), stroke: (paint: gray, thickness: 0.5pt))
  draw.line(P(42, 84), P(110, 84), stroke: (paint: rgb("#888"), thickness: 0.5pt))
  draw.rect(P(58, 44), P(94, 60), fill: rgb("#d8d8d8"), stroke: 0.4pt)
  draw.rect(P(10, 126), P(146, 136), fill: rgb("#cfcfcf"), stroke: 0.3pt)
  // 中上：磁轭（蓝色）与极面（红色轮廓）
  draw.line(P(160, 34), P(160, 120), P(206, 120), P(206, 34),
    stroke: (paint: blue, thickness: 1.1pt))
  draw.line(P(160, 34), P(206, 34), stroke: (paint: blue, thickness: 1.1pt))
  draw.line(P(170, 50), P(170, 100), P(196, 100), P(196, 50),
    stroke: (paint: red, thickness: 0.6pt, dash: "dashed"))
  draw.content(P(183, 14), anchor: "center", text(4.5pt)[磁轭])
  // 右上：偏转极面与束流轨道示意
  draw.rect(P(220, 14), P(322, 128), stroke: (paint: rgb("#bbb"), thickness: 0.4pt), fill: rgb("#fafafa"))
  draw.line(P(232, 92), P(300, 92), stroke: (paint: blue, thickness: 0.8pt))
  draw.line(P(240, 84), P(292, 84), stroke: (paint: blue, thickness: 0.5pt))
  draw.circle(P(266, 96), radius: 0.25, fill: black, stroke: none)
  // 右下：两幅照片（灰度小图）
  draw.rect(P(160, 126), P(322, 142), fill: rgb("#dcdcdc"), stroke: 0.3pt)
  for k in range(4) {
    draw.rect(P(170 + k * 38, 130), P(196 + k * 38, 140), fill: rgb("#b8b8b8"), stroke: 0.2pt)
  }
})
