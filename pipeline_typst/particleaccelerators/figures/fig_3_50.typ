// 图 3.50  β 函数与色散 D 随能量的变化（双纵轴：黑点、红线、蓝线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.17cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt)
#let W = 256
#let H = 175
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(36, 20), P(210, 142), stroke: 0.5pt, fill: none)
  // 横轴 E [MeV] 0.5..5.5
  for k in range(6) {
    let x = 36 + k * 34.8
    draw.line(P(x, 142), P(x, 137), stroke: 0.4pt)
    draw.content(P(x, 150), anchor: "center", text(4.5pt)[#(0.5 + k)])
  }
  // 左轴 0.85..1.02
  for k in range(6) {
    let y = 142 - k * 24.4
    draw.line(P(36, y), P(41, y), stroke: 0.4pt)
    draw.content(P(32, y), anchor: "east", text(4.5pt)[#(0.85 + k * 0.034)])
  }
  // 右轴 0.15..0.40
  for k in range(6) {
    let y = 142 - k * 24.4
    draw.line(P(210, y), P(205, y), stroke: 0.4pt)
    draw.content(P(214, y), anchor: "west", text(4.5pt)[#(0.15 + k * 0.05)])
  }
  // 黑点水平线（βx）
  for k in range(11) {
    let x = 44 + k * 15
    draw.circle(P(x, 44), radius: 1.0 * u, fill: rgb("#222"), stroke: none)
  }
  // 红线（下降）
  draw.line(P(40, 52), P(200, 134), stroke: (paint: red, thickness: 0.7pt))
  for k in range(7) {
    let t = k / 6
    draw.circle(P(40 + t * 160, 52 + t * 82), radius: 0.9 * u, fill: white, stroke: (paint: red, thickness: 0.5pt))
  }
  // 蓝线（上升）
  draw.line(P(40, 136), P(200, 70), stroke: (paint: blue, thickness: 0.7pt))
  for k in range(7) {
    let t = k / 6
    draw.circle(P(40 + t * 160, 136 - t * 66), radius: 0.9 * u, fill: blue, stroke: none)
  }
  draw.content(P(124, 168), anchor: "center", text(5pt)[$W$ [MeV]])
  // 图例与标题
  draw.content(P(70, 12), anchor: "west", text(4.2pt)[$beta_x$, $beta_y$ ...])
  draw.content(P(140, 12), anchor: "west", text(4.2pt)[$D_x$ ...])
  draw.content(P(60, 30), anchor: "west", text(4pt)[0.85 ...])
})
