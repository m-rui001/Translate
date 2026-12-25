// ============================================================
// 图 9.6 Zn22Al 位移/应变—应变关系
// 原图：figures/fig9.6.png（886×740 px）
// Ayensu(1996) 等数据。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 740
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 740 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 25, 95, 860)
  let Y1(v) = lmap(v, 10, 100, 640, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 640), stroke: st(ink, 0.75pt))
  ln((95, 640), (860, 640), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 640), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (5, [5]), (10, [10]), (15, [15]), (20, [20]), (25, [25]),) {
    let px = X1(v)
    ln((px, 640), (px, 640 + 6), stroke: st(ink, 0.75pt))
    txt(px, 640 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((10, [10]), (20, [20]), (30, [30]), (40, [40]), (50, [50]), (60, [60]), (70, [70]), (80, [80]), (90, [90]), (100, [100]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((1.2, 85), (2, 70), (3, 45), (3.5, 40), (5, 25), (7, 17), (8, 15))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt))
  let c1_2 = ((1.2, 70), (2, 45), (3, 28), (4, 24), (6, 16), (8, 13), (10, 11))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt, dash: "dotted"))
  let c1_3 = ((1.2, 65), (3, 32), (5, 21), (7, 17), (9, 16))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dashed"))
  let c1_4 = ((1.2, 50), (3, 34), (5, 23), (7, 18), (9, 16))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  let c1_5 = ((3, 24), (5, 22), (8, 20), (10, 17))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt))
  let c1_6 = ((1.2, 60), (3, 30), (5, 20), (7, 16), (9, 15))
  pl(c1_6.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c1_7 = ((1.2, 48), (3, 30), (5, 22), (7, 18))
  pl(c1_7.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dotted"))
  let c1_8 = ((2.5, 28), (4, 21), (5, 17), (7, 14))
  pl(c1_8.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  let c1_9 = ((1.2, 50), (4, 20), (7, 16), (10, 14))
  pl(c1_9.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt))
  for (qx, qy) in ((1, 82), (1.2, 70), (1.8, 63), (3.5, 34),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#111111"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((1.5, 87), (2, 69), (2.5, 53), (3.5, 39), (4, 26), (5.5, 23), (21, 24),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((2, 63), (2.2, 53), (3, 51), (3.8, 30),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.8, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((1, 71), (2, 58), (3, 57), (21, 23),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 8.8, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((1, 71), (2, 58), (6, 62), (21, 23),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 7.5, col: rgb("#d62728"), fill: none, t: 2.08pt)
  }
  txt(480, 695, [应变，%], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 350, [位移/应变 $C_s$，$mu$m], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 370, 35, 850, 355, (("line", rgb("#111111"), [400°C 50.8MPa, OF Ayensu(1996)]), ("dot", rgb("#d62728"), [400°C 65.2MPa, OF Ayensu(1996)]), ("dash", rgb("#1f4e9c"), [400°C 80.1MPa, OF Ayensu(1996)]), ("dash", rgb("#b050a0"), [500°C 35.2MPa, OF Ayensu(1996)]), ("line", rgb("#d62728"), [500°C 50.8MPa, OF Ayensu(1996)]), ("dot", rgb("#1f4e9c"), [500°C 65.2MPa, OF Ayensu(1996)]), ("dash", rgb("#b050a0"), [600°C 20.2MPa, OF Ayensu(1996)]), ("dash", rgb("#111111"), [600°C 35.2MPa, OF Ayensu(1996)]), ("line", rgb("#1f4e9c"), [600°C 50.8MPa, OF Ayensu(1996)]), ("o", rgb("#111111"), [150°C 4×$10^(-6)$/s OF Pettersson(2010)]), ("x", rgb("#d62728"), [150°C 4×$10^(-6)$/s OFP Pettersson(2010)]), ("+", rgb("#1f4e9c"), [200°C 4×$10^(-6)$/s OF Pettersson(2010)]), ("*", rgb("#b050a0"), [200°C 4×$10^(-6)$/s OFP Pettersson(2010)]), ("s", rgb("#d62728"), [125°C 12N/h, OFP Sandstrom et al(2016)])), size: 5.8pt)
})
