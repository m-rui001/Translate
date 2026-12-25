// =====================================================================
// 图 9.16 —— MPI_Allreduce（1,000 字节，青色）与 MPI_Scan（10,000 字节，红色）
// 原图：figures/9.16.png（773×1933 px，大部分留白，小图位于页面底部）
// 横轴：运行时间（微秒，20–120）；纵轴：密度（0.00–0.10）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 8.6
#let u = W / 773
#set page(width: W*1cm, height: 1933 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let CY = rgb("#20d0e0")
#let RD = rgb("#ff1010")

#context canvas({
  draw.rect(P(0, 0), P(773, 1933), fill: white, stroke: none)
  let x0 = 150
  let x1 = 716
  let y0 = 1470
  let y1 = 1846
  let X(v) = x0 + (v - 20) / 100 * (x1 - x0)
  let Y(v) = y1 - v / 0.11 * (y1 - y0)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.6pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.6pt + K)
  for v in (20, 40, 60, 80, 100, 120) {
    draw.line(P(X(v), y1), P(X(v), y1 + 9), stroke: 1.4pt + K)
    draw.content(P(X(v), y1 + 36), text(size: 10pt)[#v], anchor: "center")
  }
  for (v, lab) in ((0.00, "0.00"), (0.02, "0.02"), (0.04, "0.04"), (0.06, "0.06"), (0.08, "0.08"), (0.10, "0.10")) {
    draw.line(P(x0 - 9, Y(v)), P(x0, Y(v)), stroke: 1.4pt + K)
    draw.content(P(x0 - 15, Y(v)), text(size: 10pt)[#lab], anchor: "east")
  }
  draw.content(P(430, 1898), text(size: 11pt)[运行时间（微秒）], anchor: "center")
  draw.content(P(45, 1660), text(size: 11pt, rotate(-90deg, reflow: true)[密度]), anchor: "center")
  let cyanF(xv) = 0.108 * calc.exp(-calc.pow((xv - 22) / 1.4, 2) / 2) + 0.050 * calc.exp(-calc.pow((xv - 40) / 2.4, 2) / 2)
  let redF(xv) = 0.088 * calc.exp(-calc.pow((xv - 76) / 2.5, 2) / 2) + 0.024 * calc.exp(-calc.pow((xv - 103) / 3.4, 2) / 2)
  for (fn, col) in ((cyanF, CY), (redF, RD)) {
    let pts = ()
    for i in range(0, 241) {
      let xv = 20 + 100 * i / 240
      pts.push(P(X(xv), Y(fn(xv))))
    }
    for i in range(240) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.8pt + col) }
  }
})
