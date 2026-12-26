// 图 5.5：Severity 随 τ 变化的 S 曲线，标出 0.5 参考线与 ȳ、Δ 两个位置
#set page(width: 14cm, height: 14cm * 610 / 1234, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1234
#let H = 610
#let u = 14cm / W
#let X(v) = 170 + v * 3.7
#let Y(p) = 470 - p * 380

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  let sc = ((0, 0.985), (25, 0.95), (50, 0.87), (72, 0.72), (90, 0.55), (100, 0.43), (125, 0.20), (150, 0.09), (180, 0.035), (200, 0.02), (225, 0.01), (250, 0.005))
  spline(u, sc.map(p => (X(p.at(0)), Y(p.at(1)))), color: ink, thick: 2.0pt)
  seg(u, 170, Y(0.5), 1030, Y(0.5), color: ink, thick: 1.2pt, dash: (1pt, 2.5pt))
  seg(u, 170, Y(0.0), 1030, Y(0.0), color: ink, thick: 1.0pt, dash: (1pt, 2.5pt))
  seg(u, X(90), 35, X(90), 470, color: ink, thick: 1.2pt, dash: (1pt, 2.5pt))
  seg(u, X(200), 35, X(200), 470, color: ink, thick: 1.2pt, dash: (1pt, 2.5pt))
  lbl(u, X(90), 25, [$overline(y)$], size: 11pt)
  lbl(u, X(200), 25, [$Delta$], size: 11pt)
  rect(u, 170, 35, 1030, 470, fill: none, color: ink, thick: 1.2pt)
  for (v, s) in ((0, "0"), (50, "50"), (100, "100"), (150, "150"), (200, "200"), (250, "250")) { seg(u, X(v), 470, X(v), 482, color: ink, thick: 1.1pt); lbl(u, X(v), 508, s, size: 10.5pt) }
  for (p, s) in ((0.0, "0.0"), (0.2, "0.2"), (0.4, "0.4"), (0.6, "0.6"), (0.8, "0.8"), (1.0, "1.0")) { seg(u, 158, Y(p), 170, Y(p), color: ink, thick: 1.1pt); lbl(u, 150, Y(p) + 1, s, size: 10.5pt, anchor: "east") }
  lbl(u, 68, 250, [严重性], size: 11.5pt, rot: -90deg)
  lbl(u, 600, 560, [$tau$], size: 12pt)
})
