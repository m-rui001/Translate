// =====================================================================
// 图 6.16 —— 函数 y = x(1−x)² 在 0 ≤ x ≤ 1 的实线部分与 x > 1 的虚线延拓
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_16.png（550×459 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 550
#let Hp = 459
#let Wc = 11
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(20)
#let x0 = 62
#let x1 = 520
#let yb = 400
#let yt = 20
#let xmax = 1.4
#let ymax = 0.26
#let X(v) = x0 + v / xmax * (x1 - x0)
#let Y(v) = yb - v / ymax * (yb - yt)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(x0, yb), P(x1 + 10, yb), stroke: 0.7pt + ink)
  draw.line(P(x0, yt - 6), P(x0, yb), stroke: 0.7pt + ink)
  // x 刻度 0,0.2,...,1.4
  for i in range(0, 8) {
    let v = i * 0.2
    draw.line(P(X(v), yb - 5), P(X(v), yb + 5), stroke: 0.6pt + ink)
    let lab = ("0", "0.2", "0.4", "0.6", "0.8", "1.0", "1.2", "1.4").at(i)
    draw.content(P(X(v), yb + 20), text(size: 10pt)[#lab], anchor: "center")
  }
  // y 刻度 0..0.25
  let ylabs = ("0.00", "0.05", "0.10", "0.15", "0.20", "0.25")
  for i in range(0, 6) {
    let v = i * 0.05
    draw.line(P(x0 - 5, Y(v)), P(x0 + 5, Y(v)), stroke: 0.6pt + ink)
    draw.content(P(x0 - 8, Y(v)), text(size: 10pt)[#ylabs.at(i)], anchor: "east")
  }
  // 轴标题
  draw.content(P(x1 + 4, yb + 46), text(size: 11pt, style: "italic")[x], anchor: "center")
  draw.content(P(22, (yt + yb) / 2), text(size: 11pt, rotate(-90deg)[$x (1 - x)^2$]), anchor: "center")

  // 实线：0 ≤ x ≤ 0.5（物理可实现的区段）
  let n = 90
  for i in range(0, n) {
    let a = 0.5 * i / n
    let b = 0.5 * (i + 1) / n
    draw.line(P(X(a), Y(a * (1 - a) * (1 - a))), P(X(b), Y(b * (1 - b) * (1 - b))), stroke: 1.3pt + ink)
  }
  // 虚线延拓：0.5 ≤ x ≤ 1.4（物理上不可实现的区段）
  for i in range(0, n) {
    let a = 0.5 + 0.9 * i / n
    let b = 0.5 + 0.9 * (i + 1) / n
    draw.line(
      P(X(a), Y(a * (1 - a) * (1 - a))), P(X(b), Y(b * (1 - b) * (1 - b))),
      stroke: (paint: ink, thickness: 1.3pt, dash: (5pt, 3pt)),
    )
  }
  // x = 0.5 处的分界虚线
  draw.line(P(X(0.5), yt), P(X(0.5), yb), stroke: (paint: luma(140), thickness: 0.6pt, dash: (3pt, 2pt)))
})
