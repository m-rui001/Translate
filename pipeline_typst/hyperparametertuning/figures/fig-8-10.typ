// 图 8.10：5 个参数（x1..x5）在 0..1 范围内的轨迹对比
#set page(width: 14cm, height: 14cm * 628 / 1118, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1118
#let H = 628
#let u = 14cm / W
#let X(v) = 175 + v * 720
#let Y(v) = 530 - (v - 3.0) / 10.5 * 450

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  for v in (0.0, 0.25, 0.5, 0.75, 1.0) { seg(u, X(v), 70, X(v), 530, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for v in (5.0, 7.5, 10.0) { seg(u, 175, Y(v), 895, Y(v), color: rgb("#EBEBEB"), thick: 0.6pt) }

  let c1 = rgb("#F8766D")
  let c2 = rgb("#A3A500")
  let c3 = rgb("#00BF7D")
  let c4 = rgb("#00B0F6")
  let c5 = rgb("#E76BF3")

  // x1：先升后降再略升
  let s1 = ((0, 8.5), (0.1, 9.2), (0.25, 10.0), (0.35, 9.8), (0.45, 8.8), (0.55, 7.3), (0.68, 5.0), (0.78, 3.9), (0.88, 3.6), (0.95, 3.7), (1.0, 4.0))
  spline(u, s1.map(p => (X(p.at(0)), Y(p.at(1)))), color: c1, thick: 1.5pt)
  // x2：阶梯下降
  let s2 = ((0, 6.4), (0.02, 6.4), (0.02, 6.0), (0.08, 6.0), (0.08, 5.6), (0.15, 5.6), (0.15, 5.2), (0.22, 5.2), (0.22, 4.8), (0.30, 4.8), (0.30, 4.4), (0.38, 4.4), (0.38, 4.0), (0.46, 4.0), (0.46, 3.8), (0.55, 3.8), (0.55, 3.6), (0.75, 3.6), (0.75, 3.5), (1.0, 3.5))
  poly(u, s2.map(p => (X(p.at(0)), Y(p.at(1)))), color: c2, thick: 1.5pt)
  // x3：缓慢上升后尖峰
  let s3 = ((0, 3.7), (0.1, 3.55), (0.25, 4.0), (0.4, 4.6), (0.5, 5.0), (0.6, 5.3), (0.7, 5.9), (0.78, 6.9), (0.85, 8.6), (0.90, 10.5), (0.93, 11.6), (0.95, 11.2), (0.98, 10.1), (1.0, 9.7))
  spline(u, s3.map(p => (X(p.at(0)), Y(p.at(1)))), color: c3, thick: 1.6pt)
  // x4：低位水平线
  let s4 = ((0, 3.72), (0.5, 3.72), (0.878, 3.5), (1.0, 3.5))
  poly(u, s4.map(p => (X(p.at(0)), Y(p.at(1)))), color: c4, thick: 1.5pt)
  // x5：高位水平，0.5 处跌落
  let s5 = ((0, 5.92), (0.5, 5.92), (0.5, 3.5), (1.0, 3.5))
  poly(u, s5.map(p => (X(p.at(0)), Y(p.at(1)))), color: c5, thick: 1.5pt)

  // 末端实心点
  for (v, col) in ((3.72, c4), (3.5, c2), (3.5, c5), (3.5, c4), (3.76, c1), (3.5, c3)) { circ(u, X(0.878), Y(v), 4.4, fill: col, color: none) }

  rect(u, 175, 70, 895, 530, fill: none, color: ink, thick: 1.1pt)
  for (v, s) in ((0.00, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.00, "1.00")) { seg(u, X(v), 530, X(v), 542, color: ink, thick: 1.1pt); lbl(u, X(v), 566, s, size: 9pt) }
  for (v, s) in ((5.0, "5.0"), (7.5, "7.5"), (10.0, "10.0")) { seg(u, 163, Y(v), 175, Y(v), color: ink, thick: 1.1pt); lbl(u, 154, Y(v), s, size: 9pt, anchor: "east") }
  lbl(u, 62, 300, [y], size: 11pt, rot: -90deg)

  // 图例
  lbl(u, 955, 285, [名称], size: 12pt, anchor: "west")
  for (k, name, col) in ((0, [x1], c1), (1, [x2], c2), (2, [x3], c3), (3, [x4], c4), (4, [x5], c5)) {
    let yy = 330 + k * 34
    seg(u, 955, yy, 995, yy, color: col, thick: 1.6pt)
    circ(u, 975, yy, 4.8, fill: col, color: none)
    lbl(u, 1008, yy, name, size: 10pt, anchor: "west")
  }
})
