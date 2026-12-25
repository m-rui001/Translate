// ============================================================
// 图 14.4 321H 蠕变应力—断裂时间（PAT 1.2 与分段截断）
// 原图：figures/fig14.4.png（1358×572 px）
// a PAT 1.2 各温度曲线；b 未剔除、PAT 3.1、PAT 3.2。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 572
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 572 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 30, 500000, 85, 630)
  let Y1(v) = lgmap(v, 25, 400, 490, 40)
  // 坐标框与刻度
  ln((85, 40), (630, 40), stroke: st(ink, 0.75pt))
  ln((630, 40), (630, 490), stroke: st(ink, 0.75pt))
  ln((85, 490), (630, 490), stroke: st(ink, 0.75pt))
  ln((85, 40), (85, 490), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X1(v)
    ln((px, 490), (px, 490 + 6), stroke: st(ink, 0.75pt))
    txt(px, 490 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((30, [30]), (50, [50]), (100, [100]), (200, [200]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((200, 340), (500, 300), (2000, 240), (10000, 175), (50000, 120), (200000, 85))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.9pt))
  let c1_2 = ((80, 260), (300, 220), (1500, 170), (10000, 120), (50000, 80), (300000, 45))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dotted"))
  let c1_3 = ((50, 200), (200, 170), (1000, 125), (10000, 80), (50000, 50), (200000, 28))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dashed"))
  let c1_4 = ((35, 160), (150, 130), (800, 95), (8000, 58), (40000, 35))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.7pt, dash: "dashed"))
  let c1_5 = ((30, 130), (100, 105), (500, 75), (5000, 43))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt))
  txt(470, 90, [PAT 1.2], size: 8.6pt, fill: ink, anchor: "center", weight: "bold")
  txt(470, 130, [321H], size: 8.6pt, fill: ink, anchor: "center", weight: "bold")
  txt(360, 546, [断裂时间，h], size: 8.3pt, fill: ink, anchor: "center")
  txt(25, 265, [蠕变应力，MPa], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(360, 560, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 110, 40, 360, 320, (("line", rgb("#d62728"), [550°C]), ("dot", rgb("#1f4e9c"), [575°C]), ("dash", rgb("#b050a0"), [600°C]), ("dash", rgb("#111111"), [625°C]), ("line", rgb("#1f4e9c"), [650°C]),), size: 5.5pt)
  let X2(v) = lgmap(v, 0.03, 150, 800, 1300)
  let Y2(v) = lgmap(v, 25, 400, 490, 40)
  // 坐标框与刻度
  ln((800, 40), (1300, 40), stroke: st(ink, 0.75pt))
  ln((1300, 40), (1300, 490), stroke: st(ink, 0.75pt))
  ln((800, 490), (1300, 490), stroke: st(ink, 0.75pt))
  ln((800, 40), (800, 490), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.1, [$10^(-1)$]), (1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]),) {
    let px = X2(v)
    ln((px, 490), (px, 490 + 6), stroke: st(ink, 0.75pt))
    txt(px, 490 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((30, [30]), (50, [50]), (100, [100]), (200, [200]),) {
    let py = Y2(v)
    ln((800, py), (800 - 6, py), stroke: st(ink, 0.75pt))
    txt(800 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0.04, 320), (0.1, 300), (1, 255), (10, 195), (100, 130), (150, 110))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.9pt))
  let c2_2 = ((0.04, 315), (0.1, 295), (1, 250), (10, 190), (100, 128), (130, 108))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt, dash: "dotted"))
  let c2_3 = ((0.04, 305), (0.1, 285), (1, 240), (10, 180), (100, 118), (140, 90))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dashed"))
  for (qx, qy) in ((0.045, 310), (0.08, 300), (0.15, 290), (0.3, 275), (0.5, 265), (0.8, 250), (1.5, 235), (3, 215), (5, 200), (8, 185), (12, 170), (20, 155), (30, 140), (50, 125), (80, 112), (120, 100),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 3.7, col: rgb("#1f4e9c"), fill: none, t: 1.30pt)
  }
  txt(1170, 75, [321H], size: 8.6pt, fill: ink, anchor: "center", weight: "bold")
  txt(1060, 546, [断裂时间，kh], size: 8.3pt, fill: ink, anchor: "center")
  txt(715, 265, [蠕变应力，MPa], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1060, 560, [b], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 820, 350, 1290, 475, (("line", rgb("#111111"), [未剔除]), ("dot", rgb("#d62728"), [PAT 3.1 去除长期数据]), ("dash", rgb("#1f4e9c"), [PAT 3.2 去除低应力数据]),), size: 5.8pt)
})
