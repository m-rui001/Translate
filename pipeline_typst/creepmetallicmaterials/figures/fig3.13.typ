// ============================================================
// 图 3.13 316LN 与 15Cr15NiTi 动态回复参数随温度变化
// 原图：figures/fig3.13.png（886×707 px）
// 散点图；四组数据。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 707
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.5cm, height: 707 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 900, 132, 885)
  let Y1(v) = lmap(v, 0, 120, 589, 26)
  // 坐标框与刻度
  ln((132, 26), (885, 26), stroke: st(ink, 0.75pt))
  ln((885, 26), (885, 589), stroke: st(ink, 0.75pt))
  ln((132, 589), (885, 589), stroke: st(ink, 0.75pt))
  ln((132, 26), (132, 589), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (200, [200]), (400, [400]), (600, [600]), (800, [800]),) {
    let px = X1(v)
    ln((px, 589), (px, 589 + 6), stroke: st(ink, 0.75pt))
    txt(px, 589 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((10, [10]), (20, [20]), (50, [50]), (100, [100]),) {
    let py = Y1(v)
    ln((132, py), (132 - 6, py), stroke: st(ink, 0.75pt))
    txt(132 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  for (qx, qy) in ((25, 10), (240, 7), (280, 6.5), (320, 7), (370, 6.2), (400, 6.8), (440, 6.2), (490, 7.2), (530, 8.8), (555, 9.5), (600, 14), (660, 23), (690, 45), (720, 80), (740, 80), (780, 110), (800, 125), (850, 140),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((25, 9.8), (240, 6.8), (280, 6.4), (370, 6.1), (490, 7.1), (530, 8.6), (555, 9.3), (600, 11), (640, 11), (660, 15), (690, 23), (720, 29), (740, 31), (780, 36), (800, 42), (850, 55), (860, 94),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.8, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((25, 9.7), (240, 6.7), (280, 6.3), (370, 6), (490, 7), (530, 8.5), (555, 9.2), (600, 10), (640, 12), (660, 13), (690, 19), (720, 20), (740, 22), (780, 26), (800, 30), (850, 48), (860, 50),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 9.2, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((40, 8.2), (280, 13.5), (330, 14), (370, 13.8), (410, 13.7), (470, 14), (510, 14.5), (560, 14), (610, 16), (660, 20.8), (700, 29), (750, 34), (760, 42), (800, 48), (860, 62),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 8.2, col: rgb("#111111"), fill: none, t: 2.86pt)
  }
  txt(490, 672, [温度，°C], size: 12.2pt, fill: ink, anchor: "center")
  txt(34, 310, [$omega$], size: 13.3pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 133, 27, 606, 152, (("o", rgb("#d62728"), [316LN   3e-05 1/s]), ("x", rgb("#1f4e9c"), [316LN   0.0003 1/s]), ("+", rgb("#b050a0"), [316LN   0.003 1/s]), ("d", rgb("#111111"), [15Cr15NiTi   0.00032 1/s])), size: 9.8pt)
})
