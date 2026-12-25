// =====================================================================
// 图 9.15 —— 特征数量与工作日天数的关系（对数—对数坐标）
// 横轴：工作日天数（1, 2, 3, 5, 8, 13, 22, 36, 70）；
// 纵轴：特征数量（1, 5, 10, 50, 100, 500, 1000）。
// 青色“+”为观测值，红线为拟合趋势。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 8.2
#let u = W / 560
#set page(width: W*1cm, height: 790 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#d02020")
#let CY = rgb("#20c0d0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 6.1) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(560, 790), fill: white, stroke: none)
  let x0 = 76
  let x1 = 536
  let y0 = 32
  let y1 = 700
  let X(v) = x0 + calc.ln(v) / calc.ln(70) * (x1 - x0)
  let Y(v) = y1 - calc.ln(v) / calc.ln(1000) * (y1 - y0)
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for v in (1, 2, 3, 5, 8, 13, 22, 36, 70) {
    draw.line(P(X(v), y1), P(X(v), y1 + 7), stroke: 1pt + K)
    draw.content(P(X(v), y1 + 26), text(size: 9.5pt)[#v], anchor: "center")
  }
  for v in (1, 5, 10, 50, 100, 500, 1000) {
    draw.line(P(x0 - 7, Y(v)), P(x0, Y(v)), stroke: 1pt + K)
    draw.content(P(x0 - 13, Y(v)), text(size: 9.5pt)[#v], anchor: "east")
  }
  draw.content(P((x0 + x1) / 2, y1 + 66), text(size: 11pt)[工作日天数], anchor: "center")
  draw.content(P(26, (y0 + y1) / 2), text(size: 11pt, rotate(-90deg, reflow: true)[特征数量]), anchor: "center")
  // 拟合线
  let fit(x) = 800 * calc.pow(x, -1.12)
  let prev = none
  for i in range(0, 121) {
    let x = calc.exp(calc.ln(70) * i / 120)
    let y = calc.min(1000, calc.max(1, fit(x)))
    let pt = P(X(x), Y(y))
    if prev != none { draw.line(prev, pt, stroke: 1.9pt + RD) }
    prev = pt
  }
  // 观测点（青色“+”）
  for i in range(0, 105) {
    let x = calc.exp(calc.ln(70) * calc.pow(rnd(i + 3), 1.5))
    let y = fit(x) * calc.exp(2.4 * (rnd(i + 211) - 0.58))
    if i < 18 { y = 1 + 300 * rnd(i + 401) }
    let yy = calc.min(1000, calc.max(1, y))
    let px = X(x)
    let py = Y(yy)
    draw.line(P(px - 5, py), P(px + 5, py), stroke: 1.3pt + CY)
    draw.line(P(px, py - 5), P(px, py + 5), stroke: 1.3pt + CY)
  }
})
