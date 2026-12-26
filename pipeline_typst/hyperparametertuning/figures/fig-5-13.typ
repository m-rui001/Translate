// 图 5.13：Severity 随检验统计量 y 变化的 S 形曲线，标出临界值 μ1 与观测ȳ
#set page(width: 14cm, height: 14cm * 563 / 1439, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1439
#let H = 563
#let u = 14cm / W
#let X(v) = 200 + v * 700
#let Y(v) = 430 - v * 370

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  let sc = ((0.0, 1.0), (0.3, 0.99), (0.4, 0.97), (0.48, 0.92), (0.55, 0.84), (0.62, 0.72), (0.68, 0.58), (0.74, 0.42), (0.80, 0.27), (0.86, 0.16), (0.92, 0.08), (1.0, 0.04), (1.2, 0.02), (1.5, 0.015))
  spline(u, sc.map(p => (X(p.at(0)), Y(p.at(1)))), color: ink, thick: 2.2pt)
  // 参考线
  seg(u, X(0.5), Y(1.02), X(0.5), Y(0.0), color: ink, thick: 1.2pt, dash: "dashed")
  seg(u, X(0.7), Y(1.02), X(0.7), Y(0.0), color: ink, thick: 1.2pt, dash: "dashed")
  lbl(u, X(0.5), Y(0.0) + 24, [$mu_1$], size: 11pt)
  lbl(u, X(0.7), Y(0.0) + 24, [$overline(y)$], size: 11pt)
  rect(u, 185, 42, 1185, 440, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0"), (1.5, "1.5")) { seg(u, X(v), 440, X(v), 452, color: ink, thick: 1.1pt); lbl(u, X(v), 478, s, size: 10.5pt) }
  for (v, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) { seg(u, 173, Y(v), 185, Y(v), color: ink, thick: 1.1pt); lbl(u, 165, Y(v) + 1, s, size: 10.5pt, anchor: "east") }
  lbl(u, 75, 240, [严重性], size: 11.5pt, rot: -90deg)
  lbl(u, 685, 540, [y], size: 12pt)
})
