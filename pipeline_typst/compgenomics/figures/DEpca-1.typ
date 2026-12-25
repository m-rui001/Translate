// 基于前 500 个高变基因的样本主成分分析图（PC1 90.48%，PC2 2.27%）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  let x0 = 160
  let x1 = 790
  let y0 = 97
  let y1 = 787
  // 数据坐标：PC1 ∈ [-60, 90]，PC2 ∈ [-800, 1500]
  let px(v) = x0 + (x1 - x0) * (v + 60) / 150
  let py(v) = y1 - (y1 - y0) * (v + 800) / 2000
  for v in (-60, -30, 0, 30, 60, 90) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 0.6pt + rgb("#e0e0e0"))
  }
  for v in (-800, -400, 0, 400, 800, 1200) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 0.6pt + rgb("#e0e0e0"))
  }
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.9pt + black)
  // CASE 样本（红）
  let cases = ((-56, 1100, "CASE_1"), (-45, 750, "CASE_2"), (-47, 400, "CASE_3"), (-42, -300, "CASE_4"), (-38, -550, "CASE_5"))
  for (x, y, lab) in cases {
    draw.circle(P(px(x), py(y)), radius: 5.5 * u, fill: rgb("#e45756"), stroke: none)
    draw.content(P(px(x) - 12, py(y)), text(size: 9pt)[#lab], anchor: "east")
  }
  // CTRL 样本（青）
  let ctrls = ((40, -500, "CTRL_1"), (56, -250, "CTRL_2"), (64, 0, "CTRL_3"), (72, 200, "CTRL_4"), (80, -100, "CTRL_5"))
  for (x, y, lab) in ctrls {
    draw.circle(P(px(x), py(y)), radius: 5.5 * u, fill: rgb("#1fa8a0"), stroke: none)
    draw.content(P(px(x) + 12, py(y)), text(size: 9pt)[#lab], anchor: "west")
  }
  for v in (-60, -30, 0, 30, 60, 90) {
    draw.line(P(px(v), y1), P(px(v), y1 + 6), stroke: 0.8pt + black)
    draw.content(P(px(v), y1 + 22), text(size: 11pt)[#v], anchor: "center")
  }
  for v in (-800, -400, 0, 400, 800, 1200) {
    draw.line(P(x0 - 6, py(v)), P(x0, py(v)), stroke: 0.8pt + black)
    draw.content(P(x0 - 14, py(v)), text(size: 11pt)[#v], anchor: "east")
  }
  draw.content(P(46, 442), text(size: 12pt, rot(-90deg, reflow: true)[PC2：2.27% 方差]), anchor: "center")
  draw.content(P(475, 854), text(size: 12pt)[PC1：90.48% 方差], anchor: "center")
})
