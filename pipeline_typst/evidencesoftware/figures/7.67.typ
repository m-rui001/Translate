// =====================================================================
// 图 7.67 —— 不同作者数下函数数量随修改次数的变化（对数纵轴）
// 原图：figures/7.67.png（769×748 px）
// 横轴：修改（0–14）；纵轴：函数（1–10000）。
// 图例：1 位作者（红）、2 位作者（绿）、3 位作者（黄绿）、4 位作者（青）、5 个作者（紫）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 769
#set page(width: W*1cm, height: 748 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let cols = (rgb("#D02020"), rgb("#30A020"), rgb("#90D020"), rgb("#20C0C0"), rgb("#8020C0"))
#let labs = ("1 位作者", "2 位作者", "3 位作者", "4 位作者", "5 个作者")

#context canvas({
  draw.rect(P(0, 0), P(769, 748), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 680, 580)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("2", "4", "6", "8", "10", "12", "14").enumerate() {
    let x = x0 + i * (x1 - x0) / 6
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), text(size: 9pt)[#t], anchor: "center")
  }
  for (i, t) in ("1", "10", "100", "1000", "10000").enumerate() {
    let y = y1 - i * (y1 - y0) / 4
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), text(size: 9pt)[#t], anchor: "east")
  }
  draw.content(P(390, 660), [修改], anchor: "center")
  draw.content(P(36, 310), text(rotate(-90deg, reflow: true)[函数]), anchor: "center")
  // 各作者数的衰减曲线与“+”点
  for k in range(5) {
    let col = cols.at(k)
    let v0 = 16000 - 1200 * k
    let rate = 0.42 + 0.07 * k
    let pts = ()
    for i in range(27) {
      let n = 2 + i * 12 / 26
      let v = v0 * calc.exp(-rate * (n - 1))
      let lv = calc.ln(calc.max(1, v)) / calc.ln(10)
      pts.push(P(x0 + (n - 2) / 12 * (x1 - x0), y1 - calc.max(0, calc.min(1, lv / 4.2)) * (y1 - y0)))
    }
    for i in range(26) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.5pt + col) }
    for i in range(9) {
      let n = 2 + i * 1.5
      let v = v0 * calc.exp(-rate * (n - 1)) * (0.45 + 0.9 * calc.sin(i * 2.1 + k) * calc.sin(i * 2.1 + k))
      let px = x0 + (n - 2) / 12 * (x1 - x0)
      let py = y1 - calc.max(0, calc.min(1, calc.ln(calc.max(1, v)) / calc.ln(10) / 4.2)) * (y1 - y0)
      draw.line(P(px - 5, py), P(px + 5, py), stroke: 1.15pt + col)
      draw.line(P(px, py - 5), P(px, py + 5), stroke: 1.15pt + col)
    }
  }
  for k in range(5) {
    let ly = 60 + k * 42
    draw.rect(P(540, ly - 14), P(564, ly + 4), fill: cols.at(k), stroke: 0.8pt + K)
    draw.content(P(572, ly - 5), text(size: 9pt)[#(labs.at(k))], anchor: "west")
  }
})
