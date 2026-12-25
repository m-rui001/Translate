// 图 3.17  扇形磁极间的坐标 (R, θ, Z) 与磁场 Bz、点 m
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 10cm, height: 6.02cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let W = 142
#let H = 152
#let u = 10 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 扇形边界（两条径向线 + 弧）
  draw.line(P(66, 140), P(14, 20), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(66, 140), P(132, 44), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(14, 20), P(52, 10), P(100, 16), P(132, 44), stroke: (paint: black, thickness: 0.6pt))
  // 弧与扇形（顶部曲线）
  draw.line(P(40, 26), P(66, 20), P(94, 24), P(116, 38), stroke: (paint: black, thickness: 0.5pt))
  draw.content(P(112, 18), anchor: "center", text(9pt)[$M$])
  draw.content(P(50, 140), anchor: "center", text(9pt)[$theta = 0$])
  // Z 轴（左上）
  draw.line(P(58, 140), P(52, 10), stroke: (paint: black, thickness: 0.8pt),
    mark: (end: "stealth", fill: black, scale: 0.5))
  draw.content(P(48, 8), anchor: "center", text(9pt)[$Z$])
  // 点 m 与 Bz 箭头（蓝）
  draw.circle(P(92, 34), radius: 1 * u, fill: black, stroke: none)
  draw.content(P(100, 40), anchor: "west", text(8pt)[$m$])
  draw.line(P(92, 34), P(92, 74), stroke: (paint: blue, thickness: 1.1pt),
    mark: (end: "stealth", fill: blue, scale: 0.5))
  draw.content(P(82, 62), anchor: "east", text(8pt, fill: blue)[$B_z$])
  // R 与 θ 标注
  draw.line(P(66, 140), P(92, 34), stroke: (paint: black, thickness: 0.4pt, dash: "dotted"))
  draw.content(P(68, 104), anchor: "east", text(9pt)[$R$])
  draw.line(P(66, 140), P(96, 128), stroke: 0.4pt)
  draw.content(P(88, 130), anchor: "center", text(8pt)[$theta$])
})
