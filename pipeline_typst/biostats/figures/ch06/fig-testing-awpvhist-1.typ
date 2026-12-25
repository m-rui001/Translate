// 所有基因的 p 值直方图与显著基因阈值（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9.6cm, height: 8.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.6 / 480
#let X(v) = 78 + v * 350
#let Y(v) = 340 - v * 300 / 5200
#context canvas({
  bg(u, 480, 440)
  gpanel(u, 64, 12, 450, 354, gx: (X(0), X(0.25), X(0.5), X(0.75), X(1)), gy: (Y(0), Y(1000), Y(2000), Y(3000), Y(4000), Y(5000)))
  gaxis(u, 64, 12, 450, 354,
    xticks: ((X(0), "0.00"), (X(0.25), "0.25"), (X(0.5), "0.50"), (X(0.75), "0.75"), (X(1), "1.00")),
    yticks: ((Y(0), "0"), (Y(1000), "1000"), (Y(2000), "2000"), (Y(3000), "3000"), (Y(4000), "4000"), (Y(5000), "5000")),
    xlab: "p 值", ylab: "计数", xoff: 14, yoff: 8, xlab-off: 40, ylab-off: 44, tick: 11pt, lab: 13pt)
  // 70 个分箱：0 处高尖峰 + 均匀平台 + 0.8~0.95 处两个鼓包
  let nb = 70
  for i in range(nb) {
    let p = (i + 0.5) / nb
    let h = 420 + 80 * rnd(i, seed: 3)
    h += 2400 * calc.exp(-((p - 0.81) * (p - 0.81)) / 0.00030)
    h += 2900 * calc.exp(-((p - 0.87) * (p - 0.87)) / 0.00028)
    h += 900 * calc.exp(-((p - 0.94) * (p - 0.94)) / 0.0009)
    if i == 0 { h = 4780 } else if i == 1 { h = 920 } else if i == 2 { h = 760 } else if i == 3 { h = 640 }
    let x0 = 78 + 350 * i / nb + 0.5; let x1 = 78 + 350 * (i + 1) / nb - 0.5
    draw.rect(P(u, x0, 340), P(u, x1, Y(h)), fill: rgb("#666666"), stroke: none)
  }
  ln(u, 78, Y(930), 428, Y(930), stroke: 1.5pt + rgb("#1F6FB4"))
  ln(u, X(0.045), 12, X(0.045), 354, stroke: 1.5pt + rgb("#E41A1C"))
})
