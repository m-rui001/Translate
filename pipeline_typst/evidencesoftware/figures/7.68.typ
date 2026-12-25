// =====================================================================
// 图 7.68 —— 函数修改密度随时间（小时）的变化（演化 vs Apache）
// 原图：figures/7.68.png（761×715 px）
// 横轴：小时（对数，1–59874）；纵轴：函数修改（密度 10^6，对数）。
// 红色 演化、青色 Apache；两条带噪声的上升后骤降曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 761
#set page(width: W*1cm, height: 715 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let CY = rgb("#20C0C0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 6.6) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(761, 715), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (160, 30, 710, 630)
  let Y(lv) = y1 - lv * 112.5
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("1", "3", "7", "55", "403", "2981", "59874").enumerate() {
    let x = x0 + i * (x1 - x0) / 6
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 28), text(size: 8pt)[#t], anchor: "center")
  }
  for (lv, t) in ((0, "1"), (2, "100"), (4, "10000")) {
    let y = Y(lv)
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), text(size: 8pt)[#t], anchor: "east")
  }
  draw.content(P(430, 686), [小时], anchor: "center")
  draw.content(P(45, 330), text(rotate(-90deg, reflow: true)[函数修改（密度 \* 10#super([6])）]), anchor: "center")
  for (k, col) in (RD, CY).enumerate() {
    let pts = ()
    for i in range(161) {
      let t = i / 160
      let base = if t < 0.82 { 4.05 + 0.55 * (t / 0.82) } else { 4.60 - 4.60 * calc.pow((t - 0.82) / 0.18, 1.6) }
      let lv = base + 0.10 * (rnd(i + k * 500) - 0.5)
      pts.push(P(x0 + t * (x1 - x0), Y(calc.max(0, lv))))
    }
    for i in range(pts.len() - 1) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.6pt + col) }
  }
  for (k, lab) in ("演化", "Apache").enumerate() {
    let ly = 545 + k * 36
    draw.rect(P(194, ly - 14), P(216, ly + 4), fill: (RD, CY).at(k), stroke: 0.8pt + K)
    draw.content(P(228, ly - 4), text(size: 12pt)[#lab], anchor: "west")
  }
})
