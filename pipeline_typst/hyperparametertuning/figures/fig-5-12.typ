// 图 5.12：目标值 y 的频数直方图（分面 1）
#set page(width: 14cm, height: 14cm * 746 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 746
#let u = 14cm / W
#let X(v) = 175 + v * 255
#let Y(c) = 600 - c * 14.8

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  // 分面条
  rect(u, 138, 30, 1168, 78, fill: rgb("#E3E3E3"), color: ink, thick: 1.1pt)
  lbl(u, 653, 54, [1], size: 10pt)
  // 网格
  for v in (0, 1, 2, 3, 4) { seg(u, X(v), 78, X(v), 602, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for c in (0, 10, 20, 30) { seg(u, 138, Y(c), 1168, Y(c), color: rgb("#EBEBEB"), thick: 0.6pt) }
  // 直方图柱
  let bars = ((0.0, 0.12, 34), (0.12, 0.24, 29), (0.24, 0.36, 2), (1.95, 2.08, 1), (2.85, 2.98, 2), (2.98, 3.11, 3), (3.11, 3.24, 1), (3.24, 3.37, 1), (3.37, 3.50, 1), (3.50, 3.63, 3), (4.15, 4.28, 2), (4.28, 4.41, 1))
  for (a, b, c) in bars { rect(u, X(a), Y(c), X(b), Y(0), fill: rgb("#7A7A7A"), color: rgb("#E0E0E0"), thick: 0.8pt) }
  rect(u, 138, 78, 1168, 602, fill: none, color: ink, thick: 1.1pt)
  for (v, s) in ((0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4")) { seg(u, X(v), 602, X(v), 614, color: ink, thick: 1.1pt); lbl(u, X(v), 640, s, size: 10pt) }
  for (c, s) in ((0, "0"), (10, "10"), (20, "20"), (30, "30")) { seg(u, 126, Y(c), 138, Y(c), color: ink, thick: 1.1pt); lbl(u, 118, Y(c) + 1, s, size: 10pt, anchor: "east") }
  lbl(u, 65, 340, [计数], size: 11pt, rot: -90deg)
  lbl(u, 655, 695, [y], size: 12pt)
})
