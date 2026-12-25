// ============================================================
// 图 13.3 316H 断面收缩率与蠕变伸长率—断裂时间关系
// 原图：figures/fig13.3.png（1358×586 px）
// a 断面收缩率；b 蠕变伸长率。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 586
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 586 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 30, 200000, 80, 600)
  let Y1(v) = lmap(v, 0, 100, 490, 40)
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
  for (v, lab) in ((0, [0]), (20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  for (qx, qy) in ((40, 80), (60, 76), (80, 72), (100, 70), (150, 68), (200, 65), (300, 62), (500, 58), (800, 55), (1200, 52), (2000, 48), (4000, 45), (7000, 42), (12000, 38), (20000, 35), (40000, 32), (80000, 28), (150000, 25),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((60, 64), (120, 60), (250, 56), (500, 52), (1000, 48), (2000, 45), (4000, 42), (8000, 38), (15000, 35), (30000, 32), (60000, 28), (120000, 25),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((150, 56), (300, 50), (700, 46), (1500, 42), (3000, 38), (6000, 35), (12000, 32), (25000, 28), (50000, 25),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.8, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((250, 50), (500, 44), (1000, 40), (2000, 36), (4000, 32), (8000, 42), (16000, 28), (32000, 26), (64000, 22), (130000, 20),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 8.5, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  txt(340, 115, [316H], size: 8.3pt, fill: ink, anchor: "center")
  txt(340, 145, [600-750°C], size: 8.3pt, fill: ink, anchor: "center")
  txt(340, 547, [断裂时间，h], size: 8.6pt, fill: ink, anchor: "center")
  txt(25, 265, [断面收缩率，%], size: 8.6pt, fill: ink, anchor: "center", angle: -90deg)
  txt(340, 560, [a], size: 8.6pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 340, 45, 590, 170, (("o", rgb("#d62728"), [600°C]),), size: 5.2pt)
  let X2(v) = lgmap(v, 30, 200000, 760, 1280)
  let Y2(v) = lmap(v, 0, 100, 490, 40)
  // 坐标框与刻度
  ln((760, 40), (1280, 40), stroke: st(ink, 0.75pt))
  ln((1280, 40), (1280, 490), stroke: st(ink, 0.75pt))
  ln((760, 490), (1280, 490), stroke: st(ink, 0.75pt))
  ln((760, 40), (760, 490), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X2(v)
    ln((px, 490), (px, 490 + 6), stroke: st(ink, 0.75pt))
    txt(px, 490 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100]),) {
    let py = Y2(v)
    ln((760, py), (760 - 6, py), stroke: st(ink, 0.75pt))
    txt(760 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  for (qx, qy) in ((40, 23), (60, 22), (80, 21), (100, 20), (150, 19), (200, 18), (300, 17), (500, 16), (800, 15), (1200, 14), (2000, 13), (4000, 12), (7000, 11), (12000, 10), (20000, 10), (40000, 9), (80000, 8), (150000, 7),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 8.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((60, 18), (120, 17), (250, 16), (500, 15), (1000, 14), (2000, 13), (4000, 12), (8000, 11), (15000, 10), (30000, 9), (60000, 8), (120000, 7),) {
    marker(X2(qx), Y2(qy), shape: "x", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((150, 16), (300, 14), (700, 13), (1500, 12), (3000, 11), (6000, 10), (12000, 9), (25000, 8), (50000, 7),) {
    marker(X2(qx), Y2(qy), shape: "+", r: 8.8, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((250, 15), (500, 13), (1000, 12), (2000, 11), (4000, 10), (8000, 13), (16000, 9), (32000, 8), (64000, 7), (130000, 6),) {
    marker(X2(qx), Y2(qy), shape: "*", r: 8.5, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  txt(1020, 115, [316H], size: 8.3pt, fill: ink, anchor: "center")
  txt(1020, 145, [600-750°C], size: 8.3pt, fill: ink, anchor: "center")
  txt(1020, 547, [断裂时间，h], size: 8.6pt, fill: ink, anchor: "center")
  txt(675, 265, [蠕变伸长率，%], size: 8.6pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1020, 560, [b], size: 8.6pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 1020, 45, 1270, 170, (("o", rgb("#d62728"), [600°C]),), size: 5.2pt)
})
