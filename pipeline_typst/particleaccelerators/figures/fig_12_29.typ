// =====================================================================
// 图 12.30  沿扩展线的光学函数（由 ZGOUBI.plt 逐步粒子坐标计算）
// 原图：fig_12_29.png（327×107 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(327, 107, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.6pt, lang: "en")

#context canvas({
  rect(0, 0, 327, 107, fill: white, stroke: none)
  let x0 = 22
  let x1 = 322
  let y0 = 12
  let y1 = 88
  let X(d) = x0 + d / 700 * (x1 - x0)
  let Y(b) = y1 - b / 120 * (y1 - y0)
  // 多条光学函数（β_Y、β_Z、D 及矩阵元）随距离的振荡
  let sets = (
    (rgb("#1f4fa8"), ((0, 8), (100, 14), (200, 25), (300, 38), (400, 55), (500, 72), (600, 92), (700, 110))),
    (rgb("#c02020"), ((0, 8), (100, 18), (200, 36), (300, 58), (400, 44), (500, 68), (600, 50), (700, 80))),
    (rgb("#2a9a3a"), ((0, 4), (100, 6), (200, 10), (300, 16), (400, 22), (500, 30), (600, 40), (700, 48))),
    (ink, ((0, 2), (150, 5), (300, 9), (450, 14), (600, 20), (700, 24))),
  )
  for (col, pts) in sets {
    curve(pts.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(col, 0.7pt))
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (d, l) in ((0, [0]), (100, [100]), (200, [200]), (300, [300]), (400, [400]), (500, [500]), (600, [600]), (700, [700])) {
    ln((X(d), y1), (X(X(d) / X(d) - d), y1), stroke: 0.4pt)
    txt(X(d), y1 + 8, l, size: 4pt)
  }
  for (b, l) in ((0, [0]), (40, [40]), (80, [80]), (120, [120])) {
    ln((x0, Y(b)), (x0 + 4, Y(b)), stroke: 0.4pt)
    txt(x0 - 3, Y(b), l, size: 4pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 102, [距离 (m)], size: 5pt)
  txt(8, 50, [光学函数], size: 4.5pt, angle: -90deg)
  txt(x0 + 2, y0 + 7, [β_Y, β_Z, D, T], size: 4.2pt, anchor: "left")
})
