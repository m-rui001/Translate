// ============================================================
// 图 13.6 321H 与 316H 蠕变伸长率—时间关系
// 原图：figures/fig13.6.png（1358×580 px）
// a 321H；b 316H；各温度模型与实验。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 580
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 580 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 30, 200000, 80, 600)
  let Y1(v) = lgmap(v, 4, 50, 490, 40)
  // 坐标框与刻度
  ln((80, 40), (600, 40), stroke: st(ink, 0.75pt))
  ln((600, 40), (600, 490), stroke: st(ink, 0.75pt))
  ln((80, 490), (600, 490), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 490), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X1(v)
    ln((px, 490), (px, 490 + 6), stroke: st(ink, 0.75pt))
    txt(px, 490 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((5, [5]), (10, [10]), (20, [20]), (30, [30]), (50, [50]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((30, 36), (100, 33), (1000, 29), (10000, 24), (100000, 18), (200000, 15))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((30, 31), (100, 28), (1000, 24), (10000, 19), (100000, 13))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_3 = ((30, 26), (100, 23), (1000, 19), (10000, 14), (100000, 9))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  let c1_4 = ((30, 21), (100, 18), (1000, 14), (10000, 10), (30000, 7))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt, dash: "dashed"))
  let c1_5 = ((30, 16), (100, 13), (1000, 10), (3000, 8))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt))
  for (qx, qy) in ((100, 34), (300, 30), (1000, 27), (3000, 25), (10000, 20), (30000, 18), (100000, 15),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.1, col: rgb("#d62728"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((100, 29), (300, 26), (1000, 23), (3000, 20), (10000, 17), (30000, 14), (100000, 11),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 6.5, col: rgb("#1f4e9c"), fill: none, t: 2.08pt)
  }
  for (qx, qy) in ((100, 24), (300, 21), (1000, 18), (3000, 15), (10000, 12), (30000, 10), (100000, 8),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 7.1, col: rgb("#b050a0"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((100, 19), (300, 16), (1000, 13), (3000, 10), (10000, 8), (30000, 6.5),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 6.8, col: rgb("#111111"), fill: none, t: 2.08pt)
  }
  txt(110, 340, [321H], size: 7.1pt, fill: ink, anchor: "center")
  txt(110, 370, [550°C], size: 7.1pt, fill: rgb("#d62728"), anchor: "center")
  txt(110, 400, [600°C], size: 7.1pt, fill: rgb("#1f4e9c"), anchor: "center")
  txt(110, 430, [650°C], size: 7.1pt, fill: rgb("#b050a0"), anchor: "center")
  txt(110, 560, [700°C], size: 7.1pt, fill: ink, anchor: "center")
  txt(330, 560, [750°C], size: 7.1pt, fill: rgb("#1f4e9c"), anchor: "center")
  txt(340, 547, [断裂时间，h], size: 8.6pt, fill: ink, anchor: "center")
  txt(25, 265, [蠕变伸长率，%], size: 8.6pt, fill: ink, anchor: "center", angle: -90deg)
  txt(340, 560, [a], size: 8.6pt, fill: ink, anchor: "center")
  let X2(v) = lgmap(v, 30, 50000, 760, 1280)
  let Y2(v) = lgmap(v, 4, 45, 490, 40)
  // 坐标框与刻度
  ln((760, 40), (1280, 40), stroke: st(ink, 0.75pt))
  ln((1280, 40), (1280, 490), stroke: st(ink, 0.75pt))
  ln((760, 490), (1280, 490), stroke: st(ink, 0.75pt))
  ln((760, 40), (760, 490), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]),) {
    let px = X2(v)
    ln((px, 490), (px, 490 + 6), stroke: st(ink, 0.75pt))
    txt(px, 490 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((5, [5]), (10, [10]), (20, [20]), (40, [40]),) {
    let py = Y2(v)
    ln((760, py), (760 - 6, py), stroke: st(ink, 0.75pt))
    txt(760 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((30, 32), (100, 29), (1000, 25), (10000, 20), (50000, 16))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c2_2 = ((30, 27), (100, 24), (1000, 20), (10000, 15), (30000, 12))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c2_3 = ((30, 23), (100, 20), (1000, 16), (10000, 12), (30000, 9))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  let c2_4 = ((30, 18), (100, 15), (1000, 12), (10000, 9), (30000, 7))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt, dash: "dashed"))
  for (qx, qy) in ((100, 30), (300, 27), (1000, 23), (3000, 20), (10000, 17), (30000, 14),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 7.1, col: rgb("#d62728"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((100, 25), (300, 22), (1000, 19), (3000, 16), (10000, 13), (30000, 10),) {
    marker(X2(qx), Y2(qy), shape: "x", r: 6.5, col: rgb("#1f4e9c"), fill: none, t: 2.08pt)
  }
  for (qx, qy) in ((100, 21), (300, 18), (1000, 15), (3000, 12), (10000, 10), (30000, 8),) {
    marker(X2(qx), Y2(qy), shape: "+", r: 7.1, col: rgb("#b050a0"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((100, 16), (300, 13), (1000, 11), (3000, 9), (10000, 7.5),) {
    marker(X2(qx), Y2(qy), shape: "*", r: 6.8, col: rgb("#111111"), fill: none, t: 2.08pt)
  }
  txt(790, 340, [316H], size: 7.1pt, fill: ink, anchor: "center")
  txt(790, 370, [600°C], size: 7.1pt, fill: rgb("#d62728"), anchor: "center")
  txt(790, 400, [650°C], size: 7.1pt, fill: rgb("#1f4e9c"), anchor: "center")
  txt(790, 430, [700°C], size: 7.1pt, fill: rgb("#b050a0"), anchor: "center")
  txt(790, 460, [750°C], size: 7.1pt, fill: ink, anchor: "center")
  txt(1020, 547, [断裂时间，h], size: 8.6pt, fill: ink, anchor: "center")
  txt(675, 265, [蠕变伸长率，%], size: 8.6pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1020, 560, [b], size: 8.6pt, fill: ink, anchor: "center")
})
