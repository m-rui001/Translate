// 图 9.3：两种资源约束线 R₂(c₁) 与 R₁(c₂) 及其交点 (1/3, 1/3)
#set page(width: 8.23cm, height: 6.61cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 989
#let H = 795
#let u = 8.23 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(130, 26), P(130, 674), stroke: 1.0pt + ink)
  draw.line(P(130, 674), P(968, 674), stroke: 1.0pt + ink)
  // 横轴刻度 1/3 与 1
  for x in (130, 409, 968) { draw.line(P(x, 674), P(x, 660), stroke: 1.0pt + ink) }

  // ---- 两条约束线 ----
  // R₂(c₁)：从 (0, 0.5) 降到 (1, 0)
  draw.line(P(130, 352), P(968, 674), stroke: 1.1pt + ink)
  // R₁(c₂)：从 (0, 1) 降到 (0.5, 0)，虚线
  draw.line(P(130, 26), P(546, 674), stroke: (paint: ink, thickness: 1.05pt, dash: (3.2pt, 2.0pt)))

  // 交点实心圆点
  draw.circle(P(407, 458), radius: 9 * u, fill: ink, stroke: none)

  // ---- 坐标轴标注 ----
  draw.content(P(113, 27), anchor: "east", text(size: 10.5pt, fill: ink)[1])
  draw.content(P(114, 460), anchor: "east", text(size: 10.5pt, fill: ink)[1/3])
  draw.content(P(114, 674), anchor: "east", text(size: 10.5pt, fill: ink)[0])
  draw.content(P(130, 698), anchor: "center", text(size: 10.5pt, fill: ink)[0])
  draw.content(P(410, 702), anchor: "center", text(size: 10.5pt, fill: ink)[1/3])
  draw.content(P(963, 702), anchor: "center", text(size: 10.5pt, fill: ink)[1])
  draw.content(P(548, 764), anchor: "center", text(size: 11pt, fill: ink)[$c_1$])
  draw.content(P(33, 351), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[$c_2$]))

  // ---- 右上角图例 ----
  draw.line(P(757, 71), P(826, 71), stroke: 1.1pt + ink)
  draw.content(P(850, 73), anchor: "west", text(size: 10.5pt, fill: ink)[$R_2 (c_1)$])
  draw.line(P(759, 123), P(817, 123), stroke: (paint: ink, thickness: 1.05pt, dash: (3.2pt, 2.0pt)))
  draw.content(P(850, 123), anchor: "west", text(size: 10.5pt, fill: ink)[$R_1 (c_2)$])
})
