// =====================================================================
// 图 7.48 —— 代码总计与动态代码量关系（对数坐标，三类计数）
// 原图：figures/7.48.png（756×748 px）
// 横轴：总计（50–50000）；纵轴：动态（5–5000）。
// 红色“方法”、绿色“LOC”、蓝色“语句”散点 + 各自拟合直线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 756
#set page(width: W*1cm, height: 748 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let GR = rgb("#30A020")
#let BL = rgb("#2020D0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 5.2) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(756, 748), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 700, 580)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("50", "500", "5000", "50000").enumerate() {
    let x = x0 + i * (x1 - x0) / 3
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#t], anchor: "center")
  }
  for (i, t) in ("5", "10", "20", "50", "100", "200", "500", "1000", "2000", "5000").enumerate() {
    let y = y1 - i * (y1 - y0) / 9
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), [#t], anchor: "east")
  }
  draw.content(P(400, 650), [总计], anchor: "center")
  draw.content(P(38, 310), text(rotate(-90deg, reflow: true)[动态]), anchor: "center")
  // 三组散点与拟合线
  for (k, col) in (RD, GR, BL).enumerate() {
    let off = k * 0.25
    let line_pts = ()
    for i in range(31) {
      let t = i / 30
      let lx = t * 3
      let ly = 0.35 + lx * 0.9 + off - 0.75
      line_pts.push(P(x0 + lx / 3 * (x1 - x0), y1 - calc.max(0, calc.min(1, ly / 3)) * (y1 - y0)))
    }
    for i in range(30) { draw.line(line_pts.at(i), line_pts.at(i + 1), stroke: 1.6pt + col) }
    for i in range(26) {
      let t = 0.02 + 0.95 * rnd(i + k * 300)
      let lx = t * 3
      let ly = 0.35 + lx * 0.9 + off - 0.75 + 0.35 * (rnd(i + k * 200 + 5) - 0.5)
      let px = x0 + lx / 3 * (x1 - x0)
      let py = y1 - calc.max(0, calc.min(1, ly / 3)) * (y1 - y0)
      draw.line(P(px - 5, py), P(px + 5, py), stroke: 1.15pt + col)
      draw.line(P(px, py - 5), P(px, py + 5), stroke: 1.15pt + col)
    }
  }
  // 图例
  for (k, lab) in ("方法", "LOC", "语句").enumerate() {
    let ly = 450 + k * 45
    draw.rect(P(480, ly - 16), P(504, ly + 4), fill: (RD, GR, BL).at(k), stroke: 0.8pt + K)
    draw.content(P(512, ly - 6), text(size: 10pt)[#lab], anchor: "west")
  }
})
