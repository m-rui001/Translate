// MA 图：log 倍数变化 vs. 平均归一化计数（手写 CeTZ，散点为确定性示意）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11cm, height: 11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.0 / 720
// 坐标：log10(mean) ∈ [-1,5] 映射到 x 70..700；y ∈ [-2.4,2.4] 映射到 640..20
#let X(v) = 70 + (v + 1) * 630 / 6
#let Y(v) = 330 - v * 130
#context canvas({
  bg(u, 720, 720)
  rect(u, 62, 12, 706, 648, fill: white, stroke: 0.9pt + black)
  gaxis(u, 62, 12, 706, 648,
    xticks: ((X(-1), "1e-01"), (X(1), "1e+01"), (X(3), "1e+03"), (X(5), "1e+05")),
    yticks: ((Y(-2), "-2"), (Y(-1), "-1"), (Y(0), "0"), (Y(1), "1"), (Y(2), "2")),
    xlab: "mean of normalized 计数", ylab: "log fold change", xoff: 18, yoff: 8, xlab-off: 46, ylab-off: 62, tick: 11pt, lab: 13pt)
  // 灰色背景点云：沿 y=0 呈纺锤形，向两端收窄
  let grey = rgb("#9A9A9A")
  for i in range(0, 2600) {
    let t = rnd(i, seed: 11)
    let xv = -1 + 6 * t
    let spread = 0.25 + 1.9 * calc.exp(-((xv + 0.2) * (xv + 0.2)) / 2.2)
    let yv = gauss(i, seed: 5) * spread * 0.62
    if calc.abs(yv) < 2.25 and xv > -0.88 { dot(u, X(xv), Y(yv), r: 1.15, fill: grey) }
  }
  // 蓝色显著点（分布在两侧尾部）
  let blue = rgb("#1F6FB4")
  for i in range(0, 760) {
    let xv = -0.4 + 4.4 * rnd(i, seed: 21)
    let sgn = if rnd(i, seed: 23) > 0.5 { 1 } else { -1 }
    let yv = sgn * calc.min(1.95, 0.50 + 1.25 * calc.exp(-((xv - 1.9) * (xv - 1.9)) / 2.0) * (0.35 + 0.9 * rnd(i, seed: 27)))
    if rnd(i, seed: 29) < 0.78 { dot(u, X(xv), Y(yv), r: 1.2, fill: blue) }
  }
  // 两侧边界处的三角形点（落在 y=±2 线上）
  for i in range(0, 40) {
    let xv = if i < 22 { -0.92 + 0.55 * rnd(i, seed: 31) } else { 0.8 + 4.0 * rnd(i, seed: 37) }
    if i >= 22 and i < 34 { continue }
    for sgn in (-1, 1) {
      let cx = X(xv); let cy = Y(sgn * 2.0)
      let rr = 3.4
      let tri = ((cx, cy - rr * sgn), (cx - rr, cy + rr * 0.7 * sgn), (cx + rr, cy + rr * 0.7 * sgn))
      draw.line(..tri.map(p => P(u, p.at(0), p.at(1))), close: true, fill: blue, stroke: none)
    }
  }
  // y=0 参考线
  ln(u, 62, Y(0), 706, Y(0), stroke: 0.9pt + black)
})
