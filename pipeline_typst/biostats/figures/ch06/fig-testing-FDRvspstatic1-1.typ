// 原假设与备择假设统计量分布及拒绝阈值（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 17.9cm, height: 9.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 17.9 / 896
#let X(v) = 86 + (v + 4.5) * 760 / 9
#let Y(v) = 416 - v * 350 / 0.48
#let nd(x, mu, sd) = calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd)) / (sd * calc.sqrt(2 * calc.pi))
#context canvas({
  bg(u, 896, 480)
  gpanel(u, 70, 12, 872, 430, gx: (X(-4), X(-2), X(0), X(2), X(4)), gy: (Y(0), Y(0.1), Y(0.2), Y(0.3), Y(0.4)))
  gaxis(u, 70, 12, 872, 430,
    xticks: ((X(-4), "-4"), (X(-2), "-2"), (X(0), "0"), (X(2), "2"), (X(4), "4")),
    yticks: ((Y(0), "0.0"), (Y(0.1), "0.1"), (Y(0.2), "0.2"), (Y(0.3), "0.3"), (Y(0.4), "0.4")),
    xlab: "t statistic", ylab: "密度", xoff: 14, yoff: 8, xlab-off: 36, ylab-off: 48, tick: 12pt, lab: 15pt)
  let cut = -2.2
  // 备择假设分布（红色 #F8766D / 浅红 #FB9A99）：H1 均值 -2.5，sd 0.95
  let h1 = (); for k in range(0, 161) { let x = -4.5 + 9 * k / 160; h1.push((X(x), Y(nd(x, -2.5, 0.95)))) }
  // 拒绝域以左（红色）
  let h1l = (); for k in range(0, 81) { let x = -4.5 + (cut + 4.5) * k / 80; h1l.push((X(x), Y(nd(x, -2.5, 0.95)))) }
  draw.line(..((X(-4.5), Y(0)),) + h1l + ((X(cut), Y(0)),) .map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#EF3B2C"), stroke: none)
  // 未拒绝部分（浅红）
  let h1r = (); for k in range(0, 81) { let x = cut + (4.5 - cut) * k / 80; h1r.push((X(x), Y(nd(x, -2.5, 0.95)))) }
  draw.line(..((X(cut), Y(0)),) + h1r + ((X(4.5), Y(0)),) .map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#FF9F9E"), stroke: none)
  pl(u, h1, stroke: 1.2pt + rgb("#E41A1C"))
  // 原假设分布（蓝色 #207CBB / 浅蓝 #C6DBEF）：N(0, 0.75)
  let h0 = (); for k in range(0, 161) { let x = -4.5 + 9 * k / 160; h0.push((X(x), Y(nd(x, 0, 0.75)))) }
  let h0l = (); for k in range(0, 81) { let x = -4.5 + (cut + 4.5) * k / 80; h0l.push((X(x), Y(nd(x, 0, 0.75)))) }
  draw.line(..((X(-4.5), Y(0)),) + h0l + ((X(cut), Y(0)),) .map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#9ECAE1"), stroke: none)
  let h0r = (); for k in range(0, 81) { let x = cut + (4.5 - cut) * k / 80; h0r.push((X(x), Y(nd(x, 0, 0.75)))) }
  draw.line(..((X(cut), Y(0)),) + h0r + ((X(4.5), Y(0)),) .map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#EFF3FF"), stroke: none)
  pl(u, h0, stroke: 1.2pt + rgb("#207CBB"))
  ln(u, X(cut), 12, X(cut), 430, stroke: 1.6pt + black)
})
