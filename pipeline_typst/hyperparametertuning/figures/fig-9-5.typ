// 图 9.5：xgboost 9 个超参数（x1..x9）的平行坐标图与最优样本曲线（bestPercent）
#set page(width: 14cm, height: 14cm * 647 / 1118, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1118
#let H = 647
#let u = 14cm / W
#let rnd(i, j) = calc.rem(calc.abs(calc.sin(i * 12.9898 + j * 78.233) * 43758.5453), 1.0)

#let X(k) = 150 + k * 64
#let Y(v) = 510 - v / 1.35 * 450

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  for k in range(0, 9) { seg(u, X(k), 55, X(k), 510, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for v in (0.0, 0.4, 0.8, 1.2) { seg(u, 150, Y(v), 662, Y(v), color: rgb("#EBEBEB"), thick: 0.6pt) }

  // 背景灰色曲线
  for i in range(0, 40) {
    let pts = ()
    for k in range(0, 9) {
      let v = rnd(i, k + 1)
      v = if k == 0 { if v < 0.3 { 0.1 } else if v < 0.6 { 0.5 } else if v < 0.8 { 0.85 } else { 1.0 } } else if k == 3 { v * 0.6 } else if k == 7 { if v < 0.3 { 0.1 } else if v < 0.5 { 0.45 } else if v < 0.7 { 0.6 } else { 0.9 } } else { v }
      pts.push((X(k), Y(v)))
    }
    spline(u, pts, color: luma(215), thick: 0.6pt)
  }
  // 中等灰色曲线
  for i in range(0, 8) {
    let pts = ()
    for k in range(0, 9) {
      let v = rnd(i + 60, k + 1)
      v = if k == 0 { 0.88 } else if k == 8 { 0.6 + v * 0.3 } else { v }
      pts.push((X(k), Y(v)))
    }
    spline(u, pts, color: luma(160), thick: 0.9pt)
  }
  // 绿色曲线与黑色曲线（少数高亮样本）
  let curves = (
    (0.9, 0.6, 0.78, 0.45, 0.92, 0.25, 0.55, 0.85, 0.6, rgb("#4CA64C")),
    (0.9, 0.6, 0.78, 0.45, 0.92, 0.25, 0.55, 0.85, 0.85, rgb("#4CA64C")),
    (0.9, 0.35, 0.4, 0.1, 0.45, 0.6, 0.3, 0.1, 0.15, rgb("#4CA64C")),
    (0.9, 0.8, 0.05, 0.12, 0.9, 0.1, 0.1, 0.4, 0.1, rgb("#4CA64C")),
    (0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, 0.9, luma(70)),
    (0.9, 0.35, 0.4, 0.1, 0.45, 0.6, 0.3, 0.1, 0.15, luma(70)),
  )
  for c in curves {
    let col = c.at(9)
    let pts = ()
    for k in range(0, 9) { pts.push((X(k), Y(c.at(k)))) }
    spline(u, pts, color: col, thick: 1.5pt)
  }
  // 各轴散点
  for k in range(0, 9) {
    for i in range(0, 16) {
      let v = rnd(i + 20, k + 1)
      v = if k == 0 { (0.1, 0.45, 0.85, 1.0, 0.5, 0.85, 1.0, 0.1, 0.45, 0.85, 0.5, 1.0, 0.1, 0.45, 0.85, 1.0).at(i) } else { v }
      circ(u, X(k), Y(v), 3.8, fill: rgb(150, 150, 150, 60%), color: none)
    }
  }

  rect(u, 150, 55, 662, 510, fill: none, color: ink, thick: 1.1pt)
  for k in range(0, 9) { lbl(u, X(k), 538, [#("x" + str(k + 1))], size: 9.5pt) }
  for (v, s) in ((0.0, "0.0"), (0.4, "0.4"), (0.8, "0.8"), (1.2, "1.2")) { lbl(u, 138, Y(v) + 1, s, size: 9pt, anchor: "east") }
  lbl(u, 62, 280, [值], size: 11pt, rot: -90deg)

  lbl(u, 740, 220, [最佳百分比], size: 12pt, anchor: "west")
  for (k, name, col) in ((0, ">=0%", luma(220)), (1, ">=25%", luma(175)), (2, ">=50%", luma(70)), (3, ">=75%", rgb("#4CA64C"))) {
    let yy = 270 + k * 36
    circ(u, 752, yy, 4.8, fill: col, color: none)
    lbl(u, 772, yy, name, size: 10pt, anchor: "west")
  }
})
