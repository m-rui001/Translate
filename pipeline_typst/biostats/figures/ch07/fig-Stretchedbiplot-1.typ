// 拉伸双标图：样本散点与文字标签（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 14.4cm, height: 4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 14.4 / 1440
#let X(v) = 220 + (v + 8) * 125
#let Y(v) = 360 - (v + 5) * 32
#context canvas({
  bg(u, 1440, 400)
  gpanel(u, 180, 14, 1300, 370, gx: (X(-4), X(0), X(4), X(8)), gy: (Y(-5), Y(-2.5), Y(0), Y(2.5), Y(5), Y(7.5)))
  gaxis(u, 180, 14, 1300, 370,
    xticks: ((X(-4), "-4"), (X(0), "0"), (X(4), "4"), (X(8), "8")),
    yticks: ((Y(-5), "-5.0"), (Y(-2.5), "-2.5"), (Y(0), "0.0"), (Y(2.5), "2.5"), (Y(5), "5.0"), (Y(7.5), "7.5")),
    xlab: "Dim1 (26.2%)", ylab: "Dim2 (14.2%)", xoff: 28, yoff: 12, xlab-off: 40, ylab-off: 54, tick: 19pt, lab: 23pt)
  pl(u, ((X(0), Y(-5.8)), (X(0), Y(7.6))), stroke: (paint: black, thickness: 2pt, dash: "dashed"))
  pl(u, ((X(-7.8), Y(0)), (X(8.5), Y(0))), stroke: (paint: black, thickness: 2pt, dash: "dashed"))
  // 五组样本
  let cols = (rgb("#F8766D"), rgb("#A3A500"), rgb("#00BF7D"), rgb("#00B0F6"), rgb("#E76BF3"))
  let groups = (("E3.25", 0), ("E3.5 (EPI)", 1), ("E3.5 (PE)", 2), ("E4.5 (EPI)", 3), ("E4.5 (PE)", 4))
  // E3.25 簇（左上）
  for i in range(0, 26) {
    let xv = -6.8 + 1.9 * rnd(i, seed: 3); let yv = -2.2 + 2.3 * rnd(i, seed: 5)
    dot(u, X(xv), Y(yv), r: 5, fill: cols.at(0))
  }
  // E3.5 (EPI)
  for i in range(0, 8) {
    let xv = -4.8 + 1.2 * rnd(i, seed: 9); let yv = 0.2 + 2.6 * rnd(i, seed: 13)
    let cx = X(xv); let cy = Y(yv); let rr = 5
    draw.line(..((cx, cy - rr), (cx - rr, cy + rr), (cx + rr, cy + rr)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: cols.at(1), stroke: none)
  }
  // E3.5 (PE)
  for i in range(0, 12) {
    let xv = -2.9 + 3.0 * rnd(i, seed: 17); let yv = -3.0 + 2.7 * rnd(i, seed: 19)
    draw.rect(P(u, X(xv) - 5, Y(yv) - 5), P(u, X(xv) + 5, Y(yv) + 5), fill: cols.at(2), stroke: none)
  }
  // E4.5 (EPI)
  for i in range(0, 3) {
    let xv = 3.4 + 0.6 * i; let yv = 5.9 + 0.9 * i
    ln(u, X(xv) - 12, Y(yv), X(xv) + 12, Y(yv), stroke: 2pt + cols.at(3)); ln(u, X(xv), Y(yv) - 12, X(xv), Y(yv) + 12, stroke: 2pt + cols.at(3))
  }
  // E4.5 (PE)
  for i in range(0, 4) {
    let xv = 7.3 + 0.4 * (calc.rem(i, 2)); let yv = -4.8 + 1.4 * i
    draw.rect(P(u, X(xv) - 9, Y(yv) - 9), P(u, X(xv) + 9, Y(yv) + 9), fill: none, stroke: 1.6pt + cols.at(4))
    ln(u, X(xv) - 9, Y(yv) - 9, X(xv) + 9, Y(yv) + 9, stroke: 1pt + cols.at(4)); ln(u, X(xv) - 9, Y(yv) + 9, X(xv) + 9, Y(yv) - 9, stroke: 1pt + cols.at(4))
  }
  // 图例
  txt(u, 1340, 60, "Col.", size: 22pt, anchor: "west")
  for i in range(5) {
    let yy = 110 + i * 46
    let cx = 1352; let cy = yy
    if i == 0 { dot(u, cx, cy, r: 9, fill: cols.at(0)) }
    if i == 1 { draw.line(..((cx, cy - 10), (cx - 10, cy + 8), (cx + 10, cy + 8)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: cols.at(1), stroke: none) }
    if i == 2 { draw.rect(P(u, cx - 8, cy - 8), P(u, cx + 8, cy + 8), fill: cols.at(2), stroke: none) }
    if i == 3 { ln(u, cx - 12, cy, cx + 12, cy, stroke: 1.8pt + cols.at(3)); ln(u, cx, cy - 12, cx, cy + 12, stroke: 1.8pt + cols.at(3)) }
    if i == 4 { draw.rect(P(u, cx - 8, cy - 8), P(u, cx + 8, cy + 8), fill: none, stroke: 1.6pt + cols.at(4)); ln(u, cx - 9, cy - 8, cx + 8, cy + 8, stroke: 1pt + cols.at(4)) }
    txt(u, 1376, yy, groups.at(i).at(0), size: 20pt, anchor: "west")
  }
})
