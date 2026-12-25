// =====================================================================
// 图 7.59 —— 调用总数与传递回调的调用数（对数坐标）
// 原图：figures/7.59.png（748×760 px）
// 横轴：调用总数（50–50000）；纵轴：传递回调的调用（5–10000）。
// 红色 所有回调、青色 匿名回调：“+”散点及各自拟合直线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 748
#set page(width: W*1cm, height: 760 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let CY = rgb("#20C0C0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 2.6) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(748, 760), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 680, 590)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("50", "500", "5000", "50000").enumerate() {
    let x = x0 + i * (x1 - x0) / 3
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#t], anchor: "center")
  }
  for (i, t) in ("5", "10", "50", "100", "500", "1000", "5000", "10000").enumerate() {
    let y = y1 - i * (y1 - y0) / 7
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), [#t], anchor: "east")
  }
  draw.content(P(390, 670), [调用总数], anchor: "center")
  draw.content(P(36, 315), text(rotate(-90deg, reflow: true)[传递回调的调用]), anchor: "center")
  // 红色（上层）与青色（下层）散点与拟合线
  for (k, col) in (RD, CY).enumerate() {
    let off = if k == 0 { 0.55 } else { 0.0 }
    for i in range(85) {
      let t = 0.03 + 0.94 * rnd(i + k * 500)
      let lx = t * 3
      let ly = calc.max(0, calc.min(3, off + 0.85 * lx + 0.45 * (rnd(i + k * 200) - 0.5)))
      let px = x0 + lx / 3 * (x1 - x0)
      let py = y1 - ly / 3 * (y1 - y0)
      draw.line(P(px - 5, py), P(px + 5, py), stroke: 1.2pt + col)
      draw.line(P(px, py - 5), P(px, py + 5), stroke: 1.2pt + col)
    }
    draw.line(P(x0, y1 - off / 3 * (y1 - y0)), P(x1, y0 + (1 - off) * 0.3 * (y1 - y0) * (if k == 0 { 0.85 } else { 1.1 })), stroke: 1.6pt + col)
  }
  for (k, lab) in ("所有回调", "匿名回调").enumerate() {
    let ly = 60 + k * 45
    draw.rect(P(430, ly - 16), P(454, ly + 4), fill: (RD, CY).at(k), stroke: 0.8pt + K)
    draw.content(P(462, ly - 6), text(size: 10pt)[#lab], anchor: "west")
  }
})
