// DBSCAN 在流式数据上的聚类等高线（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10.67cm, height: 12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.67 / 640
#let X(v) = 90 + (v + 2) * 42
#let Y(v) = 700 - (v + 2) * 84
#let ell(cx, cy, rx, ry, stroke) = {
  let pts = ()
  for k in range(0, 49) {
    let a = 2 * calc.pi * k / 48
    pts.push((X(cx + rx * calc.cos(a)), Y(cy + ry * calc.sin(a))))
  }
  draw.line(..pts.map(p => P(u, p.at(0), p.at(1))), close: true, fill: none, stroke: stroke)
}
#context canvas({
  bg(u, 640, 720)
  gpanel(u, 78, 18, 625, 718, gx: (X(-2), X(0), X(2), X(4)), gy: (Y(-2), Y(-1), Y(0), Y(1), Y(2), Y(3)))
  gaxis(u, 78, 18, 625, 718,
    xticks: ((X(-2), "-2"), (X(0), "0"), (X(2), "2"), (X(4), "4")),
    yticks: ((Y(-2), "-2"), (Y(-1), "-1"), (Y(0), "0"), (Y(1), "1"), (Y(2), "2"), (Y(3), "3")),
    xlab: "CD4", ylab: "CD8", xoff: 24, yoff: 10, xlab-off: 50, ylab-off: 50, tick: 16pt, lab: 20pt)
  let cols = (rgb("#F8766D"), rgb("#A3A500"), rgb("#00BA38"), rgb("#00BFC4"), rgb("#619CFF"), rgb("#C77CFF"), rgb("#F564E3"))
  // 紫色大簇（左上）
  for k in range(0, 8) { ell(-1.2, 1.25, 0.28 + k * 0.055, 0.55 + k * 0.08, 1.4pt + cols.at(5)) }
  // 底部混合簇：粉、青、绿、红、黄褐、蓝等嵌套轮廓
  for k in range(0, 7) {
    ell(-0.35, -0.45, 0.35 + k * 0.08, 0.62 + k * 0.10, 1.3pt + cols.at(6))
    ell(-0.30, -0.55, 0.30 + k * 0.06, 0.50 + k * 0.09, 1.3pt + cols.at(3))
    ell(-0.45, -0.75, 0.25 + k * 0.05, 0.35 + k * 0.07, 1.3pt + cols.at(2))
  }
  for k in range(0, 4) { ell(-0.1, -1.25, 0.45 + k * 0.1, 0.28 + k * 0.05, 1.3pt + cols.at(0)) }
  ell(-0.55, -0.20, 0.36, 0.30, 1.3pt + cols.at(4))
  ell(-0.25, -0.85, 0.4, 0.3, 1.3pt + cols.at(1))
  // 绿色孤立簇（右上）
  for k in range(0, 6) { ell(2.7, 2.35, 0.30 + k * 0.06, 0.42 + k * 0.07, 1.4pt + cols.at(2)) }
  // 图例
  txt(u, 530, 200, "cluster", size: 20pt, anchor: "west")
  let ids = ("1", "3", "4", "5", "6", "7", "8")
  let cid = (0, 1, 2, 3, 4, 5, 6)
  for j in range(7) {
    let yy = 250 + j * 40
    ln(u, 532, yy, 556, yy, stroke: 1.6pt + cols.at(cid.at(j)))
    txt(u, 566, yy, ids.at(j), size: 16pt, anchor: "west")
  }
})
