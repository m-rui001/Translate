// 图 4.19  双纵轴图：转弯数/传输率随半径 R 的变化（黑、红散点、蓝）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 6.98cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.8pt)
#let W = 256
#let H = 162
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(34, 14), P(210, 134), stroke: 0.5pt, fill: none)
  // 横轴 R 0.1..0.7
  for k in range(7) {
    let x = 34 + k * 29.3
    draw.line(P(x, 134), P(x, 129), stroke: 0.4pt)
    draw.content(P(x, 142), anchor: "center", text(4.2pt)[#(0.1 + k * 0.1)])
  }
  // 左轴对数 1e-12..1e1
  for k in range(7) {
    let y = 134 - k * 20
    draw.line(P(34, y), P(39, y), stroke: 0.4pt)
    draw.content(P(30, y), anchor: "east", text(3.8pt)[#(("1e-12","1e-10","1e-8","1e-6","1e-4","1e-2","1e0").at(k))])
  }
  // 右轴 0.18..0.192
  for k in range(4) {
    let y = 134 - k * 36
    draw.line(P(210, y), P(205, y), stroke: 0.4pt)
    draw.content(P(214, y), anchor: "west", text(3.8pt)[#(0.18 + k * 0.004)])
  }
  draw.content(P(122, 156), anchor: "center", text(5pt)[$R$ [m]])
  // 黑点上升
  for k in range(10) {
    let t = k / 9
    draw.circle(P(40 + t * 160, 120 - t * 60), radius: 0.8 * u, fill: rgb("#222"), stroke: none)
  }
  // 蓝线上升
  draw.line(P(40, 104), P(200, 34), stroke: (paint: blue, thickness: 0.5pt))
  // 红线下降
  draw.line(P(40, 52), P(200, 62), stroke: (paint: red, thickness: 0.5pt))
  for k in range(10) {
    let t = k / 9
    draw.circle(P(40 + t * 160, 52 + t * 10), radius: 0.8 * u, fill: red, stroke: none)
  }
  // 图例
  draw.content(P(150, 60), anchor: "west", text(3.8pt)[$T_("RF")$])
  draw.content(P(150, 74), anchor: "west", text(3.8pt)[$T_("rev")$])
  draw.content(P(168, 88), anchor: "west", text(3.8pt)[0.192])
})
