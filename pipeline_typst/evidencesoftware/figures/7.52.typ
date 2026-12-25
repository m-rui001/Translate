// =====================================================================
// 图 7.52 —— 词数与单词数值的分布（英语、俄语、意大利语，对数坐标）
// 原图：figures/7.52.png（749×697 px）
// 横轴：单词数值（1–100）；纵轴：词数（100–100000000）。
// 红色英语、绿色俄语、蓝色意大利语“+”散点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.5
#let u = W / 749
#set page(width: W*1cm, height: 697 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let GR = rgb("#30A020")
#let BL = rgb("#2020D0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 6.3) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(749, 697), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 680, 540)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("1", "2", "5", "10", "20", "50", "100").enumerate() {
    let x = x0 + i * (x1 - x0) / 6
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#t], anchor: "center")
  }
  for (i, t) in ("100", "10000", "1000000", "100000000").enumerate() {
    let y = y1 - i * (y1 - y0) / 3
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), [#t], anchor: "east")
  }
  draw.content(P(390, 610), [单词数值], anchor: "center")
  draw.content(P(36, 290), text(rotate(-90deg, reflow: true)[词数]), anchor: "center")
  for (k, col) in (RD, GR, BL).enumerate() {
    let base = if k == 0 { 8.6 } else if k == 1 { 6.4 } else { 5.8 }
    let slope = if k == 0 { -0.9 } else { -1.15 }
    for i in range(40) {
      let t = 0.02 + 0.95 * rnd(i + k * 100)
      let lx = t * 2
      let ly = base + slope * lx + 0.5 * (rnd(i + k * 200) - 0.5)
      let px = x0 + t * (x1 - x0)
      let py = y1 - calc.max(0, calc.min(1, ly / 8)) * (y1 - y0)
      draw.line(P(px - 5, py), P(px + 5, py), stroke: 1.2pt + col)
      draw.line(P(px, py - 5), P(px, py + 5), stroke: 1.2pt + col)
    }
  }
  for (k, lab) in ("英语", "俄语", "意大利语").enumerate() {
    let ly = 430 + k * 40
    draw.rect(P(110, ly - 14), P(134, ly + 4), fill: (RD, GR, BL).at(k), stroke: 0.8pt + K)
    draw.content(P(142, ly - 5), text(size: 9pt)[#lab], anchor: "west")
  }
})
