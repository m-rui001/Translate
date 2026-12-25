// 基因基础均值的分布直方图（asinh 尺度，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9.6cm, height: 7.7cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.6 / 480
#let X(v) = 76 + v * 340 / 16
#let Y(v) = 330 - v * 270 / 2800
#context canvas({
  bg(u, 480, 384)
  gpanel(u, 64, 12, 450, 344, gx: (X(0), X(5), X(10), X(15)), gy: (Y(0), Y(500), Y(1000), Y(1500), Y(2000), Y(2500)))
  gaxis(u, 64, 12, 450, 344,
    xticks: ((X(0), "0"), (X(5), "5"), (X(10), "10"), (X(15), "15")),
    yticks: ((Y(0), "0"), (Y(500), "500"), (Y(1000), "1000"), (Y(1500), "1500"), (Y(2000), "2000"), (Y(2500), "2500")),
    xlab: "asinh(baseMean)", ylab: "计数", xoff: 14, yoff: 8, xlab-off: 38, ylab-off: 42, tick: 8pt, lab: 11pt)
  // 55 个分箱：双峰（低表达峰与中高表达平台）
  let nb = 55
  for i in range(nb) {
    let v = (i + 0.5) / nb * 16
    let h = 950 * calc.exp(-((v - 4.3) * (v - 4.3)) / 2.6) + 700 * calc.exp(-((v - 9.2) * (v - 9.2)) / 7.0) + 130 * calc.exp(-((v - 12.2) * (v - 12.2)) / 2.2)
    let x0 = 76 + 340 * i / nb + 0.3; let x1 = 76 + 340 * (i + 1) / nb - 0.3
    draw.rect(P(u, x0, 330), P(u, x1, Y(h)), fill: rgb("#7A7A7A"), stroke: none)
  }
})
