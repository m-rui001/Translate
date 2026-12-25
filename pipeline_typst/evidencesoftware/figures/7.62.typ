// =====================================================================
// 图 7.62 —— 函数定义数量与定义参数/未使用参数的关系（对数坐标）
// 原图：figures/7.62.png（748×740 px）
// 横轴：定义参数 / 未使用参数（1–8）；纵轴：函数定义（10–10000）。
// 红色 参数、绿色 未用参数“+”及直线；蓝色 经验拟合模型。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 748
#set page(width: W*1cm, height: 740 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let GR = rgb("#30A020")
#let BL = rgb("#2020D0")

#context canvas({
  draw.rect(P(0, 0), P(748, 740), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 680, 560)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("1", "2", "3", "4", "5", "6", "7", "8").enumerate() {
    let x = x0 + i * (x1 - x0) / 7
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), text(size: 8.5pt)[#t], anchor: "center")
  }
  for (i, t) in ("10", "100", "1000", "10000").enumerate() {
    let y = y1 - i * (y1 - y0) / 3
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), text(size: 8.5pt)[#t], anchor: "east")
  }
  draw.content(P(390, 650), [定义参数 / 未使用参数], anchor: "center")
  draw.content(P(38, 300), text(rotate(-90deg, reflow: true)[函数定义]), anchor: "center")
  // 两条线性下降曲线
  let X(n) = x0 + (n - 1) / 7 * (x1 - x0)
  let Y(v) = y1 - calc.ln(v / 10) / calc.ln(1000) * (y1 - y0)
  draw.line(P(X(1), Y(25000)), P(X(8), Y(500)), stroke: 1.6pt + RD)
  draw.line(P(X(1), Y(11000)), P(X(8), Y(6)), stroke: 1.6pt + GR)
  draw.line(P(X(1), Y(5600)), P(X(8), Y(3)), stroke: 1.6pt + BL)
  for k in range(2) {
    let col = (RD, GR).at(k)
    for i in range(8) {
      let n = i + 1
      let v = if k == 0 { 26000 * calc.exp(-0.47 * (n - 1)) } else { 13000 * calc.exp(-0.68 * (n - 1)) }
      v = v * (0.55 + 0.9 * calc.sin(i * 2.1 + k * 3) * calc.sin(i * 2.1 + k * 3))
      v = calc.max(1, v)
      let px = X(n); let py = Y(v)
      draw.line(P(px - 6, py), P(px + 6, py), stroke: 1.2pt + col)
      draw.line(P(px, py - 6), P(px, py + 6), stroke: 1.2pt + col)
    }
  }
  for (k, lab) in ("参数", "未用参数", "经验拟合模型").enumerate() {
    let ly = 420 + k * 40
    draw.rect(P(170, ly - 14), P(194, ly + 4), fill: (RD, GR, BL).at(k), stroke: 0.6pt + K)
    draw.content(P(202, ly - 5), text(size: 9pt)[#lab], anchor: "west")
  }
})
