// 图 5.10：重复运行中目标值分布的频数直方图（多数集中在 0 附近，少量离群）
#set page(width: 14cm, height: 14cm * 675 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 675
#let u = 14cm / W

// x: 0..3.6 → 190..; y: 计数 0..12.5
#let X(v) = 190 + v * 220
#let Y(c) = 550 - c * 36.8

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 网格
  for v in (0, 1, 2, 3, 0.5, 1.5, 2.5, 3.5) { seg(u, X(v), 60, X(v), 560, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for c in (0, 2.5, 5, 7.5, 10, 12.5) { seg(u, 130, Y(c), 1150, Y(c), color: rgb("#EBEBEB"), thick: 0.6pt) }

  // 直方图柱（灰色）
  let bars = ((0.0, 0.1, 4), (0.1, 0.2, 12), (0.2, 0.3, 1), (2.95, 3.15, 1), (3.38, 3.58, 1))
  for (a, b, c) in bars {
    rect(u, X(a), Y(c), X(b), Y(0), fill: rgb("#8C8C8C"), color: rgb("#E0E0E0"), thick: 1.0pt)
  }

  rect(u, 130, 60, 1150, 560, fill: none, color: rgb("#333333"), thick: 1.2pt)

  // 坐标轴
  for (v, s) in ((0, "0"), (1, "1"), (2, "2"), (3, "3")) {
    seg(u, X(v), 560, X(v), 572, color: ink, thick: 1.1pt)
    lbl(u, X(v), 598, s, size: 10.5pt)
  }
  for (c, s) in ((0, "0.0"), (2.5, "2.5"), (5, "5.0"), (7.5, "7.5"), (10, "10.0"), (12.5, "12.5")) {
    seg(u, 118, Y(c), 130, Y(c), color: ink, thick: 1.1pt)
    lbl(u, 110, Y(c) + 1, s, size: 10.5pt, anchor: "east")
  }
  lbl(u, 62, 310, [计数], size: 11.5pt, rot: -90deg)
  lbl(u, 640, 630, [值], size: 12pt)
})
