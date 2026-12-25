// 图 13.15 圆形截面内三个不同观测位置的几何示意（灰色质点与虚线半经）
#set page(width: 14cm, height: 4.36cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 909
#let H = 283
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三个圆
  let centers = (150, 455, 760)
  let cy = 142
  let R = 120
  for i in range(3) {
    draw.circle(P(centers.at(i), cy), radius: R * u, stroke: 1.8pt + ink)
  }
  // 灰色质点（底部）
  for i in range(3) {
    draw.circle(P(centers.at(i), cy + R - 20), radius: 13 * u, fill: luma(140), stroke: none)
  }
  // 左：顶部到底部的竖直虚线
  draw.line(P(centers.at(0), cy - R), P(centers.at(0), cy + R - 25), stroke: 1.4pt + ink, dash: "dashed")
  // 中：顶部到圆心的竖直虚线
  draw.line(P(centers.at(1), cy - R), P(centers.at(1), cy), stroke: 1.4pt + ink, dash: "dashed")
  // 右：左端到圆心的水平虚线
  draw.line(P(centers.at(2) - R, cy), P(centers.at(2), cy), stroke: 1.4pt + ink, dash: "dashed")
})
