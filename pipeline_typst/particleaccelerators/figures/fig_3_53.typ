// 图 3.53  分离/聚束过程：ΔW 随 RF 相位的 S 形散点分布（两条分支）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.63cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 256
#let H = 184
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let purple = rgb("#6a3fb0")
#let blue = rgb("#4a4fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(36, 16), P(232, 152), stroke: 0.5pt, fill: none)
  // 横轴 0.5..5.5
  for k in range(11) {
    let x = 36 + k * 19.6
    draw.line(P(x, 152), P(x, 147), stroke: 0.4pt)
    if calc.rem(k, 2) == 0 { draw.content(P(x, 160), anchor: "center", text(4.5pt)[#(0.5 + k * 0.5)]) }
  }
  // 纵轴 -0.15..0.15
  for k in range(7) {
    let y = 152 - k * 22.7
    draw.line(P(36, y), P(41, y), stroke: 0.4pt)
    draw.content(P(32, y), anchor: "east", text(4.5pt)[#(-0.15 + k * 0.05)])
  }
  draw.content(P(130, 176), anchor: "center", text(5.5pt)[高频相位 [rad]])
  draw.content(P(14, 84), anchor: "center", text(5.5pt, rotate(-90deg)[$Delta W$ [MeV]]))
  // 两条 S 曲线散点
  for k in range(40) {
    let ph = 1.0 + k * 0.1
    let w = 0.10 * calc.sin((ph - 1.2) * 1.15)
    draw.circle(P(36 + ph / 5.5 * 196, 152 - (w + 0.15) / 0.3 * 136), radius: 0.7 * u, fill: purple, stroke: none)
  }
  for k in range(40) {
    let ph = 1.0 + k * 0.1
    let w = -0.10 * calc.sin((ph - 1.2) * 1.15)
    draw.circle(P(36 + ph / 5.5 * 196, 152 - (w + 0.15) / 0.3 * 136), radius: 0.7 * u, fill: blue, stroke: none)
  }
})
