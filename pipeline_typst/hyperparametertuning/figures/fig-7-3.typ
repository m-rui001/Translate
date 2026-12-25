// 图 7.3：10 个候选配置的 RMSE（折线）
#set page(width: 10cm, height: 10cm * 767 / 939, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 939
#let H = 767
#let u = 10cm / W

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  // 面板：x 1..10 → [135,785]；y 0.480..0.500 → y 680..50
  let X(v) = 135 + (v - 1) * 72
  let Y(v) = 680 - (v - 0.480) / 0.020 * 630
  rect(u, 135, 50, 800, 680, fill: white, color: ink, thick: 1.2pt)
  let vals = (0.4889, 0.4893, 0.4862, 0.4877, 0.4930, 0.4873, 0.4861, 0.4914, 0.4880, 0.4891)
  let pts = ()
  for i in range(0, 10) { pts.push((X(i + 1), Y(vals.at(i)))) }
  poly(u, pts, color: ink, thick: 1.1pt)
  for i in range(0, 10) { seg(u, X(i + 1), 680, X(i + 1), 692, color: ink, thick: 1.1pt); lbl(u, X(i + 1), 720, i + 1, size: 10pt) }
  for v in (0.480, 0.485, 0.490, 0.495, 0.500) { seg(u, 123, Y(v), 135, Y(v), color: ink, thick: 1.1pt); lbl(u, 112, Y(v), str(calc.round(v, digits: 3)), size: 10pt, rot: -90deg) }
  lbl(u, 55, 365, [RMSE], size: 12pt, rot: -90deg)
})
