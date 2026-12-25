// 图 5.18：单分面（3）的目标值 y 频数直方图（中间高、两侧稀疏）
#set page(width: 14cm, height: 14cm * 740 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 740
#let u = 14cm / W
#let X(v) = 160 + (v + 10) * 31.5
#let Y(c) = 590 - c * 6.6

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  rect(u, 138, 30, 1168, 78, fill: rgb("#E3E3E3"), color: ink, thick: 1.1pt)
  lbl(u, 653, 54, [3], size: 10pt)
  rect(u, 105, 78, 1168, 600, fill: white, color: ink, thick: 1.1pt)
  for v in (-10, 0, 10, 20) { seg(u, X(v), 78, X(v), 600, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for c in (0, 20, 40, 60) { seg(u, 105, Y(c), 1168, Y(c), color: rgb("#EBEBEB"), thick: 0.6pt) }
  let bars = ((-9.5, -8.5, 1), (-5.5, -4.5, 1), (-3.5, -2.5, 4), (-2.5, -1.5, 3), (-1.5, -0.5, 1), (-0.5, 0.5, 74), (0.5, 1.5, 8), (1.5, 2.5, 7), (2.5, 3.5, 1), (4.5, 5.5, 1), (14.5, 15.5, 1), (22.5, 23.5, 1))
  for (a, b, c) in bars { rect(u, X(a), Y(c), X(b), Y(0), fill: rgb("#7A7A7A"), color: rgb("#E0E0E0"), thick: 0.8pt) }
  for (v, s) in ((-10, "−10"), (0, "0"), (10, "10"), (20, "20")) { seg(u, X(v), 600, X(v), 612, color: ink, thick: 1.1pt); lbl(u, X(v), 638, s, size: 10pt) }
  for (c, s) in ((0, "0"), (20, "20"), (40, "40"), (60, "60")) { seg(u, 93, Y(c), 105, Y(c), color: ink, thick: 1.1pt); lbl(u, 85, Y(c) + 1, s, size: 10pt, anchor: "east") }
  lbl(u, 45, 330, [计数], size: 11pt, rot: -90deg)
  lbl(u, 640, 695, [y], size: 12pt)
})
