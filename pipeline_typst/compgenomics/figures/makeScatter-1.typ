// 随机样本散点图（base R graphics 风格，空心圆点）。原图 960×960。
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
  draw.content(P(520, 90), text(size: 8.5pt, weight: "bold")[随机样本的散点图], anchor: "center")
  let x0 = 158
  let x1 = 878
  let y0 = 158
  let y1 = 764
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.4pt + black)
  // 数据坐标：x ∈ [-2.8, 2.0]，y ∈ [-2.3, 2.3]
  let px(v) = x0 + (x1 - x0) * (v + 2.8) / 4.8
  let py(v) = y1 - (y1 - y0) * (v + 2.3) / 4.6
  for i in range(54) {
    let x = -2.5 + 4.3 * rnd(i, 1)
    let y = -2.1 + 4.3 * rnd(i, 2)
    draw.circle(P(px(x), py(y)), radius: 8 * u, fill: white, stroke: 1.5pt + black)
  }
  // 原图中的若干特征点
  for (x, y) in ((-2.4, 0.16), (-2.0, 0.03), (-1.48, 1.31), (-1.38, 1.42), (-1.28, 0.99), (-0.42, 2.12),
    (-0.38, 1.52), (0.36, 1.72), (0.62, 0.79), (0.88, 0.45), (1.22, -1.2), (1.45, -1.58), (-1.5, -0.9), (-0.3, -2.15)) {
    draw.circle(P(px(x), py(y)), radius: 8 * u, fill: white, stroke: 1.5pt + black)
  }
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(px(v), y1), P(px(v), y1 + 14), stroke: 1.6pt + black)
    draw.content(P(px(v), y1 + 42), text(size: 6.7pt)[#v], anchor: "center")
  }
  for v in (-2, -1, 0, 1, 2) {
    draw.line(P(x0 - 14, py(v)), P(x0, py(v)), stroke: 1.6pt + black)
    draw.content(P(x0 - 32, py(v)), text(size: 6.7pt, rot(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(44, 460), text(size: 7.1pt, rot(-90deg, reflow: true)[y 值]), anchor: "center")
  draw.content(P(520, 900), text(size: 7.1pt)[x 值], anchor: "center")
})
