// T 细胞类型在二维排序空间中的分布（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 16cm, height: 5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 16.0 / 1280
#let X(v) = 240 + (v + 8) * 55
#let Y(v) = 260 - (v + 6) * 17
#context canvas({
  bg(u, 1280, 400)
  gpanel(u, 180, 16, 1040, 360, fill: white, gx: (X(-4), X(0), X(4), X(8)), gy: (Y(-4), Y(0), Y(4), Y(8)), grid: 0.5pt + rgb("#EBEBEB"))
  gaxis(u, 180, 16, 1040, 360,
    xticks: ((X(-4), "-4"), (X(0), "0"), (X(4), "4"), (X(8), "8")),
    yticks: ((Y(-4), "-4"), (Y(0), "0"), (Y(4), "4"), (Y(8), "8")),
    xlab: "Axis1", ylab: "Axis2", xoff: 28, yoff: 12, xlab-off: 36, ylab-off: 48, tick: 19pt, lab: 23pt)
  let cols = (rgb("#F8766D"), rgb("#00BA38"), rgb("#619CFF"))
  let labs = ("EFF", "MEM", "NAI")
  // 三群细胞：EFF（右中）、MEM（左下）、NAI（左上）
  for i in range(0, 180) { let xv = 2.2 + 2.2 * gauss(i, seed: 3) * 0.5; let yv = 0.5 + 2.0 * gauss(i, seed: 5) * 0.5; if calc.abs(xv) < 8 and calc.abs(yv) < 8 { dot(u, X(xv), Y(yv), r: 4.2, fill: cols.at(0)) } }
  for i in range(0, 180) { let xv = -2.2 + 1.8 * gauss(i, seed: 9) * 0.5; let yv = -2.4 + 1.5 * gauss(i, seed: 11) * 0.5; if calc.abs(xv) < 8 and calc.abs(yv) < 8 { dot(u, X(xv), Y(yv), r: 4.2, fill: cols.at(1)) } }
  for i in range(0, 180) { let xv = -1.2 + 2.0 * gauss(i, seed: 15) * 0.5; let yv = 3.4 + 2.0 * gauss(i, seed: 17) * 0.5; if calc.abs(xv) < 8 and calc.abs(yv) < 8 { dot(u, X(xv), Y(yv), r: 4.2, fill: cols.at(2)) } }
  // 图例
  txt(u, 1090, 70, "簇", size: 23pt, anchor: "west")
  for i in range(3) {
    let yy = 122 + i * 50
    dot(u, 1102, yy, r: 9, fill: cols.at(i))
    txt(u, 1122, yy, labs.at(i), size: 21pt, anchor: "west")
  }
})
