// ============================================================
// 图 9.5 Zn22Al 位移—应变关系
// 原图：figures/fig9.5.png（886×740 px）
// Ayensu(1996)、Pettersson(2010)、Sandstrom et al(2016) 数据。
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
  let Y1(v) = lmap(v, 0, 6, 640, 35)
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
  for (v, lab) in ((0, [0]), (1, [1]), (2, [2]), (3, [3]), (4, [4]), (5, [5]), (6, [6]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((1.2, 0.4), (2, 0.75), (3, 1.05), (4, 1.2), (6, 1.35), (8, 1.45), (10, 1.55))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt))
  let c1_2 = ((1.2, 0.45), (3, 0.75), (5, 1), (8, 1.25), (10, 1.45))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt, dash: "dotted"))
  let c1_3 = ((1.5, 0.3), (3, 0.55), (5, 0.7), (8, 1.15), (10, 1.45))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dashed"))
  let c1_4 = ((0.8, 0.5), (2, 0.7), (5, 0.95), (10, 1.25))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  let c1_5 = ((2.5, 1.2), (3.5, 1.55), (5, 1.65), (7, 1.8), (9, 1.95))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt))
  let c1_6 = ((1.5, 0.6), (3, 0.9), (5, 1.1), (8, 1.5))
  pl(c1_6.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c1_7 = ((1.5, 0.45), (3, 0.75), (5, 0.85), (8, 1.15))
  pl(c1_7.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dotted"))
  let c1_8 = ((3.5, 1.25), (4.5, 1.6), (7, 1.85), (9, 2))
  pl(c1_8.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  let c1_9 = ((1.2, 0.5), (3, 0.8), (5, 1), (8, 1.3), (10, 1.5))
  pl(c1_9.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt))
  for (qx, qy) in ((0.8, 0.8), (1.2, 1.35), (2, 1.55), (3.5, 1.25), (4.5, 1.35),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#111111"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((2.5, 0.65), (3.2, 0.8), (5, 0.95),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((1.5, 0.55), (2, 0.9), (3, 0.75),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.8, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((1, 0.8), (3.8, 2), (4, 2.2),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 8.8, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((3.4, 2.2), (3.5, 1.4), (4, 1.9), (21, 4.9), (21, 4.8),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 7.5, col: rgb("#d62728"), fill: none, t: 2.08pt)
  }
  txt(480, 695, [应变，%], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 350, [位移，$mu$m], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 370, 35, 850, 355, (("line", rgb("#111111"), [400°C 50.8MPa, OF Ayensu(1996)]), ("dot", rgb("#d62728"), [400°C 65.2MPa, OF Ayensu(1996)]), ("dash", rgb("#1f4e9c"), [400°C 80.1MPa, OF Ayensu(1996)]), ("dash", rgb("#b050a0"), [500°C 35.2MPa, OF Ayensu(1996)]), ("line", rgb("#d62728"), [500°C 50.8MPa, OF Ayensu(1996)]), ("dot", rgb("#1f4e9c"), [500°C 65.2MPa, OF Ayensu(1996)]), ("dash", rgb("#b050a0"), [600°C 20.2MPa, OF Ayensu(1996)]), ("dash", rgb("#111111"), [600°C 35.2MPa, OF Ayensu(1996)]), ("line", rgb("#1f4e9c"), [600°C 50.8MPa, OF Ayensu(1996)]), ("o", rgb("#111111"), [150°C 4×$10^(-6)$/s OF Pettersson(2010)]), ("x", rgb("#d62728"), [150°C 4×$10^(-6)$/s OFP Pettersson(2010)]), ("+", rgb("#1f4e9c"), [200°C 4×$10^(-6)$/s OF Pettersson(2010)]), ("*", rgb("#b050a0"), [200°C 4×$10^(-6)$/s OFP Pettersson(2010)]), ("s", rgb("#d62728"), [125°C 12N/h, OFP Sandstrom et al(2016)])), size: 5.8pt)
})
