// =====================================================================
// 图 7.57 —— 方法序列长度与使用次数的分布（对数坐标）
// 原图：figures/7.57.png（761×711 px）
// 横轴：用途 / 长度（1–5000）；纵轴：方法序列（1–10000）。
// 红色 序列使用、青色 序列长度（“+”散点与衰减线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 761
#set page(width: W*1cm, height: 711 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let RD = rgb("#D02020")
#let CY = rgb("#20B0C0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 4.7) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(761, 711), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 40, 660, 590)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.1pt + K)
  for (i, t) in ("1", "5", "50", "500", "5000").enumerate() {
    let x = x0 + i * (x1 - x0) / 4
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#t], anchor: "center")
  }
  for (i, t) in ("1", "10", "100", "1000", "10000").enumerate() {
    let y = y1 - i * (y1 - y0) / 4
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), [#t], anchor: "east")
  }
  draw.content(P(380, 660), [用途 / 长度], anchor: "center")
  draw.content(P(36, 315), text(rotate(-90deg, reflow: true)[方法序列]), anchor: "center")
  // 红色与青色散点（近似幂律云）
  for (k, col) in (RD, CY).enumerate() {
    let a = if k == 0 { 4.3 } else { 4.8 }
    let b = if k == 0 { -0.55 } else { -0.9 }
    for i in range(260) {
      let t = 0.02 + 0.96 * rnd(i + k * 1000)
      let lx = t * 3.7
      let ly = calc.max(0, calc.min(4, a + b * lx + 0.7 * (rnd(i + k * 500) - 0.5)))
      let px = x0 + lx / 3.7 * (x1 - x0)
      let py = y1 - ly / 4 * (y1 - y0)
      draw.line(P(px - 4, py), P(px + 4, py), stroke: 1pt + col)
      draw.line(P(px, py - 4), P(px, py + 4), stroke: 1pt + col)
    }
  }
  // 图例
  for (k, lab) in ("序列使用", "序列长度").enumerate() {
    let ly = 60 + k * 45
    draw.rect(P(480, ly - 16), P(504, ly + 4), fill: (RD, CY).at(k), stroke: 0.8pt + K)
    draw.content(P(512, ly - 6), text(size: 10pt)[#lab], anchor: "west")
  }
})
