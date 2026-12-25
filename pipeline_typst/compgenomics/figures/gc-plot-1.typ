// CTCF Replicate 1：1kb 窗口 GC 含量与 log10(cpm+1) 散点图（ggplot2 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 46), text(size: 7.4pt)[CTCF 重复 1], anchor: "center")
  let x0 = 90
  let x1 = 940
  let y0 = 66
  let y1 = 882
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.0pt + rgb("#444444"))
  let px(v) = x0 + (x1 - x0) * (v + 0.007) / 0.205
  let py(v) = y1 - (y1 - y0) * (v + 0.15) / 3.95
  // 网格
  for v in (0.00, 0.05, 0.10, 0.15, 0.20) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 0.9pt + rgb("#e0e0e0"))
  }
  for v in (0, 1, 2, 3) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 0.9pt + rgb("#e0e0e0"))
  }
  // 散点：底部大量 0 值；若干离散水平带（log 计数取整）；上方云团
  for i in range(520) {
    let g = 0.015 + 0.14 * calc.pow(rnd(i, 1), 0.85)
    let base = 0.0 + 0.4 * rnd(i, 2)
    let v = if g > 0.02 and g < 0.12 { base + 1.55 + 1.4 * rnd(i, 3) } else { base + 0.2 * rnd(i, 3) }
    // 离散带
    let band = calc.round(v * 5) / 5
    let vv = if rnd(i, 4) > 0.4 { band } else { v }
    draw.circle(P(px(g), py(calc.min(3.55, vv))), radius: 6 * u, fill: rgb(0, 0, 0, 60), stroke: 0.7pt + rgb(0, 0, 0, 140))
  }
  // 水平离散带（0, 1, 1.3, 1.5, 1.6, 1.7, 1.8, 2.0 等）
  for (v, gmax) in ((0.0, 0.175), (1.0, 0.125), (1.3, 0.115), (1.5, 0.113), (1.6, 0.11), (1.7, 0.103), (1.8, 0.10), (2.0, 0.095)) {
    for i in range(60) {
      let g = 0.005 + gmax * rnd(i, 5 + int(v * 10))
      draw.circle(P(px(g), py(v)), radius: 5 * u, fill: rgb(0, 0, 0, 80), stroke: none)
    }
  }
  // 坐标刻度
  for v in (0.00, 0.05, 0.10, 0.15) {
    draw.line(P(px(v), y1), P(px(v), y1 + 10), stroke: 0.9pt + black)
    draw.content(P(px(v), y1 + 34), text(size: 5.3pt)[#v], anchor: "center")
  }
  for v in (0, 1, 2, 3) {
    draw.line(P(x0 - 10, py(v)), P(x0, py(v)), stroke: 0.9pt + black)
    draw.content(P(x0 - 20, py(v)), text(size: 5.3pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(40, 450), text(size: 6.4pt, rot(-90deg, reflow: true)[log10( cpm + 1 )]), anchor: "center")
  draw.content(P(520, 940), text(size: 6.4pt)[1 kb 窗口的 GC 含量], anchor: "center")
})
