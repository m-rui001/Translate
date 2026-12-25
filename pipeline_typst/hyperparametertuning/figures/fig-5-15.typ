// 图 5.15：两个分面（1、2）的目标值 y 频数直方图
#set page(width: 14cm, height: 14cm * 740 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 740
#let u = 14cm / W

#let panel(x0, x1, title, bars) = {
  rect(u, x0, 30, x1, 78, fill: rgb("#E3E3E3"), color: ink, thick: 1.1pt)
  lbl(u, (x0 + x1) / 2, 54, title, size: 10pt)
  rect(u, x0, 78, x1, 600, fill: white, color: ink, thick: 1.1pt)
  let X(v) = x0 + 20 + v * 180
  let Y(c) = 590 - c * 46
  for v in (0, 1, 2, 3, 4, 5) { seg(u, X(v), 78, X(v), 600, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for c in (0, 2.5, 5.0, 7.5) { seg(u, x0, Y(c), x1, Y(c), color: rgb("#EBEBEB"), thick: 0.6pt) }
  for (a, b, c) in bars { rect(u, X(a), Y(c), X(b), Y(0), fill: rgb("#7A7A7A"), color: rgb("#E0E0E0"), thick: 0.8pt) }
  for (v, s) in ((0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4"), (5, "5")) { seg(u, X(v), 600, X(v), 612, color: ink, thick: 1.1pt); lbl(u, X(v), 638, s, size: 10pt) }
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  panel(135, 650, [1], ((0.0, 0.25, 9), (0.25, 0.5, 8), (2.4, 2.65, 2), (2.65, 2.9, 1)))
  panel(672, 1175, [2], ((0.0, 0.25, 8), (0.25, 0.5, 4), (0.5, 0.75, 4), (1.1, 1.35, 2), (2.5, 2.75, 1), (4.6, 4.85, 1)))
  for (c, s) in ((0, "0.0"), (2.5, "2.5"), (5.0, "5.0"), (7.5, "7.5")) { seg(u, 123, 590 - c * 46, 135, 590 - c * 46, color: ink, thick: 1.1pt); lbl(u, 115, 590 - c * 46 + 1, s, size: 10pt, anchor: "east") }
  lbl(u, 62, 330, [计数], size: 11pt, rot: -90deg)
  lbl(u, 655, 700, [y], size: 12pt)
})
