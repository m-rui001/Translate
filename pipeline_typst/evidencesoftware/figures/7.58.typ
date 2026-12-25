// =====================================================================
// 图 7.58 —— 项目规模（方法调用数）与不同 API 方法数的分布（对数坐标）
// 原图：figures/7.58.png（747×744 px）
// 横轴：项目规模（方法调用，10–100000）；纵轴：API 方法（不同，1–10000）。
// 青色“+”散点云 + 红色幂律拟合线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 747
#set page(width: W*1cm, height: 744 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let CY = rgb("#20D0D0")
#let RD = rgb("#D02020")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 9.1) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(747, 744), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 680, 580)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("10", "100", "1000", "10000", "100000").enumerate() {
    let x = x0 + i * (x1 - x0) / 4
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#t], anchor: "center")
  }
  for (i, t) in ("1", "10", "100", "1000", "10000").enumerate() {
    let y = y1 - i * (y1 - y0) / 4
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), [#t], anchor: "east")
  }
  draw.content(P(390, 660), [项目规模（方法调用）], anchor: "center")
  draw.content(P(38, 310), text(rotate(-90deg, reflow: true)[API 方法（不同）]), anchor: "center")
  // 散点云：沿对角线对数正态分布
  for i in range(420) {
    let t = 0.05 + 0.9 * rnd(i + 2)
    let lx = t * 4
    let ly = calc.max(0, calc.min(4, 0.4 + 0.82 * lx + 0.75 * (rnd(i + 300) - 0.5)))
    let px = x0 + lx / 4 * (x1 - x0)
    let py = y1 - ly / 4 * (y1 - y0)
    draw.line(P(px - 5, py), P(px + 5, py), stroke: 1pt + CY)
    draw.line(P(px, py - 5), P(px, py + 5), stroke: 1pt + CY)
  }
  // 拟合线
  draw.line(P(x0 + 0.05 * (x1 - x0), y1 - 0.75 / 4 * (y1 - y0)), P(x0 + 0.95 * (x1 - x0), y1 - 3.55 / 4 * (y1 - y0)), stroke: 1.7pt + RD)
})
