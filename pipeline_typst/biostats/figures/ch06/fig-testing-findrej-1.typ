// 拒绝域示意图：p 值直方图与阈值线（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.2cm, height: 9.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.2 / 560
#let X(v) = 80 + v * 432
#let Y(v) = 416 - v * 340 / 105
#context canvas({
  bg(u, 560, 480)
  gpanel(u, 68, 12, 530, 430, gx: (X(0), X(0.25), X(0.5), X(0.75), X(1)), gy: (Y(0), Y(25), Y(50), Y(75), Y(100)))
  gaxis(u, 68, 12, 530, 430,
    xticks: ((X(0), "0.00"), (X(0.25), "0.25"), (X(0.5), "0.50"), (X(0.75), "0.75"), (X(1), "1.00")),
    yticks: ((Y(0), "0"), (Y(25), "25"), (Y(50), "50"), (Y(75), "75"), (Y(100), "100")),
    xlab: "p 值", ylab: "计数", xoff: 14, yoff: 8, xlab-off: 36, ylab-off: 42, tick: 11pt, lab: 13pt)
  // 直方图：均匀背景 + 0 附近尖峰；阈值 0.05 左侧为拒绝域
  let nb = 50
  for i in range(nb) {
    let x0 = 80 + 432 * i / nb + 0.5; let x1 = 80 + 432 * (i + 1) / nb - 0.5
    let h = 35 + 14 * calc.sin(i * 0.9)
    if i == 0 { h = 95 } else if i == 1 { h = 60 } else if i == 2 { h = 42 }
    let col = if i < 3 { rgb("#E41A1C") } else { rgb("#8C8C8C") }
    draw.rect(P(u, x0, 430), P(u, x1, Y(h)), fill: col, stroke: none)
  }
  ln(u, X(0.052), 12, X(0.052), 430, stroke: 1.6pt + rgb("#1F6FB4"))
})
