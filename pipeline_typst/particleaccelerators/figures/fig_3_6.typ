// 图 3.6  三维坐标系、水平轨道（红椭圆）、磁场 B 与速度 v、角度 α
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 8.60cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let W = 141
#let H = 125
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 原点与坐标轴
  draw.circle(P(68, 52), radius: 0.8 * u, fill: black, stroke: none)
  draw.content(P(62, 60), anchor: "center", text(8pt)[$O$])
  draw.line(P(68, 52), P(68, 10), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(72, 8), anchor: "center", text(8pt)[$y$])
  draw.line(P(68, 52), P(30, 30), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(22, 26), anchor: "center", text(8pt)[$X$])
  draw.line(P(68, 52), P(102, 26), stroke: 0.6pt, mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(108, 22), anchor: "center", text(8pt)[$z$])
  // 水平参考面内的椭圆轨道（红）
  draw.line(P(14, 86), P(34, 62), P(60, 52), P(88, 56), P(110, 74), P(120, 98),
    P(106, 118), P(80, 128), P(50, 124), P(26, 108), P(14, 86),
    stroke: (paint: red, thickness: 0.8pt))
  // 辅助坐标 Xc、Zc、C
  draw.line(P(68, 52), P(32, 78), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  draw.line(P(32, 78), P(52, 96), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  draw.line(P(68, 52), P(52, 96), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  draw.content(P(44, 108), anchor: "center", text(8pt)[$C$])
  draw.content(P(44, 86), anchor: "center", text(7pt)[$Z_c$])
  draw.content(P(84, 112), anchor: "center", text(7pt)[$X_c$])
  // 速度 v 与 α 角
  draw.line(P(68, 52), P(110, 44), stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(114, 48), anchor: "west", text(8pt)[$bold("v")$])
  draw.line(P(68, 52), P(92, 48), stroke: 0.5pt)
  draw.content(P(86, 42), anchor: "center", text(7pt)[$alpha$])
  // 磁场 B（蓝色向上箭头）
  draw.line(P(130, 70), P(130, 22), stroke: (paint: blue, thickness: 1.2pt),
    mark: (end: "stealth", fill: blue, scale: 0.55))
  draw.content(P(136, 30), anchor: "west", text(9pt, fill: blue)[$bold("B")$])
})
