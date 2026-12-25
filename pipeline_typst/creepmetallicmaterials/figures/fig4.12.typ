// ============================================================
// 图 4.12 Cu-OFP 75°C 180 MPa 蠕变试验
// 原图：figures/fig4.12.png（1358×577 px）
// a 蠕变应变—时间；b 蠕变速率—时间（双对数）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 577
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 13.5cm, height: 577 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 1000, 101, 660)
  let Y1(v) = lmap(v, 0, 0.0525, 459, 33)
  // 坐标框与刻度
  ln((101, 33), (660, 33), stroke: st(ink, 0.75pt))
  ln((660, 33), (660, 459), stroke: st(ink, 0.75pt))
  ln((101, 459), (660, 459), stroke: st(ink, 0.75pt))
  ln((101, 33), (101, 459), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (250, [250]), (500, [500]), (750, [750]), (1000, [1000]),) {
    let px = X1(v)
    ln((px, 459), (px, 459 + 6), stroke: st(ink, 0.75pt))
    txt(px, 459 + 18, lab, size: 7.0pt)
  }
  for (v, lab) in ((0.01, [0.01]), (0.02, [0.02]), (0.03, [0.03]), (0.04, [0.04]),) {
    let py = Y1(v)
    ln((101, py), (101 - 6, py), stroke: st(ink, 0.75pt))
    txt(101 - 10, py, lab, size: 7.0pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (25, 0.01), (50, 0.0149), (75, 0.0186), (100, 0.0217), (125, 0.0243), (150, 0.0266), (175, 0.0286), (200, 0.0304), (225, 0.032), (250, 0.0334), (275, 0.0347), (300, 0.0359), (325, 0.037), (350, 0.038), (375, 0.0389), (400, 0.0397), (425, 0.0405), (450, 0.0412), (475, 0.0418), (500, 0.0424), (525, 0.043), (550, 0.0435), (575, 0.0439), (600, 0.0444), (625, 0.0448), (650, 0.0452), (675, 0.0455), (700, 0.0458), (725, 0.0461), (750, 0.0464), (775, 0.0466), (800, 0.0469), (825, 0.0471), (850, 0.0473), (875, 0.0475), (900, 0.0477), (925, 0.0478), (950, 0.048), (975, 0.0481), (1000, 0.0483))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dotted"))
  for (qx, qy) in ((0, 0), (50, 0.0149), (100, 0.0217), (150, 0.0266), (200, 0.0304), (250, 0.0334), (300, 0.0359), (350, 0.038), (400, 0.0397), (450, 0.0412), (500, 0.0424), (550, 0.0435), (600, 0.0444), (650, 0.0452), (700, 0.0458), (750, 0.0464), (800, 0.0469), (850, 0.0473), (900, 0.0477), (950, 0.048), (1000, 0.0483),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 4.4, col: rgb("#d62728"), fill: none, t: 1.82pt)
  }
  txt(220, 80, [Cu-OFP 75°C], size: 9.0pt, fill: ink, anchor: "center", weight: "bold")
  txt(380, 520, [时间，h], size: 8.2pt, fill: ink, anchor: "center")
  txt(22, 240, [应变], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(380.5, 561, [a)], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 340, 260, 650, 425, (("of", rgb("#d62728"), [实验]), ("dash", rgb("#1f4e9c"), [应力 adaptation]), ("dashdot", rgb("#b050a0"), [膨胀积分]), ("dot", rgb("#111111"), [最大应力积分])), size: 6.0pt)
  let X2(v) = lgmap(v, 1, 1000, 775, 1330)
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
  txt(1052.5, 561, [b)], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 1050, 40, 1325, 160, (("of", rgb("#d62728"), [实验]), ("dash", rgb("#1f4e9c"), [应力 adaptation])), size: 6.0pt)
})
