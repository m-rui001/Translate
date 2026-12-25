// 图 5.7：两个分面（1、2）的变量 x 频数直方图
#set page(width: 14cm, height: 14cm * 735 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 735
#let u = 14cm / W

#let panel(x0, x1, title, bars) = {
  rect(u, x0, 30, x1, 78, fill: rgb("#E3E3E3"), color: ink, thick: 1.1pt)
  lbl(u, (x0 + x1) / 2, 54, title, size: 10pt)
  rect(u, x0, 78, x1, 590, fill: white, color: ink, thick: 1.1pt)
  let X(v) = x0 + 20 + (v + 24) * 10.4
  let Y(c) = 580 - c * 33
  for v in (-20, -10, 0, 10, 20, 30) { seg(u, X(v), 78, X(v), 590, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for c in (0, 5, 10, 15) { seg(u, x0, Y(c), x1, Y(c), color: rgb("#EBEBEB"), thick: 0.6pt) }
  for (a, b, c) in bars { rect(u, X(a), Y(c), X(b), Y(0), fill: rgb("#7A7A7A"), color: rgb("#E0E0E0"), thick: 0.8pt) }
  for (v, s) in ((-20, "−20"), (-10, "−10"), (0, "0"), (10, "10"), (20, "20"), (30, "30")) { seg(u, X(v), 590, X(v), 602, color: ink, thick: 1.1pt); lbl(u, X(v), 628, s, size: 10pt) }
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  panel(120, 665, [1], ((-25, -22, 1), (-22, -19, 1), (-19, -16, 1), (-16, -13, 1), (-13, -10, 3), (-10, -7, 1), (-7, -4, 2), (-4, -1, 4), (-1, 2, 6), (2, 5, 5), (5, 8, 3), (8, 11, 4), (11, 14, 3), (14, 17, 2), (17, 20, 1)))
  panel(675, 1185, [2], ((-14, -11, 1), (-11, -8, 1), (-8, -5, 2), (-5, -2, 4), (-2, 1, 5), (1, 4, 4), (4, 7, 2), (7, 10, 1), (10, 13, 2), (13, 16, 1), (16, 19, 1), (19, 22, 1), (22, 25, 2), (25, 28, 1)))
  for (c, s) in ((0, "0"), (5, "5"), (10, "10")) { seg(u, 108, 580 - c * 33, 120, 580 - c * 33, color: ink, thick: 1.1pt); lbl(u, 100, 580 - c * 33 + 1, s, size: 10pt, anchor: "east") }
  lbl(u, 55, 340, [计数], size: 11pt, rot: -90deg)
  lbl(u, 650, 700, [x], size: 12pt)
})
