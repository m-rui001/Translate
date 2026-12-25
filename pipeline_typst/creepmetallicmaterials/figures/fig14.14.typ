// ============================================================
// 图 14.14 18Cr12CrNb (347H) 应力—时间关系（位错蠕变与位错+空化）
// 原图：figures/fig14.14.png（1358×569 px）
// a 位错蠕变；b 位错+空化。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 569
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 569 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 10, 120000, 80, 600)
  let Y1(v) = lgmap(v, 20, 400, 480, 40)
  // 坐标框与刻度
  ln((80, 40), (600, 40), stroke: st(ink, 0.75pt))
  ln((600, 40), (600, 480), stroke: st(ink, 0.75pt))
  ln((80, 480), (600, 480), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 480), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X1(v)
    ln((px, 480), (px, 480 + 6), stroke: st(ink, 0.75pt))
    txt(px, 480 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((50, [50]), (100, [100]), (200, [200]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((12, 250), (100, 230), (1000, 195), (10000, 150), (100000, 155))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((12, 195), (100, 178), (1000, 148), (10000, 110), (100000, 80))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((12, 160), (100, 140), (1000, 105), (10000, 70), (100000, 42))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dotted"))
  let c1_4 = ((12, 95), (100, 85), (1000, 60), (10000, 35), (50000, 22))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((30, 280), (60, 270), (120, 260), (300, 255), (800, 245), (1500, 235), (3000, 225), (6000, 210), (12000, 195), (25000, 185), (50000, 180), (80000, 170), (100000, 165),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.2, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((40, 220), (90, 215), (200, 205), (500, 195), (1200, 185), (2500, 175), (5000, 165), (10000, 150), (20000, 140), (40000, 130), (80000, 120), (120000, 110),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((50, 200), (120, 190), (300, 180), (700, 170), (1500, 158), (3500, 145), (7000, 135), (15000, 120), (30000, 105), (60000, 95), (100000, 85),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 9.2, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((60, 150), (150, 140), (400, 130), (1000, 120), (2500, 105), (5000, 95), (12000, 85), (25000, 75), (50000, 65), (100000, 55),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 8.5, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  txt(160, 250, [18Cr12CrNb (347H)], size: 7.5pt, fill: ink, anchor: "center")
  txt(160, 285, [位错蠕变], size: 7.5pt, fill: ink, anchor: "center")
  txt(160, 320, [600-750 °C], size: 7.5pt, fill: ink, anchor: "center")
  txt(160, 355, [NIMS 数据], size: 7.5pt, fill: ink, anchor: "center")
  txt(340, 536, [时间，h], size: 8.3pt, fill: ink, anchor: "center")
  txt(25, 260, [应力，MPa], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(340, 550, [a], size: 8.3pt, fill: ink, anchor: "center")
  let X2(v) = lgmap(v, 10, 120000, 800, 1320)
  let Y2(v) = lgmap(v, 20, 400, 480, 40)
  // 坐标框与刻度
  ln((800, 40), (1320, 40), stroke: st(ink, 0.75pt))
  ln((1320, 40), (1320, 480), stroke: st(ink, 0.75pt))
  ln((800, 480), (1320, 480), stroke: st(ink, 0.75pt))
  ln((800, 40), (800, 480), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X2(v)
    ln((px, 480), (px, 480 + 6), stroke: st(ink, 0.75pt))
    txt(px, 480 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((50, [50]), (100, [100]), (200, [200]),) {
    let py = Y2(v)
    ln((800, py), (800 - 6, py), stroke: st(ink, 0.75pt))
    txt(800 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((12, 250), (100, 230), (1000, 195), (10000, 150), (100000, 130))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c2_2 = ((12, 195), (100, 178), (1000, 148), (10000, 110), (100000, 60))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c2_3 = ((12, 160), (100, 140), (1000, 105), (10000, 68), (100000, 22))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dotted"))
  let c2_4 = ((12, 95), (100, 85), (1000, 60), (10000, 35))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((30, 280), (60, 270), (120, 260), (300, 255), (800, 245), (1500, 235), (3000, 225), (6000, 210), (12000, 195), (25000, 185), (50000, 180), (80000, 170), (100000, 165),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 9.2, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((40, 220), (90, 215), (200, 205), (500, 195), (1200, 185), (2500, 175), (5000, 165), (10000, 150), (20000, 140), (40000, 130), (80000, 120), (120000, 110),) {
    marker(X2(qx), Y2(qy), shape: "x", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((50, 200), (120, 190), (300, 180), (700, 170), (1500, 158), (3500, 145), (7000, 135), (15000, 120), (30000, 105), (60000, 95), (100000, 85),) {
    marker(X2(qx), Y2(qy), shape: "+", r: 9.2, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((60, 150), (150, 140), (400, 130), (1000, 120), (2500, 105), (5000, 95), (12000, 85), (25000, 75), (50000, 65), (100000, 55),) {
    marker(X2(qx), Y2(qy), shape: "*", r: 8.5, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  txt(880, 250, [18Cr12CrNb (347H)], size: 7.5pt, fill: ink, anchor: "center")
  txt(880, 285, [位错与空化], size: 7.5pt, fill: ink, anchor: "center")
  txt(880, 320, [600-750 °C], size: 7.5pt, fill: ink, anchor: "center")
  txt(880, 355, [NIMS 数据], size: 7.5pt, fill: ink, anchor: "center")
  txt(1060, 536, [时间，h], size: 8.3pt, fill: ink, anchor: "center")
  txt(745, 260, [应力，MPa], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1060, 550, [b], size: 8.3pt, fill: ink, anchor: "center")
})
