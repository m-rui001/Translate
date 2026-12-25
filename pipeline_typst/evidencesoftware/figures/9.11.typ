// =====================================================================
// 图 9.11 —— 依赖于给定数量特征宏的条件编译代码序列数量
// 原图：figures/9.11.png（761×740 px）
// 横轴：特征数量（0–8）；纵轴：条件编译序列（0–3000）。
// 红线：Linux；青线：FreeBSD；十字为各整数点的值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 761
#set page(width: W*1cm, height: 740 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#ff1010")
#let CY = rgb("#20e0e0")

#let linux = (300, 3180, 2780, 810, 160, 45, 20, 10, 10)
#let freebsd = (200, 1450, 760, 300, 100, 55, 30, 15, 5)

#context canvas({
  draw.rect(P(0, 0), P(761, 740), fill: white, stroke: none)
  let x0 = 132
  let x1 = 725
  let y0 = 30
  let y1 = 646
  let X(n) = x0 + n / 8 * (x1 - x0)
  let Y(v) = y1 - calc.min(1, v / 3200) * (y1 - y0)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.5pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.5pt + K)
  for t in range(0, 9) {
    draw.line(P(X(t), y1 - 8), P(X(t), y1), stroke: 1.3pt + K)
    draw.content(P(X(t), y1 + 30), text(size: 12pt)[#t], anchor: "center")
  }
  for v in (0, 500, 1000, 1500, 2000, 2500, 3000) {
    draw.line(P(x0, Y(v)), P(x0 + 8, Y(v)), stroke: 1.3pt + K)
    draw.content(P(x0 - 12, Y(v)), text(size: 12pt)[#v], anchor: "east")
  }
  draw.content(P(430, 708), text(size: 13pt)[特征数量], anchor: "center")
  draw.content(P(48, 340), text(size: 13pt, rotate(-90deg, reflow: true)[条件编译序列]), anchor: "center")
  for (data, col) in ((linux, RD), (freebsd, CY)) {
    for i in range(0, 8) {
      draw.line(P(X(i), Y(data.at(i))), P(X(i + 1), Y(data.at(i + 1))), stroke: 1.8pt + col)
    }
    for i in range(0, 9) {
      let px = X(i)
      let py = Y(data.at(i))
      draw.line(P(px - 9, py), P(px + 9, py), stroke: 1.8pt + col)
      draw.line(P(px, py - 9), P(px, py + 9), stroke: 1.8pt + col)
    }
  }
})
