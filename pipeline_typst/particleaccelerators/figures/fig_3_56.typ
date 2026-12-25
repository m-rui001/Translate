// 图 3.56  cos(ϕ) 随动能 E_k 的变化（多条 RF 相位/电压曲线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.63cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 326
#let H = 234
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let red = rgb("#c0392b")
#let green = rgb("#2f8f5f")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X(e) = 52 + e * 12.5
  let Y(v) = 160 - v * 62
  draw.rect(P(52, 36), P(306, 286), stroke: 0.5pt, fill: none)
  // 横轴 0..20 MeV
  for k in range(5) {
    let x = X(k * 5)
    draw.line(P(x, 286), P(x, 280), stroke: 0.4pt)
    draw.content(P(x, 296), anchor: "center", text(5pt)[#(k * 5)])
  }
  // 纵轴 -1..1.5
  for k in range(6) {
    let v = -1 + k * 0.5
    draw.line(P(52, Y(v)), P(58, Y(v)), stroke: 0.4pt)
    draw.content(P(46, Y(v)), anchor: "east", text(5pt)[#v])
  }
  for k in range(4) {
    draw.line(P(X(k * 5), Y(0)), P(X(k * 5), Y(1.5)), stroke: (paint: rgb("#333"), thickness: 0.3pt, dash: "dotted"))
  }
  draw.content(P(180, 322), anchor: "center", text(6pt)[$E_k$ [MeV]])
  draw.content(P(18, 160), anchor: "center", text(6pt, rotate(-90deg)[$cos(phi)$]))
  // 多条曲线（不同初相位/电压）
  let cols = (blue, green, red, rgb("#222"))
  for j in range(4) {
    let pts = ()
    let amp = (0.95, 0.82, 0.70, 0.58).at(j)
    for k in range(81) {
      let e = k / 4
      let v = amp * calc.cos((e - 10) / 10 * calc.pi / 2) - 0.15 * j
      pts.push(P(X(e), Y(v)))
    }
    draw.line(..pts, stroke: (paint: cols.at(j), thickness: 1.2pt))
    for k in range(10) {
      let e = k * 2
      let v = amp * calc.cos((e - 10) / 10 * calc.pi / 2) - 0.15 * j
      draw.circle(P(X(e), Y(v)), radius: 1.0 * u, fill: cols.at(j), stroke: none)
    }
  }
  // 图例
  draw.rect(P(190, 40), P(302, 86), stroke: 0.35pt, fill: rgb("#fbfbfb"))
  draw.content(P(196, 50), anchor: "west", text(4.5pt)[$phi_0 = pi/2$, 100 kV])
  draw.content(P(196, 62), anchor: "west", text(4.5pt)[200 kV])
  draw.content(P(196, 74), anchor: "west", text(4.5pt)[300 kV])
})
