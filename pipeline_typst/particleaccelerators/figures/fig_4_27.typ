// 图 4.27  sinc 形动量分布：Δp/p 随纵向位置 z0 的变化（N = 134.6 离散点）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 7.35cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 171
#let H = 123
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let gold = rgb("#c0a020")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(12, 12), P(158, 100), stroke: 0.5pt, fill: none)
  // 横轴 z0 0..2
  for k in range(5) {
    let x = 12 + k * 36.5
    draw.line(P(x, 100), P(x, 95), stroke: 0.4pt)
    draw.content(P(x, 108), anchor: "center", text(5pt)[#(k * 0.5)])
  }
  // 纵轴 -1..1
  for k in range(5) {
    let y = 100 - k * 22
    draw.line(P(12, y), P(17, y), stroke: 0.4pt)
    draw.content(P(8, y), anchor: "east", text(5pt)[#(-1 + k * 0.5)])
  }
  draw.content(P(86, 118), anchor: "center", text(5.5pt)[$z_0$ [m]])
  draw.content(P(4, 56), anchor: "center", text(5pt, rotate(-90deg)[$Delta p / p$]))
  // sinc 曲线（蓝色）与散点
  let pts = ()
  for k in range(161) {
    let t = k / 160
    let z = t * 1.7
    let v = if z < 1e-6 { 1 } else { calc.sin(calc.pi * 1.35 * z) / (calc.pi * 1.35 * z) }
    pts.push(P(12 + z / 2 * 146, 56 - v * 42))
  }
  draw.line(..pts, stroke: (paint: blue, thickness: 0.7pt))
  for k in range(18) {
    let z = 0.08 + k * 0.09
    let v = calc.sin(calc.pi * 1.35 * z) / (calc.pi * 1.35 * z)
    draw.circle(P(12 + z / 2 * 146, 56 - v * 42), radius: 0.8 * u, fill: white, stroke: (paint: gold, thickness: 0.5pt))
  }
  draw.content(P(130, 22), anchor: "center", text(4.5pt)[$N = 134.6$])
})
