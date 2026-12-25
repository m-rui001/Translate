// p 值堆叠密度：TN/FP/FN/TP 四类（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 17.9cm, height: 9.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 17.9 / 896
#let X(v) = 78 + v * 790
#let Y(v) = 416 - v * 350 / 62
#context canvas({
  bg(u, 896, 480)
  gpanel(u, 64, 12, 878, 430, gx: (X(0), X(0.25), X(0.5), X(0.75), X(1)), gy: (Y(0), Y(15), Y(30), Y(45), Y(60)))
  gaxis(u, 64, 12, 878, 430,
    xticks: ((X(0), "0.00"), (X(0.25), "0.25"), (X(0.5), "0.50"), (X(0.75), "0.75"), (X(1), "1.00")),
    yticks: ((Y(0), "0"), (Y(15), "15"), (Y(30), "30"), (Y(45), "45"), (Y(60), "60")),
    xlab: "p 值", ylab: "计数", xoff: 14, yoff: 8, xlab-off: 36, ylab-off: 44, tick: 12pt, lab: 15pt)
  let n = 200
  // 真阴性 TN（深蓝）：基底平带 0..1，高度 22
  for k in range(n) {
    let x0 = 78 + 790 * k / n; let x1 = 78 + 790 * (k + 1) / n - 0.3
    draw.rect(P(u, x0, Y(0)), P(u, x1, Y(22)), fill: rgb("#207CBB"), stroke: none)
  }
  // 假阳性 FP（浅蓝）：极左端小窄带
  for k in range(4) {
    let x0 = 78 + 790 * k / n; let x1 = 78 + 790 * (k + 1) / n - 0.3
    draw.rect(P(u, x0, Y(22)), P(u, x1, Y(22 + 38 * (1 - k / 4))), fill: rgb("#9ECAE1"), stroke: none)
  }
  // 真阳性 TP（红）：0 附近指数尖峰，叠加在 TN 之上
  for k in range(60) {
    let x = (k + 0.5) / n
    let h = 38 * calc.exp(-x / 0.026)
    let x0 = 78 + 790 * k / n; let x1 = 78 + 790 * (k + 1) / n - 0.3
    if h > 0.05 { draw.rect(P(u, x0, Y(22)), P(u, x1, Y(22 + h)), fill: rgb("#EF3B2C"), stroke: none) }
  }
  // 假阴性 FN（浅红）：随 p 增大而变厚，叠加在 TN 顶部
  for k in range(n) {
    let x = (k + 0.5) / n
    let h = 4.5 * x
    let x0 = 78 + 790 * k / n; let x1 = 78 + 790 * (k + 1) / n - 0.3
    draw.rect(P(u, x0, Y(22)), P(u, x1, Y(22 + h)), fill: rgb("#FF9F9E"), stroke: none)
  }
  // 图例
  let items = ((rgb("#FF9F9E"), "False Negative"), (rgb("#9ECAE1"), "False Positive"), (rgb("#207CBB"), "True Negative"), (rgb("#EF3B2C"), "True Positive"))
  for (i, (c, lab)) in items.enumerate() {
    let yy = 62 + i * 24
    draw.rect(P(u, 880, yy - 9), P(u, 898, yy + 9), fill: c, stroke: none)
    txt(u, 904, yy, lab, size: 12pt, anchor: "west")
  }
})
