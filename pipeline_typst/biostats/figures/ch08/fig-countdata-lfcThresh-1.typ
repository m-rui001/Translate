// 四种 log2 倍数变化阈值规则（四联散点图，手写 CeTZ，灰色点云为确定性示意）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 8.64cm, height: 28.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 8.64 / 432
#let X(v) = 68 + (v + 1) * 332 / 6
// 每个面板的局部 y 变换
#let Y(i, v) = 322 + i * 355 - v * 120
#context canvas({
  bg(u, 432, 1440)
  for i in range(4) {
    let y0 = 22 + i * 355; let y1 = 330 + i * 355
    rect(u, 60, y0, 408, y1, fill: white, stroke: 0.9pt + black)
    // 坐标轴与刻度
    for (v, lab) in ((-1, "1e-01"), (1, "1e+01"), (3, "1e+03"), (5, "1e+05")) {
      txt(u, X(v), y1 + 14, lab, size: 10pt)
      ln(u, X(v), y1, X(v), y1 + 3, stroke: 0.6pt + black)
    }
    for (v, lab) in ((-2, "-2"), (-1, "-1"), (0, "0"), (1, "1"), (2, "2")) {
      txt(u, 54, Y(i, v), lab, size: 10pt, anchor: "east")
      ln(u, 57, Y(i, v), 60, Y(i, v), stroke: 0.6pt + black)
    }
    // 灰色点云：沿 y=0 的漏斗形，左端极宽
    let grey = rgb("#9C9C9C")
    for k in range(0, 2500) {
      let xv = -0.85 + 5.7 * rnd(k, seed: 31 + i * 0)
      let spread = 0.15 + 2.0 * calc.exp(-((xv + 0.4) * (xv + 0.4)) / 1.6)
      let yv = gauss(k, seed: 17) * spread * 0.55
      if calc.abs(yv) < 2.3 { dot(u, X(xv), Y(i, yv), r: 1.05, fill: grey) }
    }
    // 上下边界三角形（|y|≈2.4）
    for k in range(0, 45) {
      let xv = -0.85 + 1.0 * rnd(k, seed: 41)
      for sgn in (-1, 1) {
        let cx = X(xv); let cy = Y(i, sgn * 2.42); let rr = 3.0
        let tri = if sgn > 0 { ((cx, cy - rr), (cx - rr, cy + rr * 0.7), (cx + rr, cy + rr * 0.7)) } else { ((cx, cy + rr), (cx - rr, cy - rr * 0.7), (cx + rr, cy - rr * 0.7)) }
        draw.line(..tri.map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#9C9C9C"), stroke: none)
      }
    }
    // 蓝色阈值线与蓝色显著点
    let blue = rgb("#0000FF")
    if i == 0 or i == 1 or i == 2 { ln(u, 60, Y(i, 0.5), 408, Y(i, 0.5), stroke: 1.2pt + rgb("#1E90FF")) }
    if i == 0 or i == 1 or i == 3 { ln(u, 60, Y(i, -0.5), 408, Y(i, -0.5), stroke: 1.2pt + rgb("#1E90FF")) }
    ln(u, 60, Y(i, 0), 408, Y(i, 0), stroke: 1.4pt + black)
    for k in range(0, 260) {
      let xv = 0.0 + 5.4 * rnd(k, seed: 51)
      let yv = 0.0; let ok = false
      if i == 0 { yv = (if rnd(k, seed: 53) > 0.5 { 1 } else { -1 }) * (0.52 + 1.9 * rnd(k, seed: 55) * calc.exp(-(xv - 2.2) * (xv - 2.2) / 3.0)); ok = calc.abs(yv) > 0.5 and calc.abs(yv) < 2.35 }
      if i == 1 { yv = gauss(k, seed: 57) * 0.19; ok = calc.abs(yv) < 0.5 and xv > 0.9 }
      if i == 2 { yv = 0.52 + 1.8 * rnd(k, seed: 59) * calc.exp(-(xv - 2.2) * (xv - 2.2) / 3.0); ok = yv < 2.35 and xv > -0.2 }
      if i == 3 { yv = -(0.52 + 1.8 * rnd(k, seed: 61) * calc.exp(-(xv - 2.2) * (xv - 2.2) / 3.0)); ok = yv > -2.35 and xv > -0.2 }
      if ok { dot(u, X(xv), Y(i, yv), r: 1.25, fill: blue) }
    }
  }
})
