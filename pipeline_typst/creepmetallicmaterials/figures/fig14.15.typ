// ============================================================
// 图 14.15 17Cr12Ni2Mo（316H） 应力—时间关系（位错蠕变 vs 位错+空化）
// 原图：figures/fig14.15.png（1358×570 px）
// a 位错蠕变；b 位错+空化。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 570
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 570 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 10, 100000, 80, 430)
  let Y1(v) = lgmap(v, 10, 300, 360, 40)
  // 坐标框与刻度
  ln((80, 40), (430, 40), stroke: st(ink, 0.75pt))
  ln((430, 40), (430, 360), stroke: st(ink, 0.75pt))
  ln((80, 360), (430, 360), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 360), stroke: st(ink, 0.75pt))
  for (v, lab) in ((10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X1(v)
    ln((px, 360), (px, 360 + 6), stroke: st(ink, 0.75pt))
    txt(px, 360 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((20, [20]), (50, [50]), (100, [100]), (200, [200]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((10, 280), (100, 250), (1000, 210), (10000, 160), (100000, 100))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.9pt))
  let c1_2 = ((10, 220), (100, 180), (1000, 130), (10000, 80), (100000, 40))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dotted"))
  let c1_3 = ((500, 200), (2000, 150), (10000, 100), (100000, 45))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt, dash: "dashed"))
  let c1_4 = ((500, 110), (3000, 70), (100000, 25))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.8pt, dash: "dashed"))
  for (qx, qy) in ((300, 260), (1000, 250), (3000, 230), (10000, 200), (20000, 180), (40000, 150), (60000, 140), (80000, 130), (100000, 120),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.2, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((600, 190), (1000, 170), (3000, 140), (10000, 110), (30000, 80), (60000, 60), (100000, 50),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 6.8, col: rgb("#1f4e9c"), fill: none, t: 2.08pt)
  }
  for (qx, qy) in ((400, 110), (1500, 90), (5000, 70), (15000, 60), (40000, 45), (80000, 40),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 7.5, col: rgb("#b050a0"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((200, 100), (600, 95), (2000, 80), (5000, 70), (15000, 55), (30000, 40), (60000, 30), (80000, 20),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 6.8, col: rgb("#111111"), fill: none, t: 2.08pt)
  }
  txt(110, 80, [17Cr12Ni2Mo（316H）], size: 5.7pt, fill: ink, anchor: "center")
  txt(110, 105, [位错蠕变], size: 5.7pt, fill: ink, anchor: "center")
  txt(110, 130, [600-750 °C], size: 5.7pt, fill: ink, anchor: "center")
  txt(110, 155, [NIMS 数据], size: 5.7pt, fill: ink, anchor: "center")
  txt(240, 413, [时间，h], size: 6.9pt, fill: ink, anchor: "center")
  txt(20, 200, [应力，MPa], size: 6.9pt, fill: ink, anchor: "center", angle: -90deg)
  txt(240, 420, [a], size: 6.9pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 100, 200, 350, 330, (("o", rgb("#d62728"), [600°C]), ("x", rgb("#1f4e9c"), [650°C]), ("+", rgb("#b050a0"), [700°C]), ("d", rgb("#111111"), [750°C]),), size: 4.2pt)
  let X2(v) = lgmap(v, 10, 100000, 720, 1070)
  let Y2(v) = lgmap(v, 10, 300, 360, 40)
  // 坐标框与刻度
  ln((720, 40), (1070, 40), stroke: st(ink, 0.75pt))
  ln((1070, 40), (1070, 360), stroke: st(ink, 0.75pt))
  ln((720, 360), (1070, 360), stroke: st(ink, 0.75pt))
  ln((720, 40), (720, 360), stroke: st(ink, 0.75pt))
  for (v, lab) in ((10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X2(v)
    ln((px, 360), (px, 360 + 6), stroke: st(ink, 0.75pt))
    txt(px, 360 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((20, [20]), (50, [50]), (100, [100]), (200, [200]),) {
    let py = Y2(v)
    ln((720, py), (720 - 6, py), stroke: st(ink, 0.75pt))
    txt(720 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((10, 280), (100, 250), (1000, 210), (10000, 160), (100000, 100))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.9pt))
  let c2_2 = ((10, 220), (100, 185), (1000, 140), (10000, 90), (100000, 50))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dotted"))
  let c2_3 = ((500, 190), (2000, 150), (10000, 95), (100000, 42))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt, dash: "dashed"))
  let c2_4 = ((500, 110), (3000, 70), (100000, 25))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.8pt, dash: "dashed"))
  for (qx, qy) in ((300, 260), (1000, 250), (3000, 230), (10000, 200), (20000, 180), (40000, 150), (60000, 140), (80000, 130), (100000, 120),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 8.2, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((600, 190), (1000, 170), (3000, 140), (10000, 110), (30000, 80), (60000, 60), (100000, 50),) {
    marker(X2(qx), Y2(qy), shape: "x", r: 6.8, col: rgb("#1f4e9c"), fill: none, t: 2.08pt)
  }
  for (qx, qy) in ((400, 110), (1500, 90), (5000, 70), (15000, 60), (40000, 45), (80000, 40),) {
    marker(X2(qx), Y2(qy), shape: "+", r: 7.5, col: rgb("#b050a0"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((200, 100), (600, 95), (2000, 80), (5000, 70), (15000, 55), (30000, 40), (60000, 30), (80000, 20),) {
    marker(X2(qx), Y2(qy), shape: "d", r: 6.8, col: rgb("#111111"), fill: none, t: 2.08pt)
  }
  txt(750, 80, [17Cr12Ni2Mo（316H）], size: 5.7pt, fill: ink, anchor: "center")
  txt(750, 105, [位错与空化], size: 5.7pt, fill: ink, anchor: "center")
  txt(750, 130, [600-750 °C], size: 5.7pt, fill: ink, anchor: "center")
  txt(750, 155, [NIMS 数据], size: 5.7pt, fill: ink, anchor: "center")
  txt(880, 413, [时间，h], size: 6.9pt, fill: ink, anchor: "center")
  txt(660, 200, [应力，MPa], size: 6.9pt, fill: ink, anchor: "center", angle: -90deg)
  txt(880, 420, [b], size: 6.9pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 100, 200, 350, 330, (("o", rgb("#d62728"), [600°C]), ("x", rgb("#1f4e9c"), [650°C]), ("+", rgb("#b050a0"), [700°C]), ("d", rgb("#111111"), [750°C]),), size: 4.2pt)
})
