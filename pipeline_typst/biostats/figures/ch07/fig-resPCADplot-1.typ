// 结果 PCA 双联散点图（PC1/PC2 与 PC1/PC3，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 16cm, height: 8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 16.0 / 1120
#let X1(v) = 90 + (v + 6) * 44
#let X2(v) = 650 + (v + 6) * 44
#let Y1(v) = 300 - (v - 24) * 7.2
#let Y2(v) = 300 - (v - 20) * 7.2
#context canvas({
  bg(u, 1120, 560)
  // 左面板（PC1 vs PC2）
  gpanel(u, 66, 20, 488, 350, gx: (X1(-4), X1(0), X1(4), X1(8)), gy: (Y1(25), Y1(35)))
  gaxis(u, 66, 20, 488, 350,
    xticks: ((X1(-4), "-4"), (X1(0), "0"), (X1(4), "4"), (X1(8), "8")),
    yticks: ((Y1(25), "25"), (Y1(35), "35")),
    xlab: "Dim1 (26.2%)", ylab: "Dim2 (14.2%)", xoff: 30, yoff: 10, xlab-off: 44, ylab-off: 48, tick: 16pt, lab: 19pt)
  pl(u, ((X1(0), 22), (X1(0), 346)), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  pl(u, ((70, Y1(30)), (486, Y1(30))), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  // 右面板（PC1 vs PC3）
  gpanel(u, 626, 20, 1048, 350, gx: (X2(-4), X2(0), X2(4), X2(8)), gy: (Y2(25), Y2(35)))
  gaxis(u, 626, 20, 1048, 350,
    xticks: ((X2(-4), "-4"), (X2(0), "0"), (X2(4), "4"), (X2(8), "8")),
    yticks: ((Y2(25), "25"), (Y2(35), "35")),
    xlab: "Dim1 (26.2%)", ylab: "Dim3 (11.8%)", xoff: 30, yoff: 10, xlab-off: 44, ylab-off: 48, tick: 16pt, lab: 19pt)
  pl(u, ((X2(0), 22), (X2(0), 346)), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  pl(u, ((630, Y2(30)), (1046, Y2(30))), stroke: (paint: black, thickness: 1.6pt, dash: "dashed"))
  let cols = (rgb("#F8766D"), rgb("#A3A500"), rgb("#00BF7D"), rgb("#00B0F6"), rgb("#E76BF3"))
  // 左面板：E3.25 簇、E3.5 (EPI)、E3.5 (PE)、E4.5 (EPI)、E4.5 (PE)
  for i in range(0, 28) {
    let xv = -5.3 + 1.6 * rnd(i, seed: 3); let yv = 27.5 + 3.5 * rnd(i, seed: 5)
    dot(u, X1(xv), Y1(yv), r: 4.5, fill: cols.at(0))
  }
  for i in range(0, 8) {
    let xv = -3.8 + 1.2 * rnd(i, seed: 9); let yv = 31.0 + 3.2 * rnd(i, seed: 11)
    let cx = X1(xv); let cy = Y1(yv); let rr = 5
    draw.line(..((cx, cy - rr), (cx - rr, cy + rr), (cx + rr, cy + rr)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: cols.at(1), stroke: none)
  }
  for i in range(0, 10) {
    let xv = 0.6 + 1.6 * rnd(i, seed: 13); let yv = 26.5 + 2.5 * rnd(i, seed: 15)
    draw.rect(P(u, X1(xv) - 4, Y1(yv) - 4), P(u, X1(xv) + 4, Y1(yv) + 4), fill: cols.at(2), stroke: none)
  }
  for i in range(0, 3) {
    let xv = 3.4 + 0.6 * i; let yv = 38.5 + 2.5 * i
    ln(u, X1(xv) - 10, Y1(yv), X1(xv) + 10, Y1(yv), stroke: 1.8pt + cols.at(3)); ln(u, X1(xv), Y1(yv) - 10, X1(xv), Y1(yv) + 10, stroke: 1.8pt + cols.at(3))
  }
  for i in range(0, 4) {
    let xv = 6.8 + 0.5 * (calc.rem(i, 2)); let yv = 23.5 + 1.2 * i
    draw.rect(P(u, X1(xv) - 8, Y1(yv) - 8), P(u, X1(xv) + 8, Y1(yv) + 8), fill: none, stroke: 1.4pt + cols.at(4))
    ln(u, X1(xv) - 8, Y1(yv) - 8, X1(xv) + 8, Y1(yv) + 8, stroke: 0.9pt + cols.at(4))
  }
  // 右面板
  for i in range(0, 28) {
    let xv = -5.3 + 1.6 * rnd(i, seed: 3); let yv = 27.0 + 3.0 * rnd(i, seed: 7)
    dot(u, X2(xv), Y2(yv), r: 4.5, fill: cols.at(0))
  }
  for i in range(0, 8) {
    let xv = -3.8 + 1.2 * rnd(i, seed: 19); let yv = 30.5 + 3.0 * rnd(i, seed: 21)
    let cx = X2(xv); let cy = Y2(yv); let rr = 5
    draw.line(..((cx, cy - rr), (cx - rr, cy + rr), (cx + rr, cy + rr)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: cols.at(1), stroke: none)
  }
  for i in range(0, 10) {
    let xv = 0.6 + 1.6 * rnd(i, seed: 23); let yv = 26.0 + 2.5 * rnd(i, seed: 25)
    draw.rect(P(u, X2(xv) - 4, Y2(yv) - 4), P(u, X2(xv) + 4, Y2(yv) + 4), fill: cols.at(2), stroke: none)
  }
  for i in range(0, 3) {
    let xv = 3.4 + 0.6 * i; let yv = 39.0 + 2.0 * i
    ln(u, X2(xv) - 10, Y2(yv), X2(xv) + 10, Y2(yv), stroke: 1.8pt + cols.at(3)); ln(u, X2(xv), Y2(yv) - 10, X2(xv), Y2(yv) + 10, stroke: 1.8pt + cols.at(3))
  }
  for i in range(0, 4) {
    let xv = 6.8 + 0.5 * (calc.rem(i, 2)); let yv = 23.5 + 1.2 * i
    draw.rect(P(u, X2(xv) - 8, Y2(yv) - 8), P(u, X2(xv) + 8, Y2(yv) + 8), fill: none, stroke: 1.4pt + cols.at(4))
  }
  // 图例
  let labs = ("E3.25", "E3.5 (EPI)", "E3.5 (PE)", "E4.5 (EPI)", "E4.5 (PE)")
  txt(u, 1062, 72, "Col.", size: 20pt, anchor: "west")
  for i in range(5) {
    let yy = 118 + i * 48; let cx = 1072; let cy = yy
    if i == 0 { dot(u, cx, cy, r: 9, fill: cols.at(0)) }
    if i == 1 { draw.line(..((cx, cy - 10), (cx - 10, cy + 8), (cx + 10, cy + 8)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: cols.at(1), stroke: none) }
    if i == 2 { draw.rect(P(u, cx - 8, cy - 8), P(u, cx + 8, cy + 8), fill: cols.at(2), stroke: none) }
    if i == 3 { ln(u, cx - 12, cy, cx + 12, cy, stroke: 1.8pt + cols.at(3)); ln(u, cx, cy - 12, cx, cy + 12, stroke: 1.8pt + cols.at(3)) }
    if i == 4 { draw.rect(P(u, cx - 8, cy - 8), P(u, cx + 8, cy + 8), fill: none, stroke: 1.5pt + cols.at(4)); ln(u, cx - 8, cy - 8, cx + 8, cy + 8, stroke: 0.9pt + cols.at(4)) }
    txt(u, 1092, yy, labs.at(i), size: 18pt, anchor: "west")
  }
})
