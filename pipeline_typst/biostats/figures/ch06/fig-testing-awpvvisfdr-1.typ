// p 值分布与 FDR 截断（直方图 + 阈值线，手写 CeTZ）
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
  let nb = 78
  for i in range(nb) {
    let p = (i + 0.5) / nb
    let h = 430 + 70 * rnd(i, seed: 3)
    h += 2300 * calc.exp(-((p - 0.81) * (p - 0.81)) / 0.00022)
    h += 2800 * calc.exp(-((p - 0.87) * (p - 0.87)) / 0.00022)
    h += 800 * calc.exp(-((p - 0.94) * (p - 0.94)) / 0.0008)
    if i == 0 { h = 4820 } else if i == 1 { h = 940 } else if i == 2 { h = 780 } else if i == 3 { h = 660 }
    let x0 = 78 + 350 * i / nb + 0.4; let x1 = 78 + 350 * (i + 1) / nb - 0.4
    draw.rect(P(u, x0, 340), P(u, x1, Y(h)), fill: rgb("#666666"), stroke: none)
  }
  ln(u, 78, Y(930), 428, Y(930), stroke: 1.5pt + rgb("#1F6FB4"))
  ln(u, X(0.045), 12, X(0.045), 354, stroke: 1.5pt + rgb("#E41A1C"))
})
