// 图 10.8 声学系统的机–电类比方框图：声源 S、声质量 M、声阻 R 闭环
#set page(width: 10.5cm, height: 4.86cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 408
#let H = 189
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#let arr(a, b) = draw.line(a, b, stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // S 方框（左上）
  draw.rect(P(40, 25), P(105, 80), fill: white, stroke: 1.2pt + ink)
  draw.content(P(72, 52), anchor: "center", text(size: 12pt, style: "italic")[S])
  // M 方框（左下）
  draw.rect(P(40, 115), P(105, 170), fill: white, stroke: 1.2pt + ink)
  draw.content(P(72, 142), anchor: "center", text(size: 12pt, style: "italic")[M])
  // R 方框（右侧）
  draw.rect(P(300, 70), P(365, 125), fill: white, stroke: 1.2pt + ink)
  draw.content(P(332, 97), anchor: "center", text(size: 12pt, style: "italic")[R])
  // 闭环连线：S 左→M 左（向下箭头），M 右→R 下（向右），R 上→S 右（向左上）
  draw.line(P(25, 52), P(25, 142), stroke: 1.2pt + ink)
  arr(P(25, 82), P(25, 115))
  draw.line(P(25, 142), P(40, 142), stroke: 1.2pt + ink)
  draw.line(P(105, 142), P(240, 142), stroke: 1.2pt + ink)
  arr(P(240, 142), P(300, 97))
  draw.line(P(365, 97), P(385, 97), stroke: 1.2pt + ink)
  draw.line(P(385, 97), P(385, 12), stroke: 1.2pt + ink)
  draw.line(P(385, 12), P(72, 12), stroke: 1.2pt + ink)
  arr(P(120, 12), P(72, 12))
  draw.line(P(72, 12), P(72, 25), stroke: 1.2pt + ink)
})
