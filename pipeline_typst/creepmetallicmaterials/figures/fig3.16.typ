// ============================================================
// 图 3.16 面心立方材料动态回复参数随温度变化
// 原图：figures/fig3.16.png（1358×532 px）
// 左面板 Al/Cu/Ni/CuOFP；右面板 316LN/15Cr15NiTi/CuOFP。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 532
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.0cm, height: 532 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 800, 71, 646)
  let Y1(v) = lmap(v, 0, 28, 432, 11)
  // 坐标框与刻度
  ln((71, 11), (646, 11), stroke: st(ink, 0.75pt))
  ln((646, 11), (646, 432), stroke: st(ink, 0.75pt))
  ln((71, 432), (646, 432), stroke: st(ink, 0.75pt))
  ln((71, 11), (71, 432), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (200, [200]), (400, [400]), (600, [600]), (800, [800]),) {
    let px = X1(v)
    ln((px, 432), (px, 432 + 6), stroke: st(ink, 0.75pt))
    txt(px, 432 + 18, lab, size: 7.3pt)
  }
  for (v, lab) in ((2, [2]), (5, [5]), (10, [10]), (20, [20]),) {
    let py = Y1(v)
    ln((71, py), (71 - 6, py), stroke: st(ink, 0.75pt))
    txt(71 - 10, py, lab, size: 7.3pt, anchor: "east")
  }
  let c1_1 = ((60, 2.2), (80, 5.5), (100, 8), (140, 11.5), (200, 14), (300, 16), (400, 17.5), (480, 18.5))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((60, 1.2), (100, 4.8), (140, 6.5), (200, 10), (300, 12.5), (400, 14), (500, 15.2))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((60, 1), (100, 4), (140, 5.8), (200, 7.8), (300, 9.5), (400, 10.5), (500, 11.2))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  let c1_4 = ((80, 5), (140, 9), (200, 12.5), (300, 15), (400, 16.8), (450, 17.5))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt))
  for (qx, qy) in ((80, 8), (200, 13), (300, 15.5), (400, 20.5), (500, 25), (700, 28),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((80, 4.8), (200, 10), (300, 12.5), (500, 15.5), (600, 18),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((80, 3.2), (200, 8.5), (300, 9.5), (450, 14.5),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.8, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((80, 4.5), (200, 12.5), (300, 14.8), (400, 16.5), (450, 17.5),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 7.8, col: rgb("#111111"), fill: none, t: 2.86pt)
  }
  txt(340, 490, [温度，K], size: 8.5pt, fill: ink, anchor: "center")
  txt(28, 220, [$omega$], size: 9.7pt, fill: ink, anchor: "center", angle: -90deg)
  txt(358.5, 514, [a)], size: 8.5pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 348, 245, 656, 450, (("o", rgb("#d62728"), [Al   0.005 1/s 实验]), ("line", rgb("#d62728"), [Al   0.005 1/s 模型]), ("x", rgb("#1f4e9c"), [Cu   0.013 1/s 实验]), ("dot", rgb("#1f4e9c"), [Cu   0.013 1/s 模型]), ("+", rgb("#b050a0"), [Ni   0.005 1/s 实验]), ("dash", rgb("#b050a0"), [Ni   0.005 1/s 模型]), ("d", rgb("#111111"), [CuOFP   1e-07 1/s 实验]), ("dash", rgb("#111111"), [CuOFP   1e-07 1/s 模型])), size: 5.6pt)
  let X2(v) = lmap(v, 200, 1200, 759, 1334)
  let Y2(v) = lgmap(v, 3, 200, 432, 11)
  // 坐标框与刻度
  ln((759, 11), (1334, 11), stroke: st(ink, 0.75pt))
  ln((1334, 11), (1334, 432), stroke: st(ink, 0.75pt))
  ln((759, 432), (1334, 432), stroke: st(ink, 0.75pt))
  ln((759, 11), (759, 432), stroke: st(ink, 0.75pt))
  for (v, lab) in ((200, [200]), (400, [400]), (600, [600]), (800, [800]), (1000, [1000]), (1200, [1200]),) {
    let px = X2(v)
    ln((px, 432), (px, 432 + 6), stroke: st(ink, 0.75pt))
    txt(px, 432 + 18, lab, size: 7.3pt)
  }
  for (v, lab) in ((5, [5]), (10, [10]), (20, [20]), (50, [50]), (100, [100]),) {
    let py = Y2(v)
    ln((759, py), (759 - 6, py), stroke: st(ink, 0.75pt))
    txt(759 - 10, py, lab, size: 7.3pt, anchor: "east")
  }
  let c2_1 = ((300, 4.2), (400, 5.2), (500, 6), (700, 6.8), (850, 7.2), (900, 7.4))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c2_2 = ((300, 3.2), (400, 4.4), (500, 5.4), (700, 6.6), (850, 7.4), (900, 7.8))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c2_3 = ((300, 18), (400, 19.5), (500, 20.5), (700, 22), (850, 24), (900, 25))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((300, 3.1), (500, 7.2), (600, 6.6), (650, 6.1), (700, 6.2), (750, 6.5), (800, 7), (850, 7.4), (900, 9.5), (1000, 32), (1050, 42), (1100, 83),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((300, 8), (450, 11), (550, 12.2), (650, 12.8), (700, 13.5), (750, 14), (800, 14.8), (850, 15.5), (900, 12), (950, 18), (1000, 33), (1050, 40),) {
    marker(X2(qx), Y2(qy), shape: "x", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((300, 14), (350, 15), (400, 15.5), (450, 16), (500, 16.5), (550, 16.8),) {
    marker(X2(qx), Y2(qy), shape: "+", r: 8.8, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  txt(1040, 490, [温度，K], size: 8.5pt, fill: ink, anchor: "center")
  txt(716, 220, [$omega$], size: 9.7pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1046.5, 514, [b)], size: 8.5pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 780, 20, 1185, 215, (("o", rgb("#d62728"), [316LN   3e-05 1/s 实验]), ("line", rgb("#d62728"), [316LN   3e-05 1/s 模型]), ("x", rgb("#1f4e9c"), [15Cr15NiTi   0.00032 1/s 实验]), ("dot", rgb("#1f4e9c"), [15Cr15NiTi   0.00032 1/s 模型]), ("+", rgb("#b050a0"), [CuOFP   1e-07 1/s 实验]), ("dash", rgb("#b050a0"), [CuOFP   1e-07 1/s 模型])), size: 5.6pt)
})
