// 乌龟数据前两维排序散点（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12.8cm, height: 9.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 12.8 / 640
#let X(v) = 110 + (v + 3.5) * 78
#let Y(v) = 520 - (v + 1.2) * 120
#context canvas({
  bg(u, 640, 480)
  gpanel(u, 88, 18, 520, 560, gx: (X(-2), X(0), X(2)), gy: (Y(-1), Y(0), Y(1), Y(2), Y(3)))
  gaxis(u, 88, 18, 520, 560,
    xticks: ((X(-2), "-2"), (X(0), "0"), (X(2), "2")),
    yticks: ((Y(-1), "-1"), (Y(0), "0"), (Y(1), "1"), (Y(2), "2"), (Y(3), "3")),
    xlab: "宽度", ylab: "身高", xoff: 14, yoff: 8, xlab-off: 42, ylab-off: 42, tick: 12pt, lab: 15pt)
  let red = rgb("#F8766D"); let blue = rgb("#619CFF")
  // f 组（红点）沿上支，m 组（蓝三角）沿下支
  for i in range(0, 70) {
    let xv = -1.2 + 2.6 * rnd(i, seed: 3); let yv = 0.7 * (xv + 1.2) + 1.9 + 0.25 * gauss(i, seed: 5)
    dot(u, X(xv), Y(yv), r: 4.2, fill: red)
  }
  for i in range(0, 70) {
    let xv = -1.2 + 2.8 * rnd(i, seed: 9); let yv = 0.7 * (xv + 1.2) + 0.1 + 0.25 * gauss(i, seed: 11)
    let cx = X(xv); let cy = Y(yv); let rr = 4.6
    draw.line(..((cx, cy - rr), (cx - rr * 0.9, cy + rr * 0.8), (cx + rr * 0.9, cy + rr * 0.8)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: blue, stroke: none)
  }
  // 图例
  txt(u, 535, 90, "sex", size: 15pt, anchor: "west")
  dot(u, 548, 130, r: 6, fill: red); txt(u, 568, 130, "f", size: 14pt, anchor: "west")
  let cx = 548; let cy = 160; let rr = 6
  draw.line(..((cx, cy - rr), (cx - rr, cy + rr), (cx + rr, cy + rr)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: blue, stroke: none)
  txt(u, 568, 160, "m", size: 14pt, anchor: "west")
})
