// 图 3.13  不同加速电压与相位 δ1 下 cos(ϕ) 随能量 W 的变化（0–20 MeV）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 10.65cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#let W = 886
#let H = 726
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#let blackc = rgb("#222")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X(w) = 70 + w * 37
  let Y(v) = 360 - v * 170
  draw.rect(P(70, 190), P(810, 530), stroke: (paint: blackc, thickness: 0.5pt), fill: none)
  // 网格与刻度
  for k in range(11) {
    draw.line(P(X(k * 2), 530), P(X(k * 2), 522), stroke: 0.4pt)
    draw.content(P(X(k * 2), 542), anchor: "center", text(6pt)[#(k * 2)])
  }
  for k in range(5) {
    let v = -1 + k * 0.5
    draw.line(P(70, Y(v)), P(78, Y(v)), stroke: 0.4pt)
    draw.content(P(62, Y(v)), anchor: "east", text(6pt)[#v])
  }
  draw.content(P(430, 580), anchor: "center", text(7pt)[$W$ [MeV]])
  draw.content(P(24, 360), anchor: "center", text(7pt, rotate(-90deg)[$cos(phi)$]))
  // 曲线族：红色（δ1 = π/4）与黑色（δ1 = 3π/4），多条不同电压
  for j in range(4) {
    let amp = (0.35, 0.62, 0.82, 0.98).at(j)
    let pts = ()
    for k in range(41) {
      let w = k * 0.5
      let v = amp * calc.cos((w - 10) / 10 * calc.pi / 2 + 0.35 * j)
      pts.push(P(X(w), Y(v)))
    }
    draw.line(..pts, stroke: (paint: if j >= 2 { red } else { blackc }, thickness: 1.2pt))
  }
  for j in range(3) {
    let amp = (0.4, 0.6, 0.78).at(j)
    let pts = ()
    for k in range(41) {
      let w = k * 0.5
      let v = -amp * calc.cos((w - 10) / 10 * calc.pi / 2 - 0.2 * j)
      pts.push(P(X(w), Y(v)))
    }
    draw.line(..pts, stroke: (paint: blue, thickness: 1.1pt))
  }
  // 高能端陡降的红线
  let pts = ()
  for k in range(21) {
    let w = k
    let v = 1.0 - 1.8 * (w / 20) * (w / 20) * (w / 20)
    pts.push(P(X(w), Y(v)))
  }
  draw.line(..pts, stroke: (paint: red, thickness: 1.3pt))
  // 标注
  draw.content(P(90, 210), anchor: "west", text(6pt)[$delta_1 = pi / 4$])
  draw.content(P(90, 500), anchor: "west", text(6pt)[$delta_1 = 3 pi / 4$])
  draw.content(P(430, 200), anchor: "center", text(6pt)[100 kV 200 kV 300 kV ...])
})
