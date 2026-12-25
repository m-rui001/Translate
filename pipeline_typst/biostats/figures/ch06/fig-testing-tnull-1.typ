// 原假设下 t 统计量的分布与双侧拒绝域（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12.8cm, height: 8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 12.8 / 640
#let X(v) = 70 + (v + 4.2) * 550 / 8.4
#let Y(v) = 350 - v * 300 / 0.42
#let fillpoly(pts, fill) = draw.line(..pts.map(p => P(u, p.at(0), p.at(1))), close: true, fill: fill, stroke: none)
#let dens(x) = calc.exp(-x * x / 2) / calc.sqrt(2 * calc.pi)
#context canvas({
  bg(u, 640, 400)
  gpanel(u, 58, 10, 632, 366, gx: (X(-4), X(-2), X(0), X(2), X(4)), gy: (Y(0), Y(0.1), Y(0.2), Y(0.3), Y(0.4)))
  gaxis(u, 58, 10, 632, 366,
    xticks: ((X(-4), "-4"), (X(-2), "-2"), (X(0), "0"), (X(2), "2"), (X(4), "4")),
    yticks: ((Y(0), "0.0"), (Y(0.1), "0.1"), (Y(0.2), "0.2"), (Y(0.3), "0.3"), (Y(0.4), "0.4")),
    xlab: "t", ylab: "密度", xoff: 14, yoff: 8, xlab-off: 34, ylab-off: 40, tick: 9pt, lab: 11pt)
  // 左边拒绝域（x<-2）浅蓝填充
  let lp = (); for k in range(0, 60) { let x = -4.2 + 2.2 * k / 59; lp.push((X(x), Y(dens(x)))) }
  fillpoly(((X(-4.2), Y(0)),) + lp + ((X(-2), Y(0)),), rgb("#A6CEE3"))
  // 右边拒绝域（x>2）浅红填充
  let rp = (); for k in range(0, 60) { let x = 2 + 2.2 * k / 59; rp.push((X(x), Y(dens(x)))) }
  fillpoly(((X(2), Y(0)),) + rp + ((X(4.2), Y(0)),), rgb("#FB9A99"))
  // 黑色密度曲线
  let pts = (); for k in range(0, 161) { let x = -4.2 + 8.4 * k / 160; pts.push((X(x), Y(dens(x)))) }
  pl(u, pts, stroke: 1.4pt + black)
  ln(u, X(-2), 10, X(-2), 366, stroke: 1.3pt + black)
})
