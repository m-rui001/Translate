// 效应量的先验与后验密度（正态近似，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12cm, height: 8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 12.0 / 480
#let X(v) = 60 + (v + 1.0) * 370 / 2.5
#let Y(v) = 278 - v * 58
// 正态密度曲线
#let curve(mu, sd, col, dash: none) = {
  let pts = ()
  for k in range(0, 121) {
    let x = -1.0 + 2.5 * k / 120
    let d = calc.exp(-((x - mu) * (x - mu)) / (2 * sd * sd)) / (sd * calc.sqrt(2 * calc.pi))
    pts.push((X(x), Y(d)))
  }
  if dash == none { pl(u, pts, stroke: 1.4pt + col) } else { pl(u, pts, stroke: (paint: col, thickness: 1.4pt, dash: "dashed")) }
}
#context canvas({
  bg(u, 480, 320)
  gpanel(u, 52, 14, 462, 285, gx: (X(-1), X(-0.5), X(0), X(0.5), X(1), X(1.5)), gy: (Y(0), Y(1), Y(2), Y(3), Y(4)))
  gaxis(u, 52, 14, 462, 285,
    xticks: ((X(-1), "-1.0"), (X(-0.5), "-0.5"), (X(0), "0.0"), (X(0.5), "0.5"), (X(1), "1.0"), (X(1.5), "1.5")),
    yticks: ((Y(0), "0"), (Y(1), "1"), (Y(2), "2"), (Y(3), "3"), (Y(4), "4")),
    xlab: "β", xoff: 14, yoff: 8, xlab-off: 34, tick: 10pt, lab: 13pt)
  let blk = rgb("#222222"); let grn = rgb("#00A651"); let blu = rgb("#2C6FBB")
  // 黑色：先验或大尺度分布
  curve(0.0, 0.42, blk)
  // 绿色：虚线窄峰与实线宽峰
  curve(0.33, 0.22, grn, dash: "dashed")
  curve(0.63, 0.32, grn)
  // 蓝色：实线极窄峰与虚线峰
  curve(0.56, 0.095, blu)
  curve(0.58, 0.102, blu, dash: "dashed")
  // 各曲线峰值处圆点
  dot(u, X(0.0), Y(0.95), r: 3.4, fill: blk)
  dot(u, X(0.33), Y(1.82), r: 3.4, fill: grn)
  dot(u, X(0.63), Y(1.25), r: 3.4, fill: grn)
  dot(u, X(0.56), Y(4.20), r: 3.4, fill: blu)
  dot(u, X(0.58), Y(3.91), r: 3.4, fill: blu)
})
