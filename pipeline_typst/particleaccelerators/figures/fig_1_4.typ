// 图 1.4  位置向量 R 与归一化速度向量 u = v / v，从 M0 到 M1 的位移 Delta s
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 7.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 213
#let H = 135
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 轨迹曲线
  draw.line(P(28, 96), P(60, 70), P(96, 48), P(138, 32), P(176, 24),
    stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  // 原点 O
  draw.circle(P(28, 96), radius: 0.09, fill: black, stroke: none)
  draw.content(P(18, 102), anchor: "center", text(9pt)[$O$])
  // 坐标轴
  draw.line(P(28, 96), P(28, 48), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(26, 40), anchor: "center", text(9pt)[$Z$])
  draw.line(P(28, 96), P(72, 96), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(78, 96), anchor: "center", text(9pt)[$X$])
  draw.line(P(28, 96), P(56, 80), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(60, 82), anchor: "center", text(9pt)[$Y$])
  // 位置向量 R 指向轨迹上的 M0
  draw.line(P(28, 96), P(118, 54), stroke: 0.8pt, mark: (end: "stealth", fill: black, scale: 0.6))
  draw.content(P(82, 66), anchor: "center", text(10pt)[$bold("R")$])
  // M0 点与速度方向 u（沿切向）
  draw.circle(P(118, 54), radius: 0.1, fill: black, stroke: none)
  draw.content(P(122, 44), anchor: "center", text(9pt)[$M_0$])
  draw.line(P(118, 54), P(176, 36), stroke: 0.8pt, mark: (end: "stealth", fill: black, scale: 0.6))
  draw.content(P(166, 44), anchor: "center", text(10pt)[$bold("u")$])
  // M1 点
  draw.circle(P(176, 24), radius: 0.09, fill: black, stroke: none)
  draw.content(P(186, 20), anchor: "center", text(9pt)[$M_1$])
  // Delta s 标注
  draw.content(P(150, 24), anchor: "center", text(9pt)[$Delta s$])
})
