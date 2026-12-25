// ============================================================
// 图 10.8 空化半径—蠕变时间关系（多种材料）
// 原图：figures/fig10.8.png（886×685 px）
// 双对数坐标。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1235
#let H = 685
#let k = kit(W, H, wcm: 15.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 15.5cm, height: 685 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 4, 3000, 95, 860)
  let Y1(v) = lgmap(v, 0.1, 10, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((10, [10]), (50, [50]), (100, [100]), (500, [500]), (1000, [1000]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.2, [0.2]), (0.5, [0.5]), (1, [1]), (2, [2]), (5, [5]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((6, 0.55), (20, 0.8), (50, 1), (100, 1.2))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt))
  let c1_2 = ((25, 0.75), (50, 1.2), (80, 1.6), (100, 2))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  let c1_3 = ((100, 1), (200, 1.8), (400, 2.6), (500, 3))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dotted"))
  let c1_4 = ((100, 0.2), (300, 0.7), (600, 1))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt))
  let c1_5 = ((500, 0.28), (800, 0.55), (1500, 1))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#2e7d32"), 1.4pt, dash: "dashed"))
  for (qx, qy) in ((6, 0.12), (25, 0.5), (30, 0.6), (40, 2.5), (35, 1), (45, 1.1), (55, 1.2), (60, 0.9),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 6.8, col: rgb("#d62728"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((25, 0.45), (40, 1), (60, 1.4), (80, 1.7), (120, 2), (150, 1.6), (200, 2.5), (300, 3.5),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 6.5, col: rgb("#111111"), fill: none, t: 2.08pt)
  }
  for (qx, qy) in ((150, 2.5), (250, 4), (300, 2.4), (400, 3), (500, 2.8), (600, 3.2),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 7.1, col: rgb("#111111"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((100, 0.6), (150, 0.75), (200, 0.55), (300, 0.8),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 6.8, col: rgb("#1f4e9c"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((500, 0.4), (600, 0.45), (700, 0.65), (800, 0.75), (900, 0.85), (1000, 1.2), (1100, 1.4),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 6.8, col: rgb("#1f4e9c"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((500, 0.28), (800, 0.5), (900, 0.6), (1000, 0.75), (1500, 1.1),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 7.1, col: rgb("#2e7d32"), fill: none, t: 2.34pt)
  }
  txt(108, 250, [304 Laha], size: 8.0pt, fill: rgb("#d62728"), anchor: "west")
  txt(170, 395, [321], size: 8.0pt, fill: ink, anchor: "center")
  txt(450, 285, [304Nb], size: 8.0pt, fill: rgb("#b050a0"), anchor: "center")
  txt(200, 465, [347], size: 8.0pt, fill: rgb("#1f4e9c"), anchor: "center")
  txt(700, 470, [347], size: 8.0pt, fill: rgb("#2e7d32"), anchor: "center")
  txt(480, 655, [蠕变时间，h], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [空洞半径，$mu$m], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 882, 35, 1225, 600, (("o", rgb("#d62728"), [实验 TP304 Laha]), ("+", rgb("#b050a0"), [实验 TP304Nb Laha]), ("+", rgb("#111111"), [实验 TP304Ti Arzate]), ("*", rgb("#2e7d32"), [实验 TP347 277MPa Needham]), ("s", rgb("#1f4e9c"), [实验 TP347 308MPa Needham]), ("line", rgb("#d62728"), [模型 TP304 Laha]), ("dot", rgb("#b050a0"), [模型 TP304Nb Laha]), ("dash", rgb("#111111"), [模型 TP321 Arzate]), ("dash", rgb("#2e7d32"), [模型 TP347 277MPa Needham]), ("line", rgb("#1f4e9c"), [模型 TP347 308MPa Needham])), size: 7.8pt)
})
