// 独立假设加权（IHW）：p 值直方图与加权截断（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.2cm, height: 6.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.2 / 560
#let X(v) = 74 + v * 440
#let Y(v) = 270 - v * 210 / 5200
#context canvas({
  bg(u, 560, 320)
  gpanel(u, 62, 12, 532, 284, gx: (X(0), X(0.25), X(0.5), X(0.75), X(1)), gy: (Y(0), Y(1000), Y(2000), Y(3000), Y(4000), Y(5000)))
  gaxis(u, 62, 12, 532, 284,
    xticks: ((X(0), "0.00"), (X(0.25), "0.25"), (X(0.5), "0.50"), (X(0.75), "0.75"), (X(1), "1.00")),
    yticks: ((Y(0), "0"), (Y(1000), "1000"), (Y(2000), "2000"), (Y(3000), "3000"), (Y(4000), "4000"), (Y(5000), "5000")),
    xlab: "p 值", ylab: "计数", xoff: 14, yoff: 8, xlab-off: 32, ylab-off: 40, tick: 9pt, lab: 11pt)
  let nb = 78
  for i in range(nb) {
    let p = (i + 0.5) / nb
    let h = 430 + 70 * rnd(i, seed: 3) + 2300 * calc.exp(-((p - 0.81) * (p - 0.81)) / 0.0003) + 2700 * calc.exp(-((p - 0.86) * (p - 0.86)) / 0.0003) + 800 * calc.exp(-((p - 0.94) * (p - 0.94)) / 0.0009)
    if i == 0 { h = 4820 } else if i == 1 { h = 930 } else if i == 2 { h = 780 } else if i == 3 { h = 650 }
    let x0 = 74 + 440 * i / nb + 0.4; let x1 = 74 + 440 * (i + 1) / nb - 0.4
    draw.rect(P(u, x0, 270), P(u, x1, Y(h)), fill: rgb("#666666"), stroke: none)
  }
  ln(u, 74, Y(930), 514, Y(930), stroke: 1.5pt + rgb("#1F6FB4"))
  ln(u, X(0.045), 12, X(0.045), 284, stroke: 1.5pt + rgb("#E41A1C"))
})
