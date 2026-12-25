// 图 4.29  不同初始条件下的径向密度分布（钟形曲线族，r 0–1.6 cm）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 7.67cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 215
#let H = 142
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let green = rgb("#2f9a5f")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(24, 14), P(200, 118), stroke: 0.5pt, fill: none)
  // 横轴 r [cm] 0..1.6
  for k in range(9) {
    let x = 24 + k * 22
    draw.line(P(x, 118), P(x, 113), stroke: 0.4pt)
    draw.content(P(x, 126), anchor: "center", text(4.5pt)[#(k * 0.2)])
  }
  // 纵轴 -2..14
  for k in range(5) {
    let y = 118 - k * 24
    draw.line(P(24, y), P(29, y), stroke: 0.4pt)
    draw.content(P(20, y), anchor: "east", text(4.5pt)[#(-2 + k * 4)])
  }
  draw.content(P(112, 136), anchor: "center", text(5.5pt)[$r$ [cm]])
  draw.content(P(8, 66), anchor: "center", text(5.5pt, rotate(-90deg)[$n$ [任意单位]]))
  // 钟形曲线族（多条不同宽度）
  for j in range(7) {
    let w = 0.14 + j * 0.025
    let rr0 = 0.78 + j * 0.005
    let pts = ()
    for k in range(81) {
      let r = k / 80 * 1.6
      let v = 13 * calc.exp(-((r - rr0) / w) * ((r - rr0) / w) * 2.2) + 4.5 * calc.exp(-((r - 0.22) / 0.09) * ((r - 0.22) / 0.09)) + 4.5 * calc.exp(-((r - 1.34) / 0.09) * ((r - 1.34) / 0.09))
      pts.push(P(24 + r / 1.6 * 176, 116 - v * 7.3))
    }
    draw.line(..pts, stroke: (paint: green, thickness: 0.55pt))
  }
})
