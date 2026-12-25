// 图 8.18  极化度随动量（能量）的变化：数据点（误差棒）与共振去极化区 Ω
// 原图 1063×744 px，黑白散点图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 10.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#let W = 1063
#let H = 744
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标框：左 28，右 1010，上 24，下 660
  let x0 = 28
  let x1 = 1010
  let y0 = 24
  let y1 = 660
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.0pt, fill: none)
  // x 轴刻度（动量/能量 0.2 .. 1.4）
  let xm(v) = x0 + (v - 0.1) / 1.4 * (x1 - x0)
  let ym(v) = y1 - v * (y1 - y0)
  for i in range(0, 7) {
    let v = 0.2 + i * 0.2
    draw.line(P(xm(v), y1), P(xm(v), y1 + 8), stroke: 0.8pt)
    draw.content(P(xm(v), y1 + 24), anchor: "center", text(size: 10pt)[#v])
  }
  for i in range(0, 11) {
    let v = i / 10
    draw.line(P(x0, ym(v)), P(x0 - 8, ym(v)), stroke: 0.8pt)
    draw.content(P(x0 - 14, ym(v)), anchor: "east", text(size: 10pt)[#v])
  }
  draw.content(P(520, 700), anchor: "center", text(size: 11pt)[$p$ (GeV/c)])
  draw.content(P(18, 340), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[$P$]))
  // 数据点与误差棒（随动量下降后趋于平缓，带共振下凹）
  let data = (
    (0.22, 0.92, 0.03), (0.28, 0.90, 0.03), (0.35, 0.86, 0.04), (0.42, 0.80, 0.04),
    (0.50, 0.74, 0.04), (0.58, 0.66, 0.05), (0.65, 0.58, 0.05), (0.72, 0.52, 0.05),
    (0.78, 0.44, 0.06), (0.85, 0.40, 0.06), (0.92, 0.38, 0.06), (1.00, 0.36, 0.06),
    (1.08, 0.35, 0.06), (1.16, 0.34, 0.06), (1.24, 0.33, 0.06), (1.32, 0.32, 0.06),
  )
  for (v, p, e) in data {
    draw.line(P(xm(v), ym(p - e)), P(xm(v), ym(p + e)), stroke: 0.8pt)
    draw.line(P(xm(v) - 5 * u, ym(p - e)), P(xm(v) + 5 * u, ym(p - e)), stroke: 0.8pt)
    draw.line(P(xm(v) - 5 * u, ym(p + e)), P(xm(v) + 5 * u, ym(p + e)), stroke: 0.8pt)
    draw.rect(P(xm(v) - 4, ym(p) - 4), P(xm(v) + 4, ym(p) + 4), fill: blk, stroke: none)
  }
  // 竖直共振线（下方标注）
  for (v, lab) in ((0.46, "Ω"), (0.62, "Ω"), (0.78, "Ω"), (0.90, "Ω")) {
    draw.line(P(xm(v), y1), P(xm(v), 600), stroke: (paint: blk, thickness: 0.7pt, dash: "dashed"))
    draw.content(P(xm(v) + 10, 640), anchor: "center", text(size: 11pt)[#lab])
  }
})
