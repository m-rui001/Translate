// 不同聚类数 k 下的平均轮廓宽度折线图（base R graphics 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
// 数据：k -> 平均轮廓宽度
#let data = ((2, 0.302), (3, 0.343), (4, 0.346), (5, 0.223), (6, 0.221), (7, 0.228))
#let x0 = 160
#let x1 = 860
#let y0 = 60
#let y1 = 780
// 映射 k=2..7 -> x 0.25..0.92 of 框；y 0.22..0.35
#let px(v) = x0 + (v - 2) / 5 * (x1 - x0)
#let py(v) = y1 - (v - 0.215) / (0.355 - 0.215) * (y1 - y0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 2.2pt + black)
  // 折线
  for i in range(data.len() - 1) {
    draw.line(P(px(data.at(i).at(0)), py(data.at(i).at(1))), P(px(data.at(i + 1).at(0)), py(data.at(i + 1).at(1))), stroke: 2.0pt + black)
  }
  // 数据点
  for (k, v) in data {
    draw.circle(P(px(k), py(v)), radius: 8.5 * u, fill: black, stroke: none)
  }
  // 坐标刻度
  for k in (2, 3, 4, 5, 6, 7) {
    draw.line(P(px(k), y1), P(px(k), y1 - 18), stroke: 2.0pt + black)
    draw.content(P(px(k), y1 + 36), text(size: 11.3pt)[#k], anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 900), text(size: 12.8pt)[k], anchor: "center")
  for v in (0.24, 0.26, 0.28, 0.30, 0.32, 0.34) {
    draw.line(P(x0, py(v)), P(x0 + 18, py(v)), stroke: 2.0pt + black)
    draw.content(P(x0 - 52, py(v)), text(size: 10.6pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(34, (y0 + y1) / 2), text(size: 12.0pt, rot(-90deg, reflow: true)[平均轮廓值]), anchor: "center")
})
