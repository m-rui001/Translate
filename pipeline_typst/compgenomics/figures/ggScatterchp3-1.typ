// 两列数值的散点图（ggplot2 风格，黑色实心点）。原图 960×960。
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
  let x0 = 80
  let x1 = 936
  let y0 = 20
  let y1 = 852
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  let px(v) = x0 + (x1 - x0) * (v + 2.8) / 5.2
  let py(v) = y1 - (y1 - y0) * (v + 2.65) / 5.1
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 1.2pt + white)
    draw.line(P(px(v), y1), P(px(v), y1 + 8), stroke: 0.9pt + black)
    draw.content(P(px(v), y1 + 26), text(size: 14pt)[#v], anchor: "center")
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 1.2pt + white)
    draw.line(P(x0 - 6, py(v)), P(x0, py(v)), stroke: 0.9pt + black)
    draw.content(P(x0 - 16, py(v)), text(size: 14pt)[#v], anchor: "east")
  }
  // 约 55 个随机散点（覆盖 x∈[-2.4,1.9], y∈[-2.2,2.2]）
  for i in range(56) {
    let x = -2.5 + 4.4 * rnd(i, 1)
    let y = -2.2 + 4.4 * rnd(i, 2)
    draw.circle(P(px(x), py(y)), radius: 6 * u, fill: black, stroke: none)
  }
  // 原图中几个显著的边界点
  for (x, y) in ((-2.42, 0.15), (-2.0, 0.03), (-1.55, 1.31), (-1.38, 1.42), (-1.3, 0.99), (-0.33, 2.12), (-0.4, 1.52), (0.36, 1.72), (0.62, 0.79), (0.88, 0.45), (1.22, -1.2), (1.45, -1.6)) {
    draw.circle(P(px(x), py(y)), radius: 6 * u, fill: black, stroke: none)
  }
  draw.content(P(32, 450), text(size: 16pt, rot(-90deg, reflow: true)[列 2]), anchor: "center")
  draw.content(P(510, 922), text(size: 16pt)[列 1], anchor: "center")
})
