// 图 4.33  轨道半径 R 与全磁铁相位 T0 的线性关系散点
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 4.05cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 183
#let H = 113
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X(v) = 22 + (v - 260) / 100 * 150
  let Y(v) = 88 - (v - 290) / 80 * 60
  draw.rect(P(22, 22), P(172, 94), stroke: 0.5pt, fill: none)
  // 底部 T0 (deg) 260..360
  for k in range(11) {
    let x = X(260 + k * 10)
    draw.line(P(x, 94), P(x, 90), stroke: 0.35pt)
    if calc.rem(k, 2) == 0 { draw.content(P(x, 102), anchor: "center", text(4.5pt)[#(260 + k * 10)]) }
  }
  // 顶部 T0 (deg) 100..-100（反向）
  for k in range(11) {
    let x = X(260 + k * 10)
    draw.content(P(x, 14), anchor: "center", text(4.5pt)[#(100 - k * 20)])
  }
  // 左轴 R [cm] 290..350
  for k in range(7) {
    let y = Y(290 + k * 10)
    draw.line(P(22, y), P(26, y), stroke: 0.35pt)
    draw.content(P(18, y), anchor: "east", text(4.5pt)[#(290 + k * 10)])
  }
  // 右轴 T (deg) -80..80
  for k in range(5) {
    let y = Y(290 + k * 15)
    draw.content(P(176, y), anchor: "west", text(4.5pt)[#(-80 + k * 40)])
  }
  draw.content(P(97, 108), anchor: "center", text(5pt)[T0 (deg)])
  draw.content(P(8, 58), anchor: "center", text(5pt, rotate(-90deg)[$R$ (cm]))
  draw.content(P(182, 58), anchor: "center", text(5pt, rotate(-90deg)[$T$ (deg)]))
  // 斜线
  draw.line(P(X(262), Y(292)), P(X(352), Y(346)), stroke: (paint: rgb("#222"), thickness: 0.6pt))
  // 蓝绿色散点
  for k in range(14) {
    let t = k / 13
    draw.circle(P(X(270 + t * 82), Y(296 + t * 48)), radius: 0.7 * u, fill: rgb("#2a8a8a"), stroke: none)
  }
  draw.content(P(120, 34), anchor: "center", text(4.2pt)[before/after R-Bρ 260-350 cm])
})
