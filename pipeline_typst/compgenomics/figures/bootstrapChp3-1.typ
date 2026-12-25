// bootstrap 样本均值的直方图，红色竖线标出置信区间/观测区间。原图 979×960。
#set page(width: 12cm, height: 11.767cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 979
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(979, 960), fill: white, stroke: none)
  draw.content(P(489, 48), text(size: 16pt, weight: "bold")[Histogram of boot.means[, 1]], anchor: "center")
  let x0 = 140
  let x1 = 920
  let y0 = 82
  let y1 = 840
  let px(v) = x0 + (x1 - x0) * (v - 17.8) / 5.6
  let py(v) = y1 - (y1 - y0) * v / 260
  // 直方图柱（近似正态，17–23 之间）
  for i in range(56) {
    let v = 17.9 + i * 0.1
    let h = 245 * calc.exp(-calc.pow((v - 20.5) / 0.98, 2)) + 6 * rnd(i, 1)
    draw.rect(P(px(v - 0.05), py(h)), P(px(v + 0.05), py(0)), fill: rgb("#f0f0f0"), stroke: 0.9pt + rgb("#333333"))
  }
  // 红色竖线
  draw.line(P(px(19.055), py(0)), P(px(19.055), py(250)), stroke: 2.2pt + rgb("#e01010"))
  draw.line(P(px(22.014), py(0)), P(px(22.014), py(250)), stroke: 2.2pt + rgb("#e01010"))
  // 坐标轴
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.0pt + black)
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.0pt + black)
  for v in (18, 19, 20, 21, 22, 23) {
    draw.line(P(px(v), y1), P(px(v), y1 + 10), stroke: 0.9pt + black)
    draw.content(P(px(v), y1 + 32), text(size: 13pt)[#v], anchor: "center")
  }
  for v in (0, 50, 100, 150, 200, 250) {
    draw.line(P(x0 - 10, py(v)), P(x0, py(v)), stroke: 0.9pt + black)
    draw.content(P(x0 - 22, py(v)), text(size: 13pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(34, 460), text(size: 14pt, rot(-90deg, reflow: true)[Frequency]), anchor: "center")
  draw.content(P(530, 930), text(size: 14pt)[boot.means[, 1]], anchor: "center")
})
