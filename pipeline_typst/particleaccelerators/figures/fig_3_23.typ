// 图 3.23  不同步长下 R、T_RF 随 Bρ 的变化（多组数据点与理论线）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 8.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.2pt)
#let W = 326
#let H = 209
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#c0392b")
#let blue = rgb("#2f5fc0")
#let green = rgb("#2f8f5f")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X(b) = 46 + (b - 0.06) / 0.28 * 230
  let Y(r) = 170 - (r - 20) / 55 * 130
  draw.rect(P(46, 36), P(276, 170), stroke: 0.5pt, fill: none)
  // 上轴能量
  for k in range(10) {
    let x = 46 + k * 25.5
    draw.line(P(x, 36), P(x, 40), stroke: 0.4pt)
    draw.content(P(x, 26), anchor: "center", text(4.5pt)[#(0.5 + k * 0.5)])
  }
  draw.content(P(160, 12), anchor: "center", text(5.5pt)[$W$ [MeV]])
  for k in range(6) {
    draw.line(P(46, Y(20 + k * 10)), P(51, Y(20 + k * 10)), stroke: 0.4pt)
    draw.content(P(41, Y(20 + k * 10)), anchor: "east", text(4.5pt)[#(20 + k * 10)])
  }
  for k in range(5) {
    let y = 170 - k * 32
    draw.line(P(276, y), P(271, y), stroke: 0.4pt)
    draw.content(P(281, y), anchor: "west", text(4.5pt)[#(0.1290 + k * 0.0006)])
  }
  // 三条直线 + 大量标记点
  draw.line(P(X(0.06), Y(20)), P(X(0.34), Y(75)), stroke: (paint: blue, thickness: 0.7pt))
  draw.line(P(X(0.06), Y(20)), P(X(0.34), Y(68)), stroke: (paint: green, thickness: 0.7pt))
  draw.line(P(X(0.06), Y(20)), P(X(0.34), Y(65)), stroke: (paint: red, thickness: 0.7pt))
  for k in range(10) {
    let b = 0.07 + k * 0.028
    // 蓝圆（较大的离群点出现在低 b 区）
    let yb = Y(20 + 172 * (b - 0.06))
    draw.circle(P(X(b), yb), radius: 1.3 * u, fill: white, stroke: (paint: blue, thickness: 0.5pt))
    // 绿方块
    let yg = Y(20 + 150 * (b - 0.06))
    draw.rect(P(X(b) - 0.9, yg - 0.9), P(X(b) + 0.9, yg + 0.9), fill: white, stroke: (paint: green, thickness: 0.5pt))
    // 红方块
    let yr = Y(20 + 135 * (b - 0.06))
    draw.rect(P(X(b) - 0.9, yr - 0.9), P(X(b) + 0.9, yr + 0.9), fill: red, stroke: none)
  }
  draw.content(P(160, 192), anchor: "center", text(5.5pt)[$B rho$ [T m]])
  draw.content(P(24, 104), anchor: "center", text(5.5pt, rotate(-90deg)[$R$ [cm]]))
  draw.content(P(304, 104), anchor: "center", text(5.5pt, rotate(-90deg)[$T_("RF")$ [s]]))
  // 图例
  draw.content(P(180, 150), anchor: "west", text(4.5pt)[$Delta l$ = 10 cm])
  draw.content(P(180, 160), anchor: "west", text(4.5pt)[3rd method])
})
