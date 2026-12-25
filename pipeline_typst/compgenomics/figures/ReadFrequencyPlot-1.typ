// 两个样本中读段出现次数的比例分布（ggplot2 柱状图）。原图 960×576。
#set page(width: 13.4cm, height: 7.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 576), fill: white, stroke: none)
  let x0 = 118
  let x1 = 522
  let y0 = 18
  let y1 = 512
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#ebebeb"), stroke: none)
  // 坐标系：x 0..7，y 0..100
  let px(v) = x0 + (x1 - x0) * (v + 0.45) / 7.4
  let py(v) = y1 - (y1 - y0) * v / 104
  for v in (2, 4, 6) {
    draw.line(P(px(v), y0), P(px(v), y1), stroke: 1.0pt + white)
  }
  for v in (0, 25, 50, 75, 100) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 1.0pt + white)
  }
  // 每个出现次数的两组柱高（%）
  let red = rgb("#f8766d")
  let teal = rgb("#00bfc4")
  let data = (
    (1, 97.0, 97.5), (2, 2.8, 2.4), (3, 0.35, 0.3), (4, 0.08, 0.05),
    (5, 0.03, 0.02), (6, 0.01, 0.01), (7, 0.01, 0.01),
  )
  for (occ, r, t) in data {
    let bw = 0.38
    draw.rect(P(px(occ - 0.5 - bw / 2), py(r)), P(px(occ - 0.5 + bw / 2), py(0)), fill: red, stroke: none)
    draw.rect(P(px(occ - 0.5 + bw / 2), py(t)), P(px(occ - 0.5 + 3 * bw / 2), py(0)), fill: teal, stroke: none)
  }
  // 坐标轴刻度
  for v in (2, 4, 6) {
    draw.line(P(px(v), y1), P(px(v), y1 + 6), stroke: 0.8pt + black)
    draw.content(P(px(v), y1 + 22), text(size: 11pt)[#v], anchor: "center")
  }
  for v in (0, 25, 50, 75, 100) {
    draw.line(P(x0 - 6, py(v)), P(x0, py(v)), stroke: 0.8pt + black)
    draw.content(P(x0 - 12, py(v)), text(size: 11pt)[#v], anchor: "east")
  }
  draw.content(P(28, 268), text(size: 12pt, rot(-90deg, reflow: true)[读段占比（%）]), anchor: "center")
  draw.content(P(320, 560), text(size: 12pt)[出现次数], anchor: "center")
  // 图例
  draw.content(P(550, 180), text(size: 12pt)[Filename], anchor: "west")
  draw.rect(P(550, 214), P(584, 248), fill: red, stroke: none)
  draw.content(P(594, 231), text(size: 11pt)[ERR127302_1_subset.fastq.gz], anchor: "west")
  draw.rect(P(550, 268), P(584, 302), fill: teal, stroke: none)
  draw.content(P(594, 285), text(size: 11pt)[ERR127302_2_subset.fastq.gz], anchor: "west")
})
