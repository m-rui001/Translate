// =====================================================================
// 图 7.46 —— 读写次数分布（对数坐标，按位宽着色）
// 原图：figures/7.46.png（762×726 px）
// 横轴：读取（1–100000000）；纵轴：写入（1–100000000）。
// 颜色：8 位（红）、16 位（绿）、32 位（青）、更宽（紫）；黑色椭圆为 0.25/0.50/0.75 等高线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 762
#set page(width: W*1cm, height: 726 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let GR = rgb("#40A020")
#let CY = rgb("#20C0C0")
#let PUR = rgb("#8020C0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 3.9) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(762, 726), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (90, 30, 680, 600)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("1", "100", "10000", "1000000", "100000000").enumerate() {
    let x = x0 + i * (x1 - x0) / 4
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), text(size: 7.5pt)[#t], anchor: "center")
  }
  for (i, t) in ("1", "100", "10000", "1000000", "100000000").enumerate() {
    let y = y1 - i * (y1 - y0) / 4
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), text(size: 7.5pt)[#t], anchor: "east")
  }
  draw.content(P(385, 650), [读取], anchor: "center")
  draw.content(P(34, 315), text(rotate(-90deg, reflow: true)[写入]), anchor: "center")
  draw.line(P(x0, y1), P(x1, y0), stroke: 0.8pt + rgb("#888888"))
  // 散点云（对数坐标下沿对角线）
  for k in range(4) {
    let col = (RD, GR, CY, PUR).at(k)
    let n = if k == 2 { 220 } else if k == 3 { 90 } else { 40 }
    for i in range(n) {
      let t = 0.02 + 0.95 * rnd(i + k * 1000)
      let dev = (rnd(i + k * 777) - 0.5) * 1.6 * (1 - 0.4 * t)
      let lx = t * 8
      let ly = calc.max(0, calc.min(8, lx + dev))
      let px = x0 + lx / 8 * (x1 - x0)
      let py = y1 - ly / 8 * (y1 - y0)
      draw.line(P(px - 4, py), P(px + 4, py), stroke: 1pt + col)
      draw.line(P(px, py - 4), P(px, py + 4), stroke: 1pt + col)
    }
  }
  // 等高线椭圆（近似）
  for (cx, cy, rx, ry, lab) in ((150, 470, 55, 38, "0.75"), (250, 390, 85, 55, "0.50"), (380, 300, 130, 85, "0.25")) {
    let pts = ()
    for i in range(41) {
      let a = 6.283185 * i / 40
      pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    for i in range(40) { draw.line(pts.at(i), pts.at(i + 1), stroke: 1.5pt + K) }
    draw.content(P(cx, cy), text(size: 8pt)[#lab], anchor: "center")
  }
  // 图例
  for (k, lab) in ("8 位", "16 位", "32 位", "更宽").enumerate() {
    let ly = 55 + k * 24
    draw.rect(P(110, ly - 10), P(124, ly + 2), fill: (RD, GR, CY, PUR).at(k), stroke: 0.5pt + K)
    draw.content(P(130, ly - 6), text(size: 8pt)[#lab], anchor: "west")
  }
})
