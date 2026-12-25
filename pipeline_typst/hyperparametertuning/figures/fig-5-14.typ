// 图 5.14：目标值 y 的频数直方图（0–90 范围，右端堆积）
#set page(width: 14cm, height: 14cm * 665 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 665
#let u = 14cm / W
#let X(v) = 165 + v / 90 * 1000
#let Y(c) = 570 - c / 8 * 490

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  for v in (0, 25, 50, 75) { seg(u, X(v), 55, X(v), 570, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for c in (0, 2, 4, 6, 8) { seg(u, 110, Y(c), 1165, Y(c), color: rgb("#EBEBEB"), thick: 0.6pt) }
  let bars = ((0.0, 2.5, 4), (5.0, 7.5, 1), (12.5, 15.0, 1), (65.0, 67.5, 1), (67.5, 70.0, 1), (70.0, 72.5, 1), (72.5, 75.0, 2), (75.0, 77.5, 1), (77.5, 80.0, 8), (80.0, 82.5, 1), (82.5, 85.0, 3), (85.0, 87.5, 3), (87.5, 90.0, 3))
  for (a, b, c) in bars { rect(u, X(a), Y(c), X(b), Y(0), fill: rgb("#7A7A7A"), color: rgb("#E0E0E0"), thick: 0.8pt) }
  rect(u, 110, 55, 1165, 570, fill: none, color: ink, thick: 1.1pt)
  for (v, s) in ((0, "0"), (25, "25"), (50, "50"), (75, "75")) { seg(u, X(v), 570, X(v), 582, color: ink, thick: 1.1pt); lbl(u, X(v), 608, s, size: 10pt) }
  for (c, s) in ((0, "0"), (2, "2"), (4, "4"), (6, "6"), (8, "8")) { seg(u, 98, Y(c), 110, Y(c), color: ink, thick: 1.1pt); lbl(u, 90, Y(c) + 1, s, size: 10pt, anchor: "east") }
  lbl(u, 52, 320, [计数], size: 11pt, rot: -90deg)
  lbl(u, 640, 645, [y], size: 12pt)
})
