// 图 7.2：RMSE 随 log2(C) 与 log2(sigma) 变化的调优曲线
#set page(width: 14cm, height: 14cm * 641 / 1414, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1414
#let H = 641
#let u = 14cm / W

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // ---------- 左：log2(C) ----------
  let X1(v) = 135 + (v + 10) * 31
  let Y1(v) = 520 - (v - 1.0) / 4.2 * 450
  rect(u, 135, 55, 690, 520, fill: white, color: ink, thick: 1.1pt)
  let c1 = ((-10, 5.0), (-9, 4.3), (-8, 3.5), (-7, 3.0), (-6, 2.7), (-5, 2.45), (-4, 2.25), (-3, 2.1), (-2, 1.98), (-1, 1.88), (0, 1.78), (1, 1.68), (2, 1.58), (3, 1.50), (4, 1.42), (5, 1.35), (6, 1.29), (7, 1.24), (8, 1.20))
  spline(u, c1.map(p => (X1(p.at(0)), Y1(p.at(1)))), color: ink, thick: 1.0pt)
  for (v, s) in ((-5, "−5"), (0, "0"), (5, "5")) { seg(u, X1(v), 520, X1(v), 532, color: ink, thick: 1.1pt); lbl(u, X1(v), 558, s, size: 10pt) }
  for (v, s) in ((1, "1"), (2, "2"), (3, "3"), (4, "4"), (5, "5")) { seg(u, 123, Y1(v), 135, Y1(v), color: ink, thick: 1.1pt); lbl(u, 115, Y1(v), s, size: 10pt, rot: -90deg) }
  lbl(u, 405, 602, [log2(C)], size: 11pt)
  lbl(u, 45, 290, [RMSE], size: 11pt, rot: -90deg)

  // ---------- 右：log2(sigma) ----------
  let X2(v) = 810 + (v + 8) * 37
  let Y2(v) = 520 - (v - 1.0) / 8.0 * 450
  rect(u, 810, 55, 1370, 520, fill: white, color: ink, thick: 1.1pt)
  let c2 = ((-8, 8.3), (-7.5, 8.6), (-7, 8.7), (-6, 8.4), (-5, 7.9), (-4, 7.0), (-3, 5.8), (-2, 4.0), (-1, 2.9), (0, 2.1), (1, 1.65), (2, 1.4), (3, 1.25), (4, 1.18), (5, 1.14), (6, 1.12), (7, 1.11), (8, 1.10))
  spline(u, c2.map(p => (X2(p.at(0)), Y2(p.at(1)))), color: ink, thick: 1.0pt)
  for (v, s) in ((-5, "−5"), (0, "0"), (5, "5")) { seg(u, X2(v), 520, X2(v), 532, color: ink, thick: 1.1pt); lbl(u, X2(v), 558, s, size: 10pt) }
  for (v, s) in ((2, "2"), (4, "4"), (6, "6"), (8, "8")) { seg(u, 798, Y2(v), 810, Y2(v), color: ink, thick: 1.1pt); lbl(u, 790, Y2(v), s, size: 10pt, rot: -90deg) }
  lbl(u, 1085, 602, [log2(sigma)], size: 11pt)
  lbl(u, 725, 290, [RMSE], size: 11pt, rot: -90deg)
})
