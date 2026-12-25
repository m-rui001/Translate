// 各样本 reads 在基因组注释类别上的百分比堆叠柱状图（ggplot2 风格）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
// 图例颜色（自下而上：tss 品红、intron 蓝灰、intergenic 橙、exon 绿）
#let col-tss = rgb("#dc77c2")
#let col-intron = rgb("#7b85b5")
#let col-inter = rgb("#f37a5e")
#let col-exon = rgb("#58b894")
// 各样本（按原图从左到右）
#let samples = (
  "CTCF_r1", "CTCF_r2", "H3K27me3", "H3K36me3", "H3K4me1", "H3K4me3",
  "Input_r1", "Input_r2", "Input_r3", "Input_r4", "Input_r5",
  "SMC3_r1", "SMC3_r2", "ZNF143_r1", "ZNF143_r2",
)
// 逐样本的四段比例（tss, intron, intergenic, exon），和为 1；近似取色块边界
#let fracs = (
  (0.05, 0.30, 0.61, 0.04), (0.045, 0.285, 0.64, 0.03), (0.04, 0.285, 0.66, 0.015),
  (0.035, 0.27, 0.685, 0.01), (0.02, 0.295, 0.675, 0.01), (0.075, 0.225, 0.68, 0.02),
  (0.02, 0.31, 0.665, 0.005), (0.017, 0.30, 0.675, 0.008), (0.028, 0.29, 0.675, 0.007),
  (0.022, 0.30, 0.67, 0.008), (0.025, 0.31, 0.655, 0.01), (0.027, 0.295, 0.665, 0.013),
  (0.027, 0.31, 0.655, 0.008), (0.065, 0.285, 0.62, 0.03), (0.045, 0.29, 0.645, 0.02),
)
#let x0 = 150
#let x1 = 730
#let y0 = 60
#let y1 = 750
#let py(v) = y1 - v * (y1 - y0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(470, 32), text(size: 9.6pt)[注释区域读段占比], anchor: "center")
  // 网格（4 条横向 0.25 间隔 + 每根柱中心竖线）
  for v in (0.25, 0.5, 0.75, 1.0) {
    draw.line(P(x0, py(v)), P(x1, py(v)), stroke: 1.8pt + rgb("#e8e8e8"))
  }
  let n = samples.len()
  let slot = (x1 - x0) / n
  let barw = 32
  for i in range(n) {
    let cx = x0 + slot * (i + 0.5)
    draw.line(P(cx, y0 + 2), P(cx, y1), stroke: 1.4pt + rgb("#f0f0f0"))
  }
  // 堆叠柱
  let cols = (col-tss, col-intron, col-inter, col-exon)
  for (i, fr) in fracs.enumerate() {
    let cx = x0 + slot * (i + 0.5)
    let xa = cx - barw / 2
    let yb = 0.0
    for (j, f) in fr.enumerate() {
      let ya = yb + f
      draw.rect(P(xa, py(ya)), P(xa + barw, py(yb)), fill: cols.at(j), stroke: none)
      yb = ya
    }
  }
  // 坐标框与刻度
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), P(x0, y0), stroke: 1.4pt + rgb("#333333"))
  for v in (0.0, 0.25, 0.5, 0.75, 1.0) {
    draw.line(P(x0, py(v)), P(x0 - 10, py(v)), stroke: 1.4pt + rgb("#333333"))
    draw.content(P(x0 - 18, py(v)), text(size: 8.9pt)[#v], anchor: "east")
  }
  for (i, s) in samples.enumerate() {
    let cx = x0 + slot * (i + 0.5)
    draw.line(P(cx, y1), P(cx, y1 + 10), stroke: 1.4pt + rgb("#333333"))
    draw.content(P(cx - 2, y1 + 20), text(size: 7.4pt, rot(-90deg, reflow: true)[#s]), anchor: "west")
  }
  draw.content(P((x0 + x1) / 2, 918), text(size: 12.0pt, weight: "bold")[Sample], anchor: "center")
  draw.content(P(42, (y0 + y1) / 2), text(size: 12.0pt, weight: "bold", rot(-90deg, reflow: true)[读段占比]), anchor: "center")
  // 图例
  draw.content(P(778, 300), text(size: 9.6pt)[注释], anchor: "west")
  let leg = (("exon", col-exon), ("intergenic", col-inter), ("intron", col-intron), ("tss", col-tss))
  for (i, (lab, col)) in leg.enumerate() {
    let yy = 345 + i * 62
    draw.rect(P(778, yy), P(822, yy + 44), fill: col, stroke: none)
    draw.content(P(834, yy + 15), text(size: 8.1pt)[#lab], anchor: "west")
  }
})
