// 图 2.9  “Electron Analog” 参考系：坐标轴 x、y 与旋转轴 x'
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 9cm, height: 6.80cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 188
#let H = 142
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标原点
  draw.circle(P(72, 108), radius: 0.09, fill: black, stroke: none)
  draw.content(P(64, 116), anchor: "center", text(9pt)[$O$])
  draw.line(P(72, 108), P(74, 36), stroke: 0.7pt, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(76, 28), anchor: "center", text(9pt)[$y$])
  // 蓝色倾斜轴
  draw.line(P(72, 108), P(178, 120), stroke: (paint: rgb("#2f5fd0"), thickness: 0.9pt),
    mark: (end: "stealth", fill: rgb("#2f5fd0"), scale: 0.55))
  draw.content(P(180, 128), anchor: "center", text(9pt, fill: rgb("#2f5fd0"))[$x'$])
  // 红色倾斜轴
  draw.line(P(72, 108), P(178, 60), stroke: (paint: rgb("#c0392b"), thickness: 0.9pt),
    mark: (end: "stealth", fill: rgb("#c0392b"), scale: 0.55))
  draw.content(P(182, 54), anchor: "center", text(9pt, fill: rgb("#c0392b"))[$x$])
  // 轴间小角度弧与标注
  draw.line(P(120, 66), P(124, 78), P(126, 90), P(126, 102), P(124, 114), P(120, 122),
    stroke: (paint: black, thickness: 0.4pt, dash: "dotted"))
  draw.content(P(134, 106), anchor: "center", text(8pt)[$psi$])
})
