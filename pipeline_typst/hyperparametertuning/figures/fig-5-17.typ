// 图 5.17：两个分面（1、2）的目标值 y 频数直方图（大样本情形）
#set page(width: 14cm, height: 14cm * 747 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 747
#let u = 14cm / W

#let panel(x0, x1, title, bars) = {
  rect(u, x0, 30, x1, 78, fill: rgb("#E3E3E3"), color: ink, thick: 1.1pt)
  lbl(u, (x0 + x1) / 2, 54, title, size: 10pt)
  rect(u, x0, 78, x1, 600, fill: white, color: ink, thick: 1.1pt)
  let X(v) = x0 + 25 + v * 21.5
  let Y(c) = 590 - c * 5.0
  for v in (0, 5, 10, 15, 20, 25) { seg(u, X(v), 78, X(v), 600, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for c in (0, 25, 50, 75, 100) { seg(u, x0, Y(c), x1, Y(c), color: rgb("#EBEBEB"), thick: 0.6pt) }
  for (a, b, c) in bars { rect(u, X(a), Y(c), X(b), Y(0), fill: rgb("#7A7A7A"), color: rgb("#E0E0E0"), thick: 0.8pt) }
  for (v, s) in ((0, "0"), (5, "5"), (10, "10"), (15, "15"), (20, "20"), (25, "25")) { seg(u, X(v), 600, X(v), 612, color: ink, thick: 1.1pt); lbl(u, X(v), 638, s, size: 10pt) }
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  panel(135, 685, [1], ((0.0, 1.6, 100), (1.6, 3.2, 10), (3.2, 4.8, 4), (14.8, 16.4, 1), (21.8, 23.4, 1)))
  panel(700, 1175, [2], ((0.0, 1.6, 100), (1.6, 3.2, 15), (3.2, 4.8, 3), (9.8, 11.4, 1)))
  for (c, s) in ((0, "0"), (25, "25"), (50, "50"), (75, "75"), (100, "100")) { seg(u, 123, 590 - c * 5.0, 135, 590 - c * 5.0, color: ink, thick: 1.1pt); lbl(u, 115, 590 - c * 5.0 + 1, s, size: 10pt, anchor: "east") }
  lbl(u, 62, 330, [计数], size: 11pt, rot: -90deg)
  lbl(u, 655, 700, [y], size: 12pt)
})
