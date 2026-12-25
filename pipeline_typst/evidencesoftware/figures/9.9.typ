// =====================================================================
// 图 9.9 —— 两种字体下的每分钟词数分布密度
// 原图：figures/9.9.png（728×754 px）
// 横轴：每分钟词数（0.5、1.0、1.5）；纵轴：密度（0.0–1.5）。
// 红线与青线为两条密度曲线，原图无图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.6
#let u = W / 728
#set page(width: W*1cm, height: 754 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#e01010")
#let CY = rgb("#10c8e0")

// 由原图量取的曲线控制点（x, 密度）
#let redKnots = ((0.28, 0.0), (0.35, 0.01), (0.45, 0.08), (0.5, 0.17), (0.58, 0.42), (0.65, 0.72), (0.72, 1.0), (0.8, 1.32), (0.88, 1.52), (0.93, 1.55), (1.0, 1.47), (1.08, 1.28), (1.15, 1.08), (1.2, 0.94), (1.25, 0.86), (1.3, 0.88), (1.36, 0.81), (1.42, 0.68), (1.48, 0.42), (1.53, 0.16), (1.6, 0.02))
#let cyKnots = ((0.28, 0.0), (0.38, 0.03), (0.5, 0.18), (0.58, 0.42), (0.65, 0.72), (0.72, 1.02), (0.8, 1.32), (0.88, 1.56), (0.94, 1.60), (1.0, 1.50), (1.08, 1.28), (1.15, 1.10), (1.22, 0.99), (1.3, 0.88), (1.38, 0.68), (1.46, 0.40), (1.52, 0.17), (1.6, 0.0))
#let interp(knots, x) = {
  let m = knots.len() - 1
  let out = knots.at(0).at(1)
  if x >= knots.at(m).at(0) { out = knots.at(m).at(1) }
  for i in range(0, m) {
    let (x1, y1) = knots.at(i)
    let (x2, y2) = knots.at(i + 1)
    if x >= x1 and x <= x2 {
      out = y1 + (y2 - y1) * (x - x1) / (x2 - x1)
    }
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(728, 754), fill: white, stroke: none)
  let X(t) = 205 + (t - 0.5) * 450
  let Y(v) = 640 - 320 * v
  // 坐标轴
  draw.line(P(108, 22), P(108, 660), stroke: 1.1pt + K)
  draw.line(P(108, 650), P(712, 650), stroke: 1.1pt + K)
  for (t, lab) in ((0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5")) {
    draw.line(P(X(t), 650), P(X(t), 658), stroke: 1pt + K)
    draw.content(P(X(t), 690), text(size: 11pt)[#lab], anchor: "center")
  }
  for (v, lab) in ((0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5")) {
    draw.line(P(100, Y(v)), P(108, Y(v)), stroke: 1pt + K)
    draw.content(P(92, Y(v)), text(size: 11pt)[#lab], anchor: "east")
  }
  draw.content(P(412, 728), text(size: 12pt)[每分钟词数], anchor: "center")
  draw.content(P(24, 340), text(size: 12pt, rotate(-90deg, reflow: true)[密度]), anchor: "center")
  // 曲线
  for (knots, col) in ((redKnots, RD), (cyKnots, CY)) {
    let prev = none
    for i in range(0, 241) {
      let x = 0.28 + 1.32 * i / 240
      let pt = P(X(x), Y(interp(knots, x)))
      if prev != none { draw.line(prev, pt, stroke: 1.8pt + col) }
      prev = pt
    }
  }
})
