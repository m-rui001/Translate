// =====================================================================
// 图 7.47 —— 滞后 0–100 的自相关函数（ACF）条形图
// 原图：figures/7.47.png（760×748 px）
// 横轴：滞后（调用 j0）；纵轴：ACF（0–1）。棕色细竖线 + 蓝色圆点；
// 大滞后处（20、40、60、80、100）存在周期性高峰，其余快速衰减。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 760
#set page(width: W*1cm, height: 748 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")
#let BR = rgb("#C07040")
#let BL = rgb("#2040D0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 7.7) * 43758.5453; v - calc.floor(v) }

#context canvas({
  draw.rect(P(0, 0), P(760, 748), fill: white, stroke: none)
  let (x0, y0, x1, y1) = (100, 50, 700, 580)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.1pt + K)
  draw.line(P(x0, y1), P(x1, y0 + 20), stroke: 1.1pt + K)
  for (i, t) in ("0", "20", "40", "60", "80", "100").enumerate() {
    let x = x0 + i * (x1 - x0) / 5
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt + K)
    draw.content(P(x, y1 + 24), [#t], anchor: "center")
  }
  for (i, t) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
    let y = y1 - i * (y1 - y0) / 5
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt + K)
    draw.content(P(x0 - 10, y), [#t], anchor: "east")
  }
  draw.content(P(400, 640), [滞后（调用 j0）], anchor: "center")
  draw.content(P(36, 315), text(rotate(-90deg, reflow: true)[ACF]), anchor: "center")
  for i in range(101) {
    let x = x0 + i * (x1 - x0) / 100
    let v = if i == 0 { 1.0 } else if i == 20 or i == 40 or i == 60 or i == 80 or i == 100 { 0.98 } else { 0.12 * calc.exp(-i / 12) * (0.5 + 0.8 * rnd(i + 3)) * (if i == 1 { 1.4 } else { 1 }) }
    let y = y1 - v * (y1 - y0)
    draw.line(P(x, y1), P(x, y), stroke: 0.9pt + BR)
    draw.circle(P(x, y), radius: 2.5 * u, fill: BL, stroke: none)
  }
})
