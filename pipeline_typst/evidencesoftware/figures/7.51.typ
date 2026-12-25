// =====================================================================
// 图 7.51 —— Java 与 C 代码中 Try 块数量与可能异常数量的关系（对数纵轴）
// 原图：figures/7.51.png（761×725 px）
// 横轴：可能的异常（0–40）；纵轴：Try 块（1–1000，对数）。
// 红色 Java、青色 C 代码的“+”散点及拟合直线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 761
#set page(width: W*1cm, height: 725 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let CY = rgb("#20C0C0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 3.1) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(761, 725), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 680, 560)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("0", "10", "20", "30", "40").enumerate() {
    let x = x0 + i * (x1 - x0) / 4
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#t], anchor: "center")
  }
  for (i, t) in ("1", "5", "10", "50", "100", "500", "1000").enumerate() {
    let y = y1 - i * (y1 - y0) / 6
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), [#t], anchor: "east")
  }
  draw.content(P(390, 630), [可能的异常], anchor: "center")
  draw.content(P(38, 300), text(rotate(-90deg, reflow: true)[Try 块]), anchor: "center")
  // 拟合线（对数线性下降）
  for (col, xa, ya, xb, yb) in ((RD, 4, 1200, 45, 1), (CY, 5, 160, 34, 1)) {
    let x_real(x) = x0 + x / 40 * (x1 - x0)
    let y_real(v) = y1 - calc.ln(v) / calc.ln(1000) * (y1 - y0)
    draw.line(P(x_real(xa), y_real(ya)), P(x_real(xb), y_real(yb)), stroke: 1.6pt + col)
  }
  // 散点
  for k in range(2) {
    let col = (RD, CY).at(k)
    for i in range(36) {
      let xv = 1 + i * (if k == 0 { 1.0 } else { 0.75 })
      let v = if k == 0 { 1300 * calc.exp(-0.16 * xv) } else { 190 * calc.exp(-0.16 * xv) }
      v = v * (0.55 + 0.8 * rnd(i + k * 100))
      let px = x0 + xv / 40 * (x1 - x0)
      let py = y1 - calc.ln(calc.max(1, calc.min(1000, v))) / calc.ln(1000) * (y1 - y0)
      draw.line(P(px - 5, py), P(px + 5, py), stroke: 1.15pt + col)
      draw.line(P(px, py - 5), P(px, py + 5), stroke: 1.15pt + col)
    }
  }
  // 图例
  draw.rect(P(560, 55), P(585, 75), fill: RD, stroke: 0.8pt + K)
  draw.content(P(592, 65), text(size: 10pt)[Java], anchor: "west")
  draw.rect(P(560, 100), P(585, 120), fill: CY, stroke: 0.8pt + K)
  draw.content(P(592, 110), text(size: 10pt)[C], anchor: "west")
})
