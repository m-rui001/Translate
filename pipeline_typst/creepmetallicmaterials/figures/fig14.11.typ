// ============================================================
// 图 14.11 蠕变应力—断裂时间关系（两材料）
// 原图：figures/fig14.11.png（1358×586 px）
// a 与 b 两组数据拟合比较。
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
  let X1(v) = lgmap(v, 10, 200000, 80, 430)
  let Y1(v) = lgmap(v, 0.7, 200, 360, 40)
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
  for (v, lab) in ((1, [1]), (5, [5]), (10, [10]), (50, [50]), (100, [100]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((10, 170), (100, 140), (1000, 75), (10000, 22), (30000, 6.5), (50000, 2.8))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt, dash: "dashed"))
  let c1_2 = ((10, 170), (100, 140), (1000, 75), (10000, 22), (100000, 2))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dashed"))
  let c1_3 = ((10, 170), (100, 140), (1000, 75), (10000, 22), (100000, 5))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  for (qx, qy) in ((12, 150), (20, 160), (30, 140), (50, 140), (60, 130), (80, 120), (120, 110), (200, 95), (300, 75), (500, 60), (800, 45), (1200, 32), (2000, 25), (3000, 18), (5000, 12), (8000, 9.5), (9000, 5.5), (15000, 4.5),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 4.1, col: rgb("#111111"), fill: none, t: 1.17pt)
  }
  txt(240, 413, [断裂时间，h], size: 6.8pt, fill: ink, anchor: "center")
  txt(20, 200, [蠕变应力，MPa], size: 6.8pt, fill: ink, anchor: "center", angle: -90deg)
  txt(240, 420, [a], size: 6.8pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 100, 200, 350, 330, (("dash", rgb("#d62728"), [来源]), ("o", rgb("#111111"), [数据点]), ("dash", rgb("#b050a0"), [多项式拟合]), ("dot", rgb("#1f4e9c"), [约束拟合]),), size: 3.9pt)
  let X2(v) = lgmap(v, 10, 200000, 720, 1070)
  let Y2(v) = lgmap(v, 3.5, 240, 360, 40)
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
  for (v, lab) in ((5, [5]), (10, [10]), (50, [50]), (100, [100]), (200, [200]),) {
    let py = Y2(v)
    ln((720, py), (720 - 6, py), stroke: st(ink, 0.75pt))
    txt(720 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((10, 190), (100, 155), (1000, 95), (10000, 40), (50000, 8.5), (150000, 5))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt, dash: "dashed"))
  let c2_2 = ((10, 190), (100, 155), (1000, 95), (10000, 40), (200000, 4))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dashed"))
  let c2_3 = ((10, 190), (100, 155), (1000, 95), (10000, 40))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  for (qx, qy) in ((12, 190), (20, 175), (30, 170), (50, 160), (70, 150), (100, 140), (150, 125), (250, 105), (400, 90), (700, 70), (1000, 62), (1500, 50), (3000, 35), (5000, 24), (8000, 20), (12000, 16), (15000, 14), (20000, 12),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 4.1, col: rgb("#111111"), fill: none, t: 1.17pt)
  }
  txt(880, 413, [断裂时间，h], size: 6.8pt, fill: ink, anchor: "center")
  txt(660, 200, [蠕变应力，MPa], size: 6.8pt, fill: ink, anchor: "center", angle: -90deg)
  txt(880, 420, [b], size: 6.8pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 740, 200, 990, 330, (("dash", rgb("#d62728"), [来源]), ("o", rgb("#111111"), [数据点]), ("dash", rgb("#b050a0"), [多项式拟合]), ("dot", rgb("#1f4e9c"), [约束拟合]),), size: 3.9pt)
})
