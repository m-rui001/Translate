// 图 8.9：5 个变量（x1..x5）的平行坐标图与最优样本曲线（bestPercent 着色）
#set page(width: 14cm, height: 14cm * 692 / 1118, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1118
#let H = 692
#let u = 14cm / W
#let rnd(i, j) = calc.rem(calc.abs(calc.sin(i * 12.9898 + j * 78.233) * 43758.5453), 1.0)

// x 轴：x1..x5 → 130..700；y ∈ [0, 1.3] → 540..60
#let X(k) = 130 + k * 142.5
#let Y(v) = 540 - v / 1.3 * 480

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  for k in range(0, 5) { seg(u, X(k), 60, X(k), 540, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for v in (0.0, 0.5, 1.0) { seg(u, 130, Y(v), 700, Y(v), color: rgb("#EBEBEB"), thick: 0.6pt) }

  // 生成若干条典型曲线（背景浅灰）
  let vals = (
    (0.0, 0.0, 0.0, 0.0, 0.0),
    (0.0, 0.45, 0.75, 0.0, 0.0),
    (0.85, 0.92, 0.1, 0.0, 0.0),
    (1.0, 0.85, 0.85, 0.0, 0.0),
    (0.85, 0.98, 0.9, 1.0, 0.0),
    (0.0, 0.45, 0.1, 1.0, 0.0),
    (1.0, 1.0, 1.0, 1.0, 1.0),
  )
  for i in range(0, 16) {
    let pts = ()
    for k in range(0, 5) {
      let v = 0.0
      if k == 0 { v = rnd(i, 1) * 0.2 }
      else if k == 1 { v = rnd(i, 2) }
      else if k == 2 { v = rnd(i, 3) * 0.35 }
      else if k == 3 { v = if rnd(i, 4) < 0.5 { 1.0 } else { 0.0 } }
      else { v = if rnd(i, 5) < 0.5 { 1.0 } else { 0.0 } }
      pts.push((X(k), Y(v)))
    }
    spline(u, pts, color: luma(220), thick: 0.7pt)
  }
  for arr in vals {
    spline(u, arr.enumerate().map(p => (X(p.at(0)), Y(p.at(1)))), color: luma(175), thick: 0.9pt)
  }
  // 绿色最优曲线（4 条近似重合）
  let green = (0.82, 0.96, 0.15, 0.98, 1.0)
  for d in (-0.02, 0.0, 0.03, 0.05) {
    let pts = ()
    for k in range(0, 5) { pts.push((X(k), Y(green.at(k) + d * (if k == 2 { 4 } else { 1 })))) }
    spline(u, pts, color: rgb("#4CA64C"), thick: 1.4pt)
  }
  // 散点（灰色/黑色/绿色）
  for k in range(0, 5) {
    for i in range(0, 7) {
      let v = if k == 0 { (0.0, 0.5, 0.85, 1.0, 0.5, 1.0, 0.0).at(i) } else if k == 1 { (0.0, 0.45, 0.8, 0.95, 1.0, 0.45, 0.0).at(i) } else if k == 2 { (0.0, 0.1, 0.3, 0.6, 0.9, 1.0, 0.15).at(i) } else if k == 3 { (0.0, 0.0, 0.0, 1.0, 1.0, 0.0, 1.0).at(i) } else { (0.0, 0.0, 0.0, 1.0, 0.0, 1.0, 1.0).at(i) }
      circ(u, X(k), Y(v), 4.0, fill: rgb(160, 160, 160, 60%), color: none)
    }
  }
  for (k, v, col) in ((0, 0.85, rgb("#4CA64C")), (1, 0.96, rgb("#262626")), (1, 0.82, rgb("#262626")), (2, 0.15, rgb("#4CA64C")), (3, 0.98, rgb("#4CA64C")), (4, 1.0, rgb("#4CA64C")), (0, 1.0, rgb("#262626")), (2, 1.0, rgb("#262626"))) {
    circ(u, X(k), Y(v), 4.4, fill: col, color: none)
  }

  rect(u, 130, 60, 700, 540, fill: none, color: ink, thick: 1.1pt)
  for (k, s) in ((0, [x1]), (1, [x2]), (2, [x3]), (3, [x4]), (4, [x5])) { lbl(u, X(k), 566, s, size: 10pt) }
  for (v, s) in ((0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0")) { lbl(u, 118, Y(v) + 1, s, size: 9pt, anchor: "east") }
  lbl(u, 500, 608, [变量], size: 11pt)
  lbl(u, 55, 300, [值], size: 11pt, rot: -90deg)

  // 图例
  lbl(u, 760, 240, [最佳百分比], size: 11pt, anchor: "west")
  for (k, name, col) in ((0, ">=0%", luma(220)), (1, ">=25%", luma(175)), (2, ">=50%", rgb("#3A3A3A")), (3, ">=75%", rgb("#4CA64C"))) {
    let yy = 290 + k * 36
    circ(u, 772, yy, 4.8, fill: col, color: none)
    lbl(u, 792, yy, name, size: 10pt, anchor: "west")
  }
})
