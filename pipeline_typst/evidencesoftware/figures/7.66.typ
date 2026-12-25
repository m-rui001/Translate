// =====================================================================
// 图 7.66 —— 函数数量随修改次数（上）与作者数（下）的衰减（对数纵轴）
// 原图：figures/7.66.png（762×1478 px）
// 上：横轴 修改（0–50）；下：横轴 作者（0–20）；纵轴 函数（1–10000/5000）。
// 红色（含“+”与虚线）、绿色、紫色等曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.0
#let u = W / 762
#set page(width: W*1cm, height: 1478 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let GR = rgb("#30A020")
#let BL = rgb("#2020D0")
#let PUR = rgb("#8020C0")

#context canvas({
  draw.rect(P(0, 0), P(762, 1478), fill: white, stroke: none)
  // 上：按修改次数
  let (x0, yt, x1, yb) = (100, 50, 690, 500)
  draw.line(P(x0, yt), P(x0, yb), stroke: 1.1pt + K)
  draw.line(P(x0, yb), P(x1, yb), stroke: 1.1pt + K)
  for (i, t) in ("0", "10", "20", "30", "40", "50").enumerate() {
    let x = x0 + i * (x1 - x0) / 5
    draw.line(P(x, yb), P(x, yb + 6), stroke: 1pt + K)
    draw.content(P(x, yb + 22), text(size: 8pt)[#t], anchor: "center")
  }
  for (i, t) in ("1", "10", "100", "1000", "10000").enumerate() {
    let y = yb - i * (yb - yt) / 4
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), text(size: 8pt)[#t], anchor: "east")
  }
  draw.content(P(390, 575), [修改], anchor: "center")
  draw.content(P(34, 275), text(rotate(-90deg, reflow: true)[函数]), anchor: "center")
  // 上曲线
  for (col, v0, rate) in ((RD, 6000, 0.14), (GR, 9000, 0.65), (PUR, 3000, 0.11)) {
    let pts = ()
    for i in range(41) {
      let n = i * 50 / 40
      let v = calc.max(1, v0 * calc.exp(-rate * n))
      let lv = calc.ln(v) / calc.ln(10)
      pts.push(P(x0 + n / 50 * (x1 - x0), yb - calc.min(1, lv / 4) * (yb - yt)))
    }
    for i in range(40) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.4pt + col) }
  }
  for i in range(14) {
    let n = 2 + i * 3.2
    let v = 6000 * calc.exp(-0.14 * n) * (0.6 + 0.8 * calc.sin(i * 2.3) * calc.sin(i * 2.3))
    let px = x0 + n / 50 * (x1 - x0)
    let py = yb - calc.min(1, calc.max(0, calc.ln(calc.max(1, v)) / calc.ln(10)) / 4) * (yb - yt)
    draw.line(P(px - 5, py), P(px + 5, py), stroke: 1.2pt + RD)
    draw.line(P(px, py - 5), P(px, py + 5), stroke: 1.2pt + RD)
  }
  // 下：按作者数
  let (x0, yt, x1, yb) = (100, 800, 690, 1220)
  draw.line(P(x0, yt), P(x0, yb), stroke: 1.1pt + K)
  draw.line(P(x0, yb), P(x1, yb), stroke: 1.1pt + K)
  for (i, t) in ("0", "5", "10", "15", "20").enumerate() {
    let x = x0 + i * (x1 - x0) / 4
    draw.line(P(x, yb), P(x, yb + 6), stroke: 1pt + K)
    draw.content(P(x, yb + 22), text(size: 8pt)[#t], anchor: "center")
  }
  for (i, t) in ("1", "10", "100", "1000", "5000").enumerate() {
    let y = yb - i * (yb - yt) / 4
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), text(size: 8pt)[#t], anchor: "east")
  }
  draw.content(P(390, 1300), [作者], anchor: "center")
  draw.content(P(34, 1010), text(rotate(-90deg, reflow: true)[函数]), anchor: "center")
  for (col, v0, rate) in ((RD, 6000, 0.35), (GR, 8000, 0.9), (PUR, 3000, 0.28)) {
    let pts = ()
    for i in range(21) {
      let n = i
      let v = calc.max(1, v0 * calc.exp(-rate * n))
      let lv = calc.ln(v) / calc.ln(10)
      pts.push(P(x0 + n / 20 * (x1 - x0), yb - calc.min(1, lv / 3.7) * (yb - yt)))
    }
    for i in range(20) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.4pt + col) }
  }
  for i in range(12) {
    let n = 1 + i * 1.6
    let v = 6000 * calc.exp(-0.35 * n) * (0.6 + 0.8 * calc.sin(i * 2.7) * calc.sin(i * 2.7))
    let px = x0 + n / 20 * (x1 - x0)
    let py = yb - calc.min(1, calc.max(0, calc.ln(calc.max(1, v)) / calc.ln(10)) / 3.7) * (yb - yt)
    draw.line(P(px - 5, py), P(px + 5, py), stroke: 1.2pt + RD)
    draw.line(P(px, py - 5), P(px, py + 5), stroke: 1.2pt + RD)
  }
})
