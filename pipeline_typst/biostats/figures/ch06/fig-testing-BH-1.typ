// Benjamini–Hochberg：排序 p 值与秩的比较（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 8.8cm, height: 8.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 8.8 / 480
#let X(v) = 84 + v * 320 / 7500
#let Y(v) = 330 - v * 270 / 0.11
#context canvas({
  bg(u, 480, 440)
  gpanel(u, 70, 12, 420, 344, gx: (X(0), X(2000), X(4000), X(6000)), gy: (Y(0), Y(0.025), Y(0.05), Y(0.075), Y(0.1)))
  gaxis(u, 70, 12, 420, 344,
    xticks: ((X(0), "0"), (X(2000), "2000"), (X(4000), "4000"), (X(6000), "6000")),
    yticks: ((Y(0), "0.000"), (Y(0.025), "0.025"), (Y(0.05), "0.050"), (Y(0.075), "0.075"), (Y(0.1), "0.100")),
    xlab: "rank", ylab: "p 值", xoff: 14, yoff: 8, xlab-off: 38, ylab-off: 44, tick: 11pt, lab: 14pt)
  // 红色 BH 直线：p = 3.1e-6 * rank
  ln(u, X(0), Y(0), X(7500), Y(0.023), stroke: 1.4pt + rgb("#E41A1C"))
  // 黑色排序 p 值曲线：前 3000 平坦，之后迅速上翘
  let pts = ()
  for k in range(0, 121) {
    let r = 7500 * k / 120
    let p = 0.103 * calc.pow(r / 7500, 4.6)
    pts.push((X(r), Y(p)))
  }
  pl(u, pts, stroke: 1.4pt + black)
})
