// =====================================================================
// 图 7.61 —— 操作扩展与数据扩展的分布（对数坐标）
// 原图：figures/7.61.png（761×754 px）
// 横轴：数据扩展（1–100）；纵轴：操作扩展（1–100）。
// 青色“+”散点 + 红色平滑上升曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 761
#set page(width: W*1cm, height: 754 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let CY = rgb("#20C0C0")
#let RD = rgb("#D02020")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 7.1) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(761, 754), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 680, 590)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("1", "2", "5", "10", "20", "50", "100").enumerate() {
    let x = x0 + i * (x1 - x0) / 6
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), text(size: 8.5pt)[#t], anchor: "center")
  }
  for (i, t) in ("1", "2", "5", "10", "20", "50", "100").enumerate() {
    let y = y1 - i * (y1 - y0) / 6
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), text(size: 8.5pt)[#t], anchor: "east")
  }
  draw.content(P(390, 670), [数据扩展], anchor: "center")
  draw.content(P(36, 315), text(rotate(-90deg, reflow: true)[操作扩展]), anchor: "center")
  // 青色散点
  for i in range(260) {
    let lx = rnd(i + 1) * 2
    let ly = calc.max(0, calc.min(2, 0.25 + lx * 0.85 + 0.5 * rnd(i + 200)))
    let px = x0 + lx / 2 * (x1 - x0)
    let py = y1 - ly / 2 * (y1 - y0)
    draw.line(P(px - 5, py), P(px + 5, py), stroke: 1pt + CY)
    draw.line(P(px, py - 5), P(px, py + 5), stroke: 1pt + CY)
  }
  // 红色曲线（曲线上翘）
  let pts = ()
  for i in range(41) {
    let t = i / 40
    let lv = 0.35 + 0.2 * t + 1.2 * calc.pow(t, 3)
    pts.push(P(x0 + t * (x1 - x0), y1 - calc.min(1, lv / 2) * (y1 - y0)))
  }
  for i in range(40) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.8pt + RD) }
})
