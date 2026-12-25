// 图 4.3：二维散点图（x2 与另一变量），10 个观测点
#set page(width: 10cm, height: 10cm * 676 / 768, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 768
#let H = 676
#let u = 10cm / W

// 数据坐标 → 像素：x=0 在 355，y=0 在 252
#let X(v) = 355 + v * 280
#let Y(v) = 252 - v * 256

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 网格
  for x in (X(-0.5), X(0.0), X(0.5), X(0.25), X(-0.25), X(0.75), X(-0.75)) { seg(u, x, 58, x, 512, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for y in (Y(-0.5), Y(0.0), Y(0.5), Y(-0.25), Y(0.25), Y(0.75), Y(-0.75)) { seg(u, 130, y, 640, y, color: rgb("#EBEBEB"), thick: 0.6pt) }
  rect(u, 164, 58, 640, 512, fill: none, color: ink, thick: 1.4pt)

  let pts = ((-0.65, 0.57), (-0.55, -0.22), (-0.42, 0.19), (-0.32, -0.81), (0.16, 0.83), (0.15, 0.55), (0.10, -0.20), (0.45, -0.48), (0.42, 0.33), (0.72, -0.76))
  for (a, b) in pts { circ(u, X(a), Y(b), 7.2, fill: ink, color: none) }

  // 刻度与标签
  for (v, s) in ((-0.5, "−0.5"), (0.0, "0.0"), (0.5, "0.5")) {
    seg(u, X(v), 512, X(v), 524, color: ink, thick: 1.2pt)
    lbl(u, X(v), 552, s, size: 11pt)
  }
  for (v, s) in ((-0.5, "−0.5"), (0.0, "0.0"), (0.5, "0.5")) {
    seg(u, 152, Y(v), 164, Y(v), color: ink, thick: 1.2pt)
    lbl(u, 138, Y(v) + 1, s, size: 11pt, anchor: "east")
  }
  lbl(u, 58, 285, [x2], size: 13pt, rot: -90deg)
  lbl(u, 390, 605, [x1], size: 13pt)
})
