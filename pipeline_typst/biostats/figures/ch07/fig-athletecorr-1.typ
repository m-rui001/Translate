// 运动员 PCA 相关圆（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 10cm, height: 10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 10.0 / 480
#let X(v) = 80 + (v + 1.1) * 160
#let Y(v) = 240 - v * 160
#context canvas({
  bg(u, 480, 480)
  gpanel(u, 68, 30, 400, 400, fill: white, gx: (X(-1), X(-0.5), X(0), X(0.5), X(1)), gy: (Y(-1), Y(-0.5), Y(0), Y(0.5), Y(1)), grid: 0.5pt + rgb("#EBEBEB"))
  gaxis(u, 68, 30, 400, 400,
    xticks: ((X(-1), "-1.0"), (X(-0.5), "-0.5"), (X(0), "0.0"), (X(0.5), "0.5"), (X(1), "1.0")),
    yticks: ((Y(-1), "-1.0"), (Y(-0.5), "-0.5"), (Y(0), "0.0"), (Y(0.5), "0.5"), (Y(1), "1.0")),
    xlab: "Dim1 (34.1%)", ylab: "Dim2 (25.9%)", xoff: 14, yoff: 8, xlab-off: 42, ylab-off: 46, tick: 12pt, lab: 14pt)
  // 单位圆
  draw.circle(P(u, X(0), Y(0)), radius: 160 * u, fill: none, stroke: 1.4pt + rgb("#999999"))
  // 虚线零轴
  pl(u, ((X(0), Y(-1.08)), (X(0), Y(1.08))), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  pl(u, ((X(-1.08), Y(0)), (X(1.08), Y(0))), stroke: (paint: black, thickness: 1.1pt, dash: "dashed"))
  // 变量箭头（蓝色）及标签
  let blue = rgb("#0000EE")
  let vars = (("disc", -0.28, 0.88, -40, 22), ("weight", -0.62, 0.63, -84, 0), ("javel", -0.24, 0.52, -38, -30), ("pole", -0.88, 0.22, -104, 0), ("m110", -0.22, 0.06, -60, -22), ("m100", -0.68, -0.10, -96, -16), ("长", -0.30, -0.30, -46, -8), ("m400", -0.62, -0.55, -108, 14), ("m1500", 0.10, -0.75, -34, 26), ("high", -0.12, -0.10, 0, 0))
  for (name, vx, vy, ox, oy) in vars {
    if name != "high" { arw(u, X(0), Y(0), X(vx), Y(vy), stroke: 1.3pt + blue, fill: blue, scale: 0.45) }
    let lx = X(vx) + ox; let ly = Y(vy) + oy
    if name == "high" { lx = X(-0.33); ly = Y(-0.08) }
    txt(u, lx, ly, name, size: 13pt, fill: blue)
  }
})
