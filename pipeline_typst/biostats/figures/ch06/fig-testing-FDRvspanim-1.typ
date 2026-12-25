// 多重检验四类结果占比（动画 gif 首帧的静态矢量重绘，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 14cm, height: 7.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 14.0 / 840
#let X(v) = 68 + v * 640
#let Y(v) = 390 - v * 330 / 62
#context canvas({
  bg(u, 840, 450)
  gpanel(u, 56, 12, 712, 404, gx: (X(0), X(0.25), X(0.5), X(0.75), X(1)), gy: (Y(0), Y(15), Y(30), Y(45), Y(60)))
  gaxis(u, 56, 12, 712, 404,
    xticks: ((X(0), "0.00"), (X(0.25), "0.25"), (X(0.5), "0.50"), (X(0.75), "0.75"), (X(1), "1.00")),
    yticks: ((Y(0), "0"), (Y(15), "15"), (Y(30), "30"), (Y(45), "45"), (Y(60), "60")),
    xlab: "p 值", ylab: "计数", xoff: 14, yoff: 8, xlab-off: 36, ylab-off: 42, tick: 11pt, lab: 13pt)
  let n = 200
  for k in range(n) {
    let x0 = 68 + 640 * k / n; let x1 = 68 + 640 * (k + 1) / n - 0.2
    draw.rect(P(u, x0, Y(0)), P(u, x1, Y(22)), fill: rgb("#207CBB"), stroke: none)
  }
  for k in range(4) {
    let x0 = 68 + 640 * k / n; let x1 = 68 + 640 * (k + 1) / n - 0.2
    draw.rect(P(u, x0, Y(22)), P(u, x1, Y(22 + 38 * (1 - k / 4))), fill: rgb("#9ECAE1"), stroke: none)
  }
  for k in range(60) {
    let x = (k + 0.5) / n
    let h = 38 * calc.exp(-x / 0.026)
    let x0 = 68 + 640 * k / n; let x1 = 68 + 640 * (k + 1) / n - 0.2
    if h > 0.05 { draw.rect(P(u, x0, Y(22)), P(u, x1, Y(22 + h)), fill: rgb("#EF3B2C"), stroke: none) }
  }
  for k in range(n) {
    let x = (k + 0.5) / n
    let h = 4.5 * x
    let x0 = 68 + 640 * k / n; let x1 = 68 + 640 * (k + 1) / n - 0.2
    draw.rect(P(u, x0, Y(22)), P(u, x1, Y(22 + h)), fill: rgb("#FF9F9E"), stroke: none)
  }
  let items = ((rgb("#FF9F9E"), "False Negative"), (rgb("#9ECAE1"), "False Positive"), (rgb("#207CBB"), "True Negative"), (rgb("#EF3B2C"), "True Positive"))
  for (i, (c, lab)) in items.enumerate() {
    let yy = 66 + i * 26
    draw.rect(P(u, 724, yy - 10), P(u, 746, yy + 10), fill: c, stroke: none)
    txt(u, 754, yy, lab, size: 12pt, anchor: "west")
  }
})
