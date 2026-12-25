// Gap 统计量随聚类数 k 的变化（带误差棒，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10.67cm, height: 8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.67 / 640
#let X(k) = 140 + (k - 1) * 21
#let Y(v) = 380 - (v - 0.275) * 780
#context canvas({
  bg(u, 640, 480)
  rect(u, 118, 20, 500, 390, fill: white, stroke: 1.4pt + black)
  for k in (5, 10, 15, 20) {
    txt(u, X(k), 418, str(k), size: 13pt)
    pl(u, ((X(k), 20), (X(k), 410)), stroke: 0.8pt + rgb("#333333"))
  }
  for v in (0.30, 0.35, 0.40, 0.45) {
    txt(u, 112, Y(v), str(v), size: 13pt, anchor: "east")
    pl(u, ((118, Y(v)), (618, Y(v))), stroke: 0.8pt + rgb("#333333"))
  }
  txt(u, 368, 446, "k", size: 17pt)
  txtr(u, 42, 215, "Gap", size: 17pt)
  txtr(u, 86, 232, [k#sub[ ],], size: 12pt)
  // 各 k 的 Gap 估计与误差棒（红色空心圆）
  for k in range(2, 23) {
    let g = 0.482 - 0.195 * calc.exp(-(k - 1) / 4.0)
    let e = 0.009 + 0.004 * (1 - calc.exp(-(k - 1) / 6.0))
    ln(u, X(k), Y(g - e), X(k), Y(g + e), stroke: 1.4pt + rgb("#C0392B"))
    ln(u, X(k) - 3, Y(g - e), X(k) + 3, Y(g - e), stroke: 1.4pt + rgb("#C0392B"))
    ln(u, X(k) - 3, Y(g + e), X(k) + 3, Y(g + e), stroke: 1.4pt + rgb("#C0392B"))
    draw.circle(P(u, X(k), Y(g)), radius: 5.2 * u, fill: white, stroke: 1.6pt + rgb("#C0392B"))
  }
})
