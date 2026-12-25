// Bonferroni 校正：最小 p 值分布直方图与阈值（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9.6cm, height: 8.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.6 / 480
#let X(v) = 76 + v * 340
#let Y(v) = 380 - v * 310 / 55
#context canvas({
  bg(u, 480, 440)
  gpanel(u, 64, 12, 450, 394, gx: (X(0), X(0.1), X(0.2), X(0.3), X(0.4)), gy: (Y(0), Y(10), Y(20), Y(30), Y(40), Y(50)))
  gaxis(u, 64, 12, 450, 394,
    xticks: ((X(0), "0.0"), (X(0.1), "0.1"), (X(0.2), "0.2"), (X(0.3), "0.3"), (X(0.4), "0.4")),
    yticks: ((Y(0), "0"), (Y(10), "10"), (Y(20), "20"), (Y(30), "30"), (Y(40), "40"), (Y(50), "50")),
    xlab: "p 值", ylab: "计数", xoff: 14, yoff: 8, xlab-off: 36, ylab-off: 40, tick: 9pt, lab: 11pt)
  // 30 个分箱：在 0 附近急剧上升后下降
  let nb = 28
  for i in range(nb) {
    let x0 = 76 + 340 * i / nb + 0.6; let x1 = 76 + 340 * (i + 1) / nb - 0.6
    let h = 54 * calc.exp(-i / 3.5) + 4
    draw.rect(P(u, x0, 380), P(u, x1, Y(h)), fill: rgb("#8C8C8C"), stroke: none)
  }
  ln(u, X(0.0125), 12, X(0.0125), 394, stroke: 1.6pt + rgb("#1F6FB4"))
})
