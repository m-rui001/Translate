// 二项分布密度与两侧尾部（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.2cm, height: 9.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.2 / 560
#let X(v) = 74 + (v - 30) * 450 / 40
#let Y(v) = 416 - v * 340 / 0.123
#let dens(x, mu, sd) = calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd)) / (sd * calc.sqrt(2 * calc.pi))
#context canvas({
  bg(u, 560, 480)
  gpanel(u, 62, 12, 540, 430, gx: (X(35), X(40), X(45), X(50), X(55), X(60), X(65)), gy: (Y(0), Y(0.03), Y(0.06), Y(0.09), Y(0.12)))
  gaxis(u, 62, 12, 540, 430,
    xticks: ((X(35), "35"), (X(40), "40"), (X(45), "45"), (X(50), "50"), (X(55), "55"), (X(60), "60"), (X(65), "65")),
    yticks: ((Y(0), "0.00"), (Y(0.03), "0.03"), (Y(0.06), "0.06"), (Y(0.09), "0.09"), (Y(0.12), "0.12")),
    xlab: "x", ylab: "密度", xoff: 14, yoff: 8, xlab-off: 36, ylab-off: 46, tick: 11pt, lab: 13pt)
  // 黑色密度曲线（均值 50，sd≈5）
  let pts = (); for k in range(0, 121) { let x = 34 + k * 32 / 120; pts.push((X(x), Y(dens(x, 50, 5)))) }
  pl(u, pts, stroke: 1.5pt + black)
  // 两侧尾部：浅红填充（x>60 与 x<40）
  let rpts = (); for k in range(0, 60) { let x = 60 + k * 7 / 59; rpts.push((X(x), Y(dens(x, 50, 5)))) }
  let closed = ((X(60), Y(0)),) + rpts + ((X(67), Y(0)),)
  draw.line(..closed.map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#FF9999"), stroke: none)
  ln(u, X(60), Y(0), X(60), Y(dens(60, 50, 5)), stroke: 1.2pt + rgb("#FF6666"))
  // 蓝色参考线 x=60
  ln(u, X(60), 12, X(60), 430, stroke: 1.5pt + rgb("#2C7FB8"))
})
