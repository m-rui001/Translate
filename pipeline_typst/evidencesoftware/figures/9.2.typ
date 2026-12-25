// =====================================================================
// 图 9.2 —— 八个笑话及拟合的双指数模型（4200e^(−0.09J) + 650e^(−0.02J)）
// 原图：figures/9.2.png（749×700 px）
// 横轴：已评级笑话（10–120）；纵轴：被试者（20–10000，对数）。
// 青色“+”为观测量；红线为双指数拟合曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 749
#set page(width: W*1cm, height: 700 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D04040")
#let CY = rgb("#20A0B0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 1.7) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(749, 700), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 50, 700, 560)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("20", "40", "60", "80", "100", "120").enumerate() {
    let x = x0 + (if i < 5 { (20 + i * 20 - 10) / 110 } else { 1 }) * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 7), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#t], anchor: "center")
  }
  // y 对数刻度 20..10000
  for (i, t) in ("20", "50", "100", "500", "1000", "5000", "10000").enumerate() {
    let lv = calc.log(20) + (calc.log(10000) - calc.log(20)) * i / 6
    let y = y1 - (lv - calc.log(20)) / (calc.log(10000) - calc.log(20)) * (y1 - y0)
    draw.line(P(x0 - 7, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 12, y), [#t], anchor: "east")
  }
  let fx(j) = 4200 * calc.exp(-0.09 * j) + 650 * calc.exp(-0.02 * j)
  let Y(v) = {
    let lv = calc.ln(calc.max(v, 20))
    y1 - (lv - calc.ln(20)) / (calc.ln(10000) - calc.ln(20)) * (y1 - y0)
  }
  let pts = ()
  for i in range(56) {
    let j = 10 + i * 2
    pts.push(P(x0 + (j - 10) / 110 * (x1 - x0), Y(fx(j))))
  }
  for i in range(55) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.8pt + RD) }
  for i in range(88) {
    let j = 10 + i * 1.25
    let v = fx(j) * (0.72 + 0.56 * rnd(i + 2))
    let px = x0 + (j - 10) / 110 * (x1 - x0)
    let py = Y(v)
    draw.line(P(px - 5.5, py), P(px + 5.5, py), stroke: 1.2pt + CY)
    draw.line(P(px, py - 5.5), P(px, py + 5.5), stroke: 1.2pt + CY)
  }
  // 右上角离群点
  draw.line(P(x1 - 5.5, Y(2500)), P(x1 + 5.5, Y(2500)), stroke: 1.2pt + CY)
  draw.line(P(x1, Y(2500) - 5.5), P(x1, Y(2500) + 5.5), stroke: 1.2pt + CY)
  draw.content(P(400, 640), [已评级笑话], anchor: "center")
  draw.content(P(20, 305), text(rotate(-90deg, reflow: true)[被试者]), anchor: "center")
})
