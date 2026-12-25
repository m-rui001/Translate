// ============================================================
// 图 4.9 Cu-OFP 75°C 160 MPa 蠕变试验（模型与实验）
// 原图：figures/fig4.9.png（1358×602 px）
// a 蠕变应变—时间；b 蠕变速率—时间（双对数）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 602
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 13.5cm, height: 602 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 12000, 101, 660)
  let Y1(v) = lmap(v, 0, 0.042, 459, 33)
  // 坐标框与刻度
  ln((101, 33), (660, 33), stroke: st(ink, 0.75pt))
  ln((660, 33), (660, 459), stroke: st(ink, 0.75pt))
  ln((101, 459), (660, 459), stroke: st(ink, 0.75pt))
  ln((101, 33), (101, 459), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (3000, [3000]), (6000, [6000]), (9000, [9000]), (12000, [12000]),) {
    let px = X1(v)
    ln((px, 459), (px, 459 + 6), stroke: st(ink, 0.75pt))
    txt(px, 459 + 18, lab, size: 7.0pt)
  }
  for (v, lab) in ((0.008, [0.01]), (0.016, [0.02]), (0.024, [0.02]), (0.032, [0.03]),) {
    let py = Y1(v)
    ln((101, py), (101 - 6, py), stroke: st(ink, 0.75pt))
    txt(101 - 10, py, lab, size: 7.0pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (300, 0.008), (600, 0.0119), (900, 0.0149), (1200, 0.0173), (1500, 0.0194), (1800, 0.0213), (2100, 0.0229), (2400, 0.0243), (2700, 0.0256), (3000, 0.0267), (3300, 0.0278), (3600, 0.0287), (3900, 0.0296), (4200, 0.0304), (4500, 0.0311), (4800, 0.0318), (5100, 0.0324), (5400, 0.0329), (5700, 0.0335), (6000, 0.0339), (6300, 0.0344), (6600, 0.0348), (6900, 0.0352), (7200, 0.0355), (7500, 0.0358), (7800, 0.0361), (8100, 0.0364), (8400, 0.0367), (8700, 0.0369), (9000, 0.0371), (9300, 0.0373), (9600, 0.0375), (9900, 0.0377), (10200, 0.0378), (10500, 0.038), (10800, 0.0381), (11100, 0.0383), (11400, 0.0384), (11700, 0.0385), (12000, 0.0386))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dotted"))
  for (qx, qy) in ((0, 0), (600, 0.0119), (1200, 0.0173), (1800, 0.0213), (2400, 0.0243), (3000, 0.0267), (3600, 0.0287), (4200, 0.0304), (4800, 0.0318), (5400, 0.0329), (6000, 0.0339), (6600, 0.0348), (7200, 0.0355), (7800, 0.0361), (8400, 0.0367), (9000, 0.0371), (9600, 0.0375), (10200, 0.0378), (10800, 0.0381), (11400, 0.0384), (12000, 0.0386),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 4.4, col: rgb("#d62728"), fill: none, t: 1.82pt)
  }
  txt(220, 80, [Cu-OFP 75°C], size: 9.0pt, fill: ink, anchor: "center", weight: "bold")
  txt(380, 520, [时间，h], size: 8.2pt, fill: ink, anchor: "center")
  txt(22, 240, [应变], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(380.5, 586, [a)], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 340, 260, 650, 425, (("of", rgb("#d62728"), [实验]), ("dash", rgb("#1f4e9c"), [应力 adaptation]), ("dashdot", rgb("#b050a0"), [膨胀积分]), ("dot", rgb("#111111"), [最大应力积分])), size: 6.0pt)
  let X2(v) = lgmap(v, 1, 12000, 775, 1330)
  let Y2(v) = lgmap(v, 1e-09, 1e-06, 459, 33)
  // 坐标框与刻度
  ln((775, 33), (1330, 33), stroke: st(ink, 0.75pt))
  ln((1330, 33), (1330, 459), stroke: st(ink, 0.75pt))
  ln((775, 459), (1330, 459), stroke: st(ink, 0.75pt))
  ln((775, 33), (775, 459), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]),) {
    let px = X2(v)
    ln((px, 459), (px, 459 + 6), stroke: st(ink, 0.75pt))
    txt(px, 459 + 18, lab, size: 7.0pt)
  }
  for (v, lab) in ((1e-08, [$10^(-8)$]), (1e-07, [$10^(-7)$]), (1e-06, [$10^(-6)$]),) {
    let py = Y2(v)
    ln((775, py), (775 - 6, py), stroke: st(ink, 0.75pt))
    txt(775 - 10, py, lab, size: 7.0pt, anchor: "east")
  }
  let c2_1 = ((10, 8e-07), (100, 2e-07), (300, 8e-08), (1000, 2e-08))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dotted"))
  for (qx, qy) in ((1, 1e-06), (10, 3e-07), (100, 9e-08), (300, 6e-08), (600, 2e-07), (1000, 6e-08),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 4.4, col: rgb("#d62728"), fill: none, t: 1.82pt)
  }
  txt(900, 200, [75°C, 175MPa], size: 8.2pt, fill: ink, anchor: "center")
  txt(1050, 520, [时间，h], size: 8.2pt, fill: ink, anchor: "center")
  txt(700, 240, [应变速率，1/s], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1052.5, 586, [b)], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 1050, 40, 1325, 160, (("of", rgb("#d62728"), [实验]), ("dash", rgb("#1f4e9c"), [应力 adaptation])), size: 6.0pt)
})
