// 图 2.27  水平相空间（Y–T）中的粒子分布（散点构成开口环）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.34cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt)
#let W = 256
#let H = 178
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let violet = rgb("#a04fb0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(38, 26), P(228, 152), stroke: (paint: black, thickness: 0.5pt), fill: none)
  draw.content(P(128, 8), anchor: "center", text(5pt)[水平相空间])
  // 纵轴 0.000..0.003
  for k in range(7) {
    let y = 152 - k * 20.5
    draw.line(P(38, y), P(43, y), stroke: 0.4pt)
    draw.content(P(34, y), anchor: "east", text(4.2pt)[#(k * 0.0005)])
  }
  // 横轴 -0.0004..-0.0001
  for k in range(5) {
    let x = 38 + k * 47.5
    draw.line(P(x, 152), P(x, 147), stroke: 0.4pt)
    draw.content(P(x, 160), anchor: "center", text(4.2pt)[#(-0.0004 + k * 0.0001)])
  }
  draw.content(P(128, 172), anchor: "center", text(5pt)[$Y$])
  draw.content(P(16, 90), anchor: "center", text(5pt, rotate(-90deg)[$T$]))
  // 散点：两步长对应的粒子分布环（品红空心圆）
  for k in range(46) {
    let t = k / 45
    let a = (t - 0.5) * 2
    let x = 134 + 84 * a
    let y = 90 - 36 * (1 - a * a) * (if a > 0 { 1 } else { 0.75 }) + 6 * calc.sin(t * 9)
    draw.circle(P(x, y), radius: 0.9 * u, fill: none, stroke: (paint: violet, thickness: 0.45pt))
  }
  for k in range(40) {
    let t = k / 39
    let a = (t - 0.5) * 2
    let x = 136 + 80 * a
    let y = 92 + 30 * (1 - a * a) - 5 * calc.sin(t * 8)
    draw.circle(P(x, y), radius: 0.9 * u, fill: none, stroke: (paint: violet, thickness: 0.45pt))
  }
  // 图例
  draw.circle(P(186, 32), radius: 0.9 * u, fill: none, stroke: (paint: violet, thickness: 0.45pt))
  draw.content(P(192, 32), anchor: "west", text(4.5pt)[$"STEP1"$])
  draw.content(P(208, 42), anchor: "west", text(4pt)[$"STEP2"$])
})
