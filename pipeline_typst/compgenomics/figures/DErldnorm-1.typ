// 前 500 个高变基因的 PCA 图（PC1 84% 方差，CASE/CTRL 分组）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 98
  let x1 = 760
  let y0 = 97
  let y1 = 787
  // 数据坐标：PC1 ∈ [-60, 60]，PC2 ∈ [-50, 50]
  let px(v) = x0 + (x1 - x0) * (v + 60) / 120
  let py(v) = y1 - (y1 - y0) * (v + 50) / 100
  for v in (-50, -25, 0, 25, 50) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 0.6pt + rgb("#e0e0e0"))
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 0.6pt + rgb("#e0e0e0"))
  }
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.9pt + black)
  // CASE 组（红）
  let cases = ((-47, 26), (-48, 6), (-44, -11), (-42, -14), (-38, -13))
  for (x, y) in cases {
    draw.circle(P(px(x), py(y)), radius: 8 * u, fill: rgb("#e45756"), stroke: none)
  }
  // CTRL 组（青）
  let ctrls = ((40, -5), (42, 0), (43, 1), (44, -1), (45, 3))
  for (x, y) in ctrls {
    draw.circle(P(px(x), py(y)), radius: 8 * u, fill: rgb("#1fa8a0"), stroke: none)
  }
  for v in (-50, -25, 0, 25, 50) {
    draw.line(P(px(v), y1), P(px(v), y1 + 6), stroke: 0.8pt + black)
    draw.content(P(px(v), y1 + 22), text(size: 11pt)[#v], anchor: "center")
    draw.line(P(x0 - 6, py(v)), P(x0, py(v)), stroke: 0.8pt + black)
    draw.content(P(x0 - 14, py(v)), text(size: 11pt)[#v], anchor: "east")
  }
  draw.content(P(26, 442), text(size: 12pt, rot(-90deg, reflow: true)[PC2：5% 方差]), anchor: "center")
  draw.content(P(430, 854), text(size: 12pt)[PC1：84% 方差], anchor: "center")
  // 图例
  draw.content(P(810, 400), text(size: 12pt)[分组], anchor: "west")
  draw.circle(P(830, 500), radius: 8 * u, fill: rgb("#e45756"), stroke: none)
  draw.content(P(855, 500), text(size: 11pt)[CASE], anchor: "west")
  draw.circle(P(830, 600), radius: 8 * u, fill: rgb("#1fa8a0"), stroke: none)
  draw.content(P(855, 600), text(size: 11pt)[CTRL], anchor: "west")
})
