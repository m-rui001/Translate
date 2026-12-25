// 乌龟数据 PCA 双标图（分组散点 + 变量箭头，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.43cm, height: 12.86cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.43 / 640
#let X(v) = 100 + (v + 4) * 70
#let Y(v) = 560 - (v + 1.3) * 100
#context canvas({
  bg(u, 640, 720)
  gpanel(u, 78, 22, 520, 620, gx: (X(-4), X(-2), X(0), X(2), X(4)), gy: (Y(-1), Y(0), Y(1), Y(2), Y(3), Y(4)))
  gaxis(u, 78, 22, 520, 620,
    xticks: ((X(-4), "-4"), (X(-2), "-2"), (X(0), "0"), (X(2), "2"), (X(4), "4")),
    yticks: ((Y(-1), "-1"), (Y(0), "0"), (Y(1), "1"), (Y(2), "2"), (Y(3), "3"), (Y(4), "4")),
    xlab: "Dim1 (46.4%)", ylab: "Dim2 (31.9%)", xoff: 14, yoff: 8, xlab-off: 40, ylab-off: 46, tick: 11pt, lab: 14pt)
  pl(u, ((X(0), Y(-1.25)), (X(0), Y(4.3))), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  pl(u, ((X(-3.9), Y(0)), (X(4.4), Y(0))), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  // 两组点：f（粉红圆）沿上支，m（青绿三角）沿下支
  for i in range(0, 42) {
    let xv = -3.6 + 6.5 * rnd(i, seed: 3)
    let yv = 0.42 * xv + 2.1 + 0.35 * gauss(i, seed: 5)
    dot(u, X(xv), Y(yv), r: 3.2, fill: rgb("#F8766D"))
  }
  for i in range(0, 42) {
    let xv = -3.6 + 6.5 * rnd(i, seed: 9)
    let yv = -0.55 * xv - 0.9 + 0.3 * gauss(i, seed: 11)
    let cx = X(xv); let cy = Y(yv); let rr = 4.0
    let tri = ((cx, cy - rr), (cx - rr * 0.9, cy + rr * 0.8), (cx + rr * 0.9, cy + rr * 0.8))
    draw.line(..tri.map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#00BA38"), stroke: none)
  }
  // 变量箭头（灰蓝色）与标签
  let blue = rgb("#6C8EBF")
  let vars = (("length", 3.6, 1.8, 2.9, 2.7), ("宽度", 3.4, 0.6, 3.5, 1.5), ("身高", 3.1, -1.1, 3.2, -0.45))
  for (name, vx, vy, lx, ly) in vars {
    arw(u, X(0), Y(0), X(vx), Y(vy), stroke: 1.6pt + blue, fill: blue, scale: 0.6)
    txt(u, X(lx), Y(ly), name, size: 13pt, fill: blue, anchor: "west")
  }
  // 图例
  draw.rect(P(u, 535, 330), P(u, 638, 420), fill: rgb("#F2F2F2"), stroke: none)
  txt(u, 546, 348, "分组", size: 13pt, anchor: "west")
  dot(u, 554, 376, r: 5, fill: rgb("#F8766D")); txt(u, 568, 376, "f", size: 12pt, anchor: "west")
  let cx = 554; let cy = 402; let rr = 5
  draw.line(..((cx, cy - rr), (cx - rr, cy + rr), (cx + rr, cy + rr)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#00BA38"), stroke: none)
  txt(u, 568, 402, "m", size: 12pt, anchor: "west")
})
