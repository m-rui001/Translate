// 图 12.1　经典知识模型与现代知识模型
// 横轴为知识广度、纵轴为知识深度；左侧为 T 型（单一领域专长）研究者，右侧为 π 型（领域专长 + 统计/计算）研究者。
#set page(width: 15cm, height: 15cm * 421 / 835, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 835
#let H = 421
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部横向"知识广度"箭头与右侧纵向"知识深度"箭头
  draw.line(P(20, 45), P(408, 45), stroke: 1.8pt + luma(40), mark: (end: "stealth"))
  draw.line(P(408, 45), P(815, 45), stroke: 1.8pt + luma(40), mark: (end: "stealth"))
  draw.content(P(415, 26), text(size: 10pt, weight: "bold", fill: luma(35))[Breadth of Knowledge])
  draw.line(P(410, 68), P(410, 388), stroke: 1.8pt + luma(40), mark: (end: "stealth"))
  draw.content(P(390, 225), rotate(-90deg, reflow: true, text(size: 10pt, weight: "bold", fill: luma(35))[Depth of Knowledge]))

  // 左侧：T 型
  draw.content(P(195, 92), text(size: 11pt, weight: "bold", fill: luma(20))[Classic researcher:])
  draw.content(P(195, 112), text(size: 11pt, style: "italic", fill: luma(20))[T-shaped])
  // 黑色 T 字：横梁与竖干
  draw.rect(P(90, 135), P(290, 168), fill: luma(10), stroke: none)
  draw.rect(P(168, 168), P(214, 385), fill: luma(10), stroke: none)
  draw.content(P(191, 280), rotate(90deg, reflow: true, text(size: 10pt, fill: white)[Domain Specialty]))

  // 右侧：π 型
  draw.content(P(610, 92), text(size: 11pt, weight: "bold", fill: luma(20))[Modern researcher:])
  draw.content(P(610, 112), text(size: 11pt, style: "italic", fill: luma(20))[Pi-shaped])
  // 黑色 π 字：顶部横梁 + 两条竖腿
  draw.rect(P(490, 135), P(760, 168), fill: luma(10), stroke: none)
  draw.rect(P(520, 168), P(566, 348), fill: luma(10), stroke: none)
  draw.rect(P(660, 168), P(706, 352), fill: luma(10), stroke: none)
  // 弯曲的右腿底端示意（覆盖为竖直即可）
  draw.content(P(543, 250), rotate(90deg, reflow: true, text(size: 9.6pt, fill: white)[Domain Specialty]))
  draw.content(P(683, 258), rotate(90deg, reflow: true, text(size: 9.6pt, fill: white)[Stats/Computing]))
})
