// 图 3.22  回旋半径 R 与飞行时间 T_RF 随磁刚度 Bρ 的变化（理论/有限差分对比）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 7.97cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 326
#let H = 200
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#let green = rgb("#2f8f5f")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X(b) = 56 + (b - 0.06) / 0.28 * 220
  let Y(r) = 164 - (r - 20) / 55 * 120
  draw.rect(P(56, 44), P(276, 164), stroke: 0.5pt, fill: none)
  // 上横轴：E [MeV] 0.5..5
  draw.line(P(56, 44), P(276, 44), stroke: 0.5pt)
  for k in range(10) {
    let x = 56 + k * 24.4
    draw.line(P(x, 44), P(x, 48), stroke: 0.4pt)
    draw.content(P(x, 34), anchor: "center", text(4.5pt)[#(0.5 + k * 0.5)])
  }
  draw.content(P(160, 22), anchor: "center", text(5.5pt)[$W$ [MeV]])
  // 左轴 R 20..70
  for k in range(6) {
    draw.line(P(56, Y(20 + k * 10)), P(61, Y(20 + k * 10)), stroke: 0.4pt)
    draw.content(P(51, Y(20 + k * 10)), anchor: "east", text(4.5pt)[#(20 + k * 10)])
  }
  // 右轴 T_RF
  for k in range(5) {
    let y = 164 - k * 30
    draw.line(P(276, y), P(271, y), stroke: 0.4pt)
    draw.content(P(281, y), anchor: "west", text(4.5pt)[#(0.1212 + k * 0.00015)])
  }
  // 三条近乎线性的曲线
  let make(fn, col) = {
    let pts = ()
    for k in range(31) {
      let b = 0.06 + k * 0.28 / 30
      pts.push(P(X(b), Y(fn(b))))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 0.8pt))
  }
  make(b => 20 + 175 * (b - 0.06), green)
  make(b => 20 + 150 * (b - 0.06), red)
  make(b => 20 + 138 * (b - 0.06) + 40 * (b - 0.06) * (b - 0.06), blue)
  // 标记点（圆/方）
  for k in range(8) {
    let b = 0.08 + k * 0.03
    draw.circle(P(X(b), Y(20 + 138 * (b - 0.06) + 40 * (b - 0.06) * (b - 0.06))), radius: 0.9 * u, fill: white, stroke: (paint: blue, thickness: 0.5pt))
    draw.rect(P(X(b) - 0.7, Y(20 + 150 * (b - 0.06)) - 0.7), P(X(b) + 0.7, Y(20 + 150 * (b - 0.06)) + 0.7), fill: red, stroke: none)
    draw.line(P(X(b) - 0.7, Y(20 + 175 * (b - 0.06))), P(X(b) + 0.7, Y(20 + 175 * (b - 0.06))), stroke: (paint: green, thickness: 0.6pt))
  }
  draw.content(P(160, 184), anchor: "center", text(5.5pt)[$B rho$ [T m]])
  draw.content(P(34, 104), anchor: "center", text(5.5pt, rotate(-90deg)[$R$ [cm]]))
  draw.content(P(304, 104), anchor: "center", text(5.5pt, rotate(-90deg)[$T_("RF")$ [s]]))
  // 图例
  draw.content(P(160, 140), anchor: "center", text(5pt)[R(Bρ) 理论])
  draw.content(P(160, 152), anchor: "center", text(5pt)[R(E_kin) 理论])
  draw.content(P(206, 140), anchor: "center", text(5pt)[飞行时间(Bρ) finite...])
})
