// RNA-seq 两个基因在未处理/处理条件下的归一化计数（分面点图，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12cm, height: 8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 12.0 / 480
// y 轴为对数刻度：300→250px，500→200px，1000→140px（示意性 log10 映射）
#let Y(v) = 250 - (calc.log(v / 300, base: 10)) * 110 / 0.5229
#context canvas({
  bg(u, 480, 320)
  // 两个分面面板
  gpanel(u, 55, 42, 232, 268, fill: rgb("#EBEBEB"))
  gpanel(u, 268, 42, 445, 268, fill: rgb("#EBEBEB"))
  // 分面标题条
  draw.rect(P(u, 55, 16), P(u, 232, 42), fill: rgb("#D9D9D9"), stroke: none)
  draw.rect(P(u, 268, 16), P(u, 445, 42), fill: rgb("#D9D9D9"), stroke: none)
  txt(u, 143, 29, "FBgn0053926", size: 10pt)
  txt(u, 356, 29, "FBgn0260933", size: 10pt)
  // 左侧 y 轴刻度
  for (yy, lab) in ((Y(300), "300"), (Y(500), "500"), (Y(1000), "1000")) {
    txt(u, 47, yy, lab, size: 9pt, anchor: "east")
    ln(u, 52, yy, 55, yy, stroke: 0.6pt + rgb("#333333"))
  }
  txtr(u, 18, 155, "normalized count", size: 11pt)
  // x 轴分类
  for (xx, lab) in ((100, "对照组"), (188, "处理组"), (312, "对照组"), (400, "处理组")) {
    txt(u, xx + 14, 278, lab, size: 10pt)
  }
  // 左分面：绿色基因，未处理 4 点、处理 3 点
  let green = rgb("#41A62A")
  let yd = (230, 710, 820, 870); let yr = (830, 1030, 1070)
  for (k, v) in yd.enumerate() { dot(u, 84 + k * 12, Y(v), r: 5.2, fill: green) }
  for (k, v) in yr.enumerate() { dot(u, 170 + k * 13, Y(v), r: 6.5, fill: green) }
  // 右分面：蓝色基因，未处理 4 点、处理 4 点
  let blue = rgb("#2C6FBB")
  let yd2 = (600, 630, 660, 710); let yr2 = (860, 950, 1010, 1050)
  for (k, v) in yd2.enumerate() { dot(u, 298 + k * 12, Y(v), r: 5.2, fill: blue) }
  for (k, v) in yr2.enumerate() { dot(u, 382 + k * 12, Y(v), r: 6.0, fill: blue) }
})
