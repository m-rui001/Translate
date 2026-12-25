// 二项分布模拟：直方图与观测值 60（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.2cm, height: 9.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.2 / 560
#let X(v) = 74 + (v - 30) * 450 / 40
#let Y(v) = 416 - v * 340 / 90
#context canvas({
  bg(u, 560, 480)
  gpanel(u, 62, 12, 540, 430, gx: (X(35), X(40), X(45), X(50), X(55), X(60), X(65)), gy: (Y(0), Y(20), Y(40), Y(60), Y(80)))
  gaxis(u, 62, 12, 540, 430,
    xticks: ((X(35), "35"), (X(40), "40"), (X(45), "45"), (X(50), "50"), (X(55), "55"), (X(60), "60"), (X(65), "65")),
    yticks: ((Y(0), "0"), (Y(20), "20"), (Y(40), "40"), (Y(60), "60"), (Y(80), "80")),
    xlab: "x", ylab: "计数", xoff: 14, yoff: 8, xlab-off: 36, ylab-off: 42, tick: 11pt, lab: 13pt)
  // 二项分布直方图（n≈100, p≈0.5，均值 50）
  let bar = rgb("#6E6E6E")
  for k in range(0, 25) {
    let xc = 40 + k
    let h = 85 * calc.exp(-((xc - 50) * (xc - 50)) / 24)
    let x0 = 73 + (xc - 0.5 - 30) * 380 / 38
    let x1 = 73 + (xc + 0.5 - 30) * 380 / 38
    draw.rect(P(u, x0, 430), P(u, x1, 430 - h * 380 / 90), fill: bar, stroke: none)
  }
  ln(u, X(60), 12, X(60), 430, stroke: 1.5pt + rgb("#2C7FB8"))
})
