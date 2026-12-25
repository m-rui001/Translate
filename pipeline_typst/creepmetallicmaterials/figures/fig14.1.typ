// ============================================================
// 图 14.1 321H 应力—断裂时间关系（多温度）
// 原图：figures/fig14.1.png（1064×708 px）
// 双对数坐标；实验点、预测线与外推线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1064
#let H = 708
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 708 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.3, 500000, 120, 1020)
  let Y1(v) = lgmap(v, 25, 400, 620, 40)
  // 坐标框与刻度
  ln((120, 40), (1020, 40), stroke: st(ink, 0.75pt))
  ln((1020, 40), (1020, 620), stroke: st(ink, 0.75pt))
  ln((120, 620), (1020, 620), stroke: st(ink, 0.75pt))
  ln((120, 40), (120, 620), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X1(v)
    ln((px, 620), (px, 620 + 6), stroke: st(ink, 0.75pt))
    txt(px, 620 + 18, lab, size: 8.4pt)
  }
  for (v, lab) in ((30, [30]), (50, [50]), (100, [100]), (200, [200]),) {
    let py = Y1(v)
    ln((120, py), (120 - 6, py), stroke: st(ink, 0.75pt))
    txt(120 - 10, py, lab, size: 8.4pt, anchor: "east")
  }
  let c1_1 = ((0.4, 350), (1, 330), (10, 280), (100, 215), (1000, 150), (10000, 95), (100000, 55), (500000, 33))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 2.0pt))
  let c1_2 = ((0.4, 300), (1, 280), (10, 235), (100, 180), (1000, 128), (10000, 82), (100000, 48), (300000, 33))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dotted"))
  let c1_3 = ((0.4, 250), (1, 230), (10, 190), (100, 145), (1000, 100), (10000, 62), (100000, 35))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt, dash: "dashed"))
  let c1_4 = ((0.4, 190), (1, 172), (10, 140), (100, 105), (1000, 72), (10000, 45), (100000, 25))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.8pt, dash: "dashed"))
  let c1_5 = ((0.4, 145), (1, 130), (10, 102), (100, 72), (1000, 46), (10000, 26))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt))
  let c1_6 = ((0.4, 110), (1, 98), (10, 75), (100, 52), (1000, 32))
  pl(c1_6.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt, dash: "dotted"))
  let c1_7 = ((0.4, 80), (1, 70), (10, 52), (100, 34))
  pl(c1_7.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.8pt, dash: "dotted"))
  for (qx, qy) in ((6, 340), (10, 330), (20, 310), (40, 290), (100, 260), (200, 240), (400, 220), (1000, 200), (3000, 170), (10000, 140), (30000, 120), (100000, 100), (200000, 80),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((6, 280), (20, 255), (100, 210), (400, 180), (1000, 160), (3000, 140), (10000, 115), (30000, 95), (100000, 75),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.8, col: rgb("#1f4e9c"), fill: none, t: 2.47pt)
  }
  for (qx, qy) in ((10, 220), (50, 190), (200, 160), (1000, 130), (3000, 110), (10000, 85), (30000, 65), (100000, 50),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.5, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((6, 170), (50, 140), (200, 115), (1000, 90), (3000, 72), (10000, 52), (30000, 38), (100000, 28),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 8.2, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((10, 125), (50, 100), (200, 80), (1000, 58), (3000, 42), (10000, 28),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 3.1, col: rgb("#1f4e9c"), fill: none, t: 1.30pt)
  }
  for (qx, qy) in ((10, 95), (50, 74), (200, 56), (1000, 38), (3000, 26),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 8.2, col: rgb("#b050a0"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((10, 68), (50, 50), (200, 36),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.1, col: rgb("#111111"), fill: none, t: 2.34pt)
  }
  txt(700, 110, [PAT 1.2], size: 13.4pt, fill: ink, anchor: "center")
  txt(700, 160, [321H], size: 13.4pt, fill: ink, anchor: "center")
  txt(560, 679, [断裂时间，h], size: 11.6pt, fill: ink, anchor: "center")
  txt(35, 340, [蠕变应力，MPa], size: 11.6pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 150, 40, 750, 570, (("o", rgb("#d62728"), [550 实验]), ("dash", rgb("#d62728"), [550 预测]), ("x", rgb("#1f4e9c"), [575 实验]), ("dot", rgb("#1f4e9c"), [575 预测]), ("+", rgb("#b050a0"), [600 实验]), ("dash", rgb("#b050a0"), [600 预测]), ("d", rgb("#111111"), [625 实验]), ("dash", rgb("#111111"), [625 预测]), ("o", rgb("#1f4e9c"), [650 实验]), ("line", rgb("#1f4e9c"), [650 预测]), ("*", rgb("#b050a0"), [675 实验]), ("dot", rgb("#b050a0"), [675 预测]), ("x", rgb("#111111"), [700 实验]), ("dot", rgb("#111111"), [700 预测]), ("o", rgb("#d62728"), [725 实验]), ("dash", rgb("#d62728"), [725 预测]), ("o", rgb("#b050a0"), [750 实验]), ("line", rgb("#b050a0"), [750 预测]), ("o", rgb("#111111"), [775 实验]), ("dot", rgb("#111111"), [775 外推]),), size: 6.6pt)
})
