// 葡萄酒数据 PCA 双标图（样本点 + 变量箭头，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 14.4cm, height: 12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 14.4 / 960
#let X(v) = 120 + (v + 5) * 88
#let Y(v) = 560 - (v + 3) * 130
#context canvas({
  bg(u, 960, 800)
  gpanel(u, 92, 22, 800, 700, gx: (X(-4), X(-2), X(0), X(2), X(4)), gy: (Y(-2), Y(0), Y(2), Y(4)))
  gaxis(u, 92, 22, 800, 700,
    xticks: ((X(-4), "-4"), (X(-2), "-2"), (X(0), "0"), (X(2), "2"), (X(4), "4")),
    yticks: ((Y(-2), "-2"), (Y(0), "0"), (Y(2), "2"), (Y(4), "4")),
    xlab: "Dim1 (32.8%)", ylab: "Dim2 (21.4%)", xoff: 14, yoff: 8, xlab-off: 42, ylab-off: 48, tick: 13pt, lab: 16pt)
  pl(u, ((X(0), 22), (X(0), 700)), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  pl(u, ((92, Y(0)), (800, Y(0))), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 样本点（三组颜色）
  let cols = (rgb("#F8766D"), rgb("#00BA38"), rgb("#619CFF"))
  for i in range(0, 60) { let xv = -4.2 + 2.2 * rnd(i, seed: 3); let yv = 1.4 + 2.0 * rnd(i, seed: 5); dot(u, X(xv), Y(yv), r: 4.2, fill: cols.at(0)) }
  for i in range(0, 60) { let xv = -3.6 + 2.6 * rnd(i, seed: 9); let yv = -1.6 + 1.2 * rnd(i, seed: 11); dot(u, X(xv), Y(yv), r: 4.2, fill: cols.at(1)) }
  for i in range(0, 60) { let xv = 0.4 + 3.6 * rnd(i, seed: 15); let yv = -1.0 + 1.8 * rnd(i, seed: 17); dot(u, X(xv), Y(yv), r: 4.2, fill: cols.at(2)) }
  // 变量箭头（灰蓝）与标签
  let blue = rgb("#6C8EBF")
  let vars = (("Alcohol", 1.0, 3.4, 0.9, 3.9), ("Proline", 3.8, 2.8, 4.0, 3.4), ("MalicAcid", 3.8, 0.3, 4.1, 0.9), ("Ash", 3.4, -1.2, 3.7, -1.0), ("Mg", 2.6, -2.2, 2.9, -2.2), ("Hue", -4.2, 0.6, -4.7, 1.1), ("OD", -4.0, -1.2, -4.6, -1.5), ("Proa", 4.0, 0.8, 4.3, 1.4))
  for (name, vx, vy, lx, ly) in vars {
    arw(u, X(0), Y(0), X(vx), Y(vy), stroke: 1.5pt + blue, fill: blue, scale: 0.55)
    txt(u, X(lx), Y(ly), name, size: 14pt, fill: blue, anchor: "west")
  }
  // 图例
  let labs = ("bar", "bar", "bar")
  txt(u, 805, 640, "分组", size: 15pt, anchor: "west")
  for i in range(3) {
    let yy = 680 + i * 26
    dot(u, 820, yy, r: 5, fill: cols.at(i))
    txt(u, 838, yy, "Group " + str(i + 1), size: 13pt, anchor: "west")
  }
})
