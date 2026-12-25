// 图 4.11  粒子轨迹/相位随 ln(ρ) 的周期性振荡曲线（紫色）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 7.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 256
#let H = 164
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let purple = rgb("#6a2f9c")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(30, 16), P(244, 138), stroke: 0.5pt, fill: none)
  // 横轴 -4..4 (ln ρ rad)
  for k in range(9) {
    let x = 30 + k * 26.75
    draw.line(P(x, 138), P(x, 133), stroke: 0.4pt)
    draw.content(P(x, 146), anchor: "center", text(4.8pt)[#(k - 4)])
  }
  // 纵轴 0..10
  for k in range(6) {
    let y = 138 - k * 24.4
    draw.line(P(30, y), P(35, y), stroke: 0.4pt)
    draw.content(P(26, y), anchor: "east", text(4.5pt)[#(k * 2)])
  }
  draw.content(P(138, 158), anchor: "center", text(5.5pt)[$ln(rho)$ rad])
  draw.content(P(10, 76), anchor: "center", text(5.5pt, rotate(-90deg)[$Delta s$ / m]))
  // 紫色余弦振荡
  let pts = ()
  for k in range(121) {
    let t = k / 120
    let x = 30 + t * 214
    let y = 128 - 96 * calc.pow(calc.abs(calc.cos(t * 4 * calc.pi)), 1.2)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: purple, thickness: 1.0pt))
  for k in range(10) {
    let t = (k + 0.5) / 10
    draw.circle(P(30 + t * 214, 128 - 96 * calc.pow(calc.abs(calc.cos(t * 4 * calc.pi)), 1.2)), radius: 0.9 * u, fill: purple, stroke: none)
  }
})
