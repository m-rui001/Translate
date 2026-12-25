// 图 3.26  T_RF 与 R 随磁场（双纵轴）的对比：蓝线（R）与红线（T_RF）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.63cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 256
#let H = 184
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let red = rgb("#c0392b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(40, 24), P(204, 152), stroke: 0.5pt, fill: none)
  // 左轴 R [cm] 20..70
  for k in range(6) {
    let y = 152 - k * 24
    draw.line(P(40, y), P(45, y), stroke: 0.4pt)
    draw.content(P(36, y), anchor: "east", text(4.5pt)[#(20 + k * 10)])
  }
  // 右轴 T_RF [ns]
  for k in range(6) {
    let y = 152 - k * 24
    draw.line(P(204, y), P(199, y), stroke: 0.4pt)
    draw.content(P(208, y), anchor: "west", text(4.5pt)[#(7.58 + k * 0.02)])
  }
  // 横轴 B [T] 20..80
  for k in range(7) {
    let x = 40 + k * 27.3
    draw.line(P(x, 152), P(x, 147), stroke: 0.4pt)
    draw.content(P(x, 160), anchor: "center", text(4.5pt)[#(20 + k * 10)])
  }
  draw.content(P(122, 176), anchor: "center", text(5pt)[$B$ [T]])
  draw.content(P(16, 88), anchor: "center", text(5pt, rotate(-90deg)[$R$ [cm]]))
  draw.content(P(232, 88), anchor: "center", text(5pt, rotate(-90deg)[$T_("RF")$ [ns]]))
  // 蓝色下降线（R 随 B 增大略降）
  draw.line(P(48, 46), P(198, 142), stroke: (paint: blue, thickness: 0.8pt))
  for k in range(10) {
    let t = k / 9
    draw.circle(P(48 + t * 150, 46 + t * 96), radius: 0.9 * u, fill: white, stroke: (paint: blue, thickness: 0.5pt))
  }
  // 红色上升线（T_RF 随 B 增大下降/上升）
  draw.line(P(48, 64), P(198, 136), stroke: (paint: red, thickness: 0.8pt))
  for k in range(10) {
    let t = k / 9
    draw.circle(P(48 + t * 150, 64 + t * 72), radius: 0.9 * u, fill: white, stroke: (paint: red, thickness: 0.5pt))
  }
  draw.content(P(150, 36), anchor: "center", text(4.5pt)[$R(B)$])
  draw.content(P(120, 120), anchor: "center", text(4.5pt)[$T_("RF") (B)$])
})
