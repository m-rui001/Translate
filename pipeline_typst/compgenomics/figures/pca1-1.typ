// CpG 甲基化 PCA 散点图：PC1 vs PC2，显示 4 个样本（test1/test2/ctrl1/ctrl2）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let x0 = 160
#let x1 = 880
#let y0 = 180
#let y1 = 760
// 坐标映射
#let px(v) = x0 + (v + 30) / 60 * (x1 - x0)
#let py(v) = y0 + (20 - v) / 60 * (y1 - y0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 标题
  draw.content(P(480, 82), text(size: 12.0pt, weight: "bold")[CpG 甲基化 PCA 分析], anchor: "center")
  // 坐标框与刻度
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), P(x0, y0), stroke: 1.8pt + black)
  for v in (-30, -20, -10, 0, 10, 20) {
    draw.line(P(px(v), y0), P(px(v), y0 - 20), stroke: 1.6pt + black)
    draw.content(P(px(v), y0 + 48), text(size: 9.6pt)[#v], anchor: "center")
  }
  for v in (-30, -20, -10, 0, 10, 20) {
    draw.line(P(x0, py(v)), P(x0 + 20, py(v)), stroke: 1.6pt + black)
    draw.content(P(x0 - 32, py(v)), text(size: 9.6pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.content(P(520, 880), text(size: 10.6pt)[PC1], anchor: "center")
  draw.content(P(42, 470), text(size: 10.6pt, rot(-90deg, reflow: true)[PC2]), anchor: "center")
  // 样本点与标签（test 为蓝色，ctrl 为红色）
  let pts = (
    (-17.5, 10.8, "test1", blue),
    (-8.6, -14.8, "test2", blue),
    (13.2, 7.0, "ctrl2", red),
    (14.0, -1.0, "ctrl1", red),
  )
  for (x, y, lab, col) in pts {
    draw.circle(P(px(x), py(y)), radius: 5.5 * u, stroke: 2.4pt + col, fill: white)
    draw.content(P(px(x) + 20, py(y)), text(size: 7.8pt, fill: col)[#lab], anchor: "west")
  }
})
