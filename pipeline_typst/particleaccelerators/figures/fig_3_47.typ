// 图 3.47  能量 E [MeV] 随半径 R [m] 的线性变化（斜率向下的直线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 7.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 284
#let H = 166
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let purple = rgb("#5a3fa8")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(36, 16), P(268, 130), stroke: 0.5pt, fill: none)
  // 横轴 R [m] 1..8
  for k in range(8) {
    let x = 36 + k * 33
    draw.line(P(x, 130), P(x, 125), stroke: 0.4pt)
    draw.content(P(x, 140), anchor: "center", text(5pt)[#(k + 1)])
  }
  // 纵轴 E [MeV] 400..560
  for k in range(9) {
    let y = 130 - k * 14
    draw.line(P(36, y), P(41, y), stroke: 0.4pt)
    draw.content(P(32, y), anchor: "east", text(4.5pt)[#(400 + k * 20)])
  }
  draw.content(P(150, 160), anchor: "center", text(6pt)[$R$ [m]])
  draw.content(P(14, 72), anchor: "center", text(6pt, rotate(-90deg)[$E$ / MeV]))
  draw.line(P(44, 32), P(264, 122), stroke: (paint: purple, thickness: 0.8pt))
})
