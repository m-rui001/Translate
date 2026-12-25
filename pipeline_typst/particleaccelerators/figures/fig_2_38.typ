// 图 2.38  阶跃型响应曲线（S 形过渡，纵轴 0–0.5）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 8.67cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 212
#let H = 167
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(36, 14), P(196, 132), stroke: (paint: black, thickness: 0.5pt), fill: none)
  // 纵轴 0..0.5
  for k in range(6) {
    let y = 132 - k * 23.6
    draw.line(P(36, y), P(41, y), stroke: 0.4pt)
    draw.content(P(32, y), anchor: "east", text(4.5pt)[#(k * 0.1)])
  }
  // 横轴 0..6
  for k in range(7) {
    let x = 36 + k * 26.7
    draw.line(P(x, 132), P(x, 127), stroke: 0.4pt)
    draw.content(P(x, 140), anchor: "center", text(4.5pt)[#k])
  }
  draw.content(P(116, 156), anchor: "center", text(5pt)[$S$ [m]])
  draw.content(P(14, 74), anchor: "center", text(5pt, rotate(-90deg)[$D_y$ / m]))
  // S 形曲线：0→0.35 的陡升
  let pts = ()
  for k in range(61) {
    let s = k / 10
    let x = 36 + s * 26.7
    let v = 0.35 / (1 + calc.exp(-(s - 2.2) * 4.2))
    pts.push(P(x, 132 - v * 236))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.8pt))
  // 顶部水平线
  draw.line(P(110, 49), P(194, 49), stroke: (paint: black, thickness: 0.5pt, dash: "dotted"))
  // 底部标注
  draw.content(P(116, 150), anchor: "center", text(4.5pt)[Zgoubi - ...])
})
