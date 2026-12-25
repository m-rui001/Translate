// 图 3.9  不同场指数 e 下的轨道：蓝色 (e=0)、红色 (e=0.05)、黑色散点 (e=0.1)
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 8.34cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#let W = 171
#let H = 130
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let red = rgb("#c0392b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴：水平 r 轴（y=92，x 14..158）
  draw.line(P(16, 92), P(160, 92), stroke: (paint: black, thickness: 0.5pt))
  draw.line(P(16, 114), P(16, 16), stroke: 0.5pt)
  for k in range(6) {
    let x = 16 + k * 28
    draw.line(P(x, 92), P(x, 86), stroke: 0.4pt)
    draw.content(P(x, 102), anchor: "center", text(5.5pt)[#(k * 0.05)])
  }
  draw.content(P(164, 92), anchor: "west", text(6pt)[$r$])
  draw.content(P(12, 58), anchor: "center", text(6pt, rotate(-90deg)[$Y$]))
  // 同心圆轨道族（半径渐增）
  for k in range(5) {
    let r = 30 + k * 12
    // 蓝色（e=0）
    draw.circle(P(16 + 14 + k * 22, 56), radius: r * u, stroke: (paint: blue, thickness: 0.5pt))
  }
  // 红色偏移轨道
  for k in range(4) {
    let r = 40 + k * 14
    draw.circle(P(28, 56), radius: r * u, stroke: (paint: red, thickness: 0.5pt))
  }
  // 黑色散点轨道（e=0.1）
  for k in range(24) {
    let t = k / 24 * 2 * calc.pi
    draw.circle(P(96 + 60 * calc.cos(t), 56 + 54 * calc.sin(t)), radius: 0.8 * u, fill: black, stroke: none)
  }
  // 图例
  draw.line(P(112, 14), P(122, 14), stroke: (paint: blue, thickness: 0.6pt))
  draw.content(P(124, 14), anchor: "west", text(5pt)[$e = 0$])
  draw.line(P(112, 24), P(122, 24), stroke: (paint: red, thickness: 0.6pt))
  draw.content(P(124, 24), anchor: "west", text(5pt)[$e = 0.05$])
  draw.circle(P(117, 34), radius: 0.8 * u, fill: black, stroke: none)
  draw.content(P(124, 34), anchor: "west", text(5pt)[$e = 0.1$])
})
