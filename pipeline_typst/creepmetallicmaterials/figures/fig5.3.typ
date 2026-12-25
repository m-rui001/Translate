// ============================================================
// 图 5.3 316H 700°C 低应力初始蠕变应变速率
// 原图：figures/fig5.3.png（1358×580 px）
// a 应变速率—时间；b 应变速率—应变。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 580
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 580 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1, 1000, 88, 640)
  let Y1(v) = lgmap(v, 1e-12, 1e-08, 470, 40)
  // 坐标框与刻度
  ln((88, 40), (640, 40), stroke: st(ink, 0.75pt))
  ln((640, 40), (640, 470), stroke: st(ink, 0.75pt))
  ln((88, 470), (640, 470), stroke: st(ink, 0.75pt))
  ln((88, 40), (88, 470), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]),) {
    let px = X1(v)
    ln((px, 470), (px, 470 + 6), stroke: st(ink, 0.75pt))
    txt(px, 470 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((1e-12, [$10^(-12)$]), (1e-10, [$10^(-10)$]), (1e-08, [$10^(-8)$]),) {
    let py = Y1(v)
    ln((88, py), (88 - 6, py), stroke: st(ink, 0.75pt))
    txt(88 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((1, 1.8e-09), (3, 1.32336e-09), (10, 9.44653e-10), (30, 6.9451e-10), (100, 4.95761e-10), (300, 3.64484e-10), (1000, 2.60179e-10))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt))
  let c1_2 = ((1, 1.4e-09), (3, 1.02928e-09), (10, 7.3473e-10), (30, 5.40175e-10), (100, 3.85592e-10), (300, 2.83488e-10), (1000, 2.02362e-10))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c1_3 = ((1, 1.1e-09), (3, 8.08721e-10), (10, 5.77288e-10), (30, 4.24423e-10), (100, 3.02965e-10), (300, 2.2274e-10), (1000, 1.58998e-10))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  let c1_4 = ((1, 8.5e-10), (3, 6.24921e-10), (10, 4.46086e-10), (30, 3.27963e-10), (100, 2.34109e-10), (300, 1.72117e-10), (1000, 1.22862e-10))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  let c1_5 = ((1, 6.5e-10), (3, 4.77881e-10), (10, 3.41125e-10), (30, 2.50795e-10), (100, 1.79025e-10), (300, 1.31619e-10), (1000, 9.39536e-11))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt))
  let c1_6 = ((1, 5e-10), (3, 3.676e-10), (10, 2.62404e-10), (30, 1.92919e-10), (100, 1.37711e-10), (300, 1.01246e-10), (1000, 7.2272e-11))
  pl(c1_6.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dotted"))
  txt(220, 300, [斜率 0.8], size: 7.9pt, fill: ink, anchor: "center")
  txt(360, 522, [时间，h], size: 8.3pt, fill: ink, anchor: "center")
  txt(25, 240, [应变速率，1/s], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(360, 555, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 390, 20, 560, 200, (("line", rgb("#d62728"), [3.2 MPa]), ("dot", rgb("#1f4e9c"), [4.3 MPa]), ("dash", rgb("#b050a0"), [5.4 MPa]), ("dash", rgb("#111111"), [6.6 MPa]), ("line", rgb("#1f4e9c"), [7.7 MPa]), ("dot", rgb("#b050a0"), [8.8 MPa])), size: 4.4pt)
  let X2(v) = lgmap(v, 1e-05, 0.001, 760, 1310)
  let Y2(v) = lgmap(v, 1e-12, 1e-08, 470, 40)
  // 坐标框与刻度
  ln((760, 40), (1310, 40), stroke: st(ink, 0.75pt))
  ln((1310, 40), (1310, 470), stroke: st(ink, 0.75pt))
  ln((760, 470), (1310, 470), stroke: st(ink, 0.75pt))
  ln((760, 40), (760, 470), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1e-05, [$10^(-5)$]), (0.0001, [$10^(-4)$]), (0.001, [$10^(-3)$]),) {
    let px = X2(v)
    ln((px, 470), (px, 470 + 6), stroke: st(ink, 0.75pt))
    txt(px, 470 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((1e-12, [$10^(-12)$]), (1e-10, [$10^(-10)$]), (1e-08, [$10^(-8)$]),) {
    let py = Y2(v)
    ln((760, py), (760 - 6, py), stroke: st(ink, 0.75pt))
    txt(760 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((1.2e-05, 3.78709e-09), (2e-05, 3.24901e-09), (4e-05, 2.63902e-09), (8e-05, 2.14355e-09), (0.00015, 1.77514e-09), (0.0003, 1.44186e-09))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt))
  let c2_2 = ((1.2e-05, 2.65096e-09), (2e-05, 2.27431e-09), (4e-05, 1.84731e-09), (8e-05, 1.50048e-09), (0.00015, 1.2426e-09), (0.0003, 1.0093e-09))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c2_3 = ((1.2e-05, 1.79887e-09), (2e-05, 1.54328e-09), (4e-05, 1.25353e-09), (8e-05, 1.01818e-09), (0.00015, 8.43192e-10), (0.0003, 6.84884e-10))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  let c2_4 = ((1.2e-05, 1.2308e-09), (2e-05, 1.05593e-09), (4e-05, 8.5768e-10), (8e-05, 6.96653e-10), (0.00015, 5.76921e-10), (0.0003, 4.68605e-10))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  let c2_5 = ((1.2e-05, 8.04757e-10), (2e-05, 6.90415e-10), (4e-05, 5.60791e-10), (8e-05, 4.55504e-10), (0.00015, 3.77217e-10), (0.0003, 3.06396e-10))
  pl(c2_5.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt))
  let c2_6 = ((1.2e-05, 5.20725e-10), (2e-05, 4.46739e-10), (4e-05, 3.62865e-10), (8e-05, 2.94738e-10), (0.00015, 2.44082e-10), (0.0003, 1.98256e-10))
  pl(c2_6.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dotted"))
  txt(1010, 170, [316H], size: 8.6pt, fill: ink, anchor: "center", weight: "bold")
  txt(1030, 522, [应变], size: 8.3pt, fill: ink, anchor: "center")
  txt(700, 290, [应变速率，1/s], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1030, 555, [b], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 1060, 20, 1220, 200, (("line", rgb("#d62728"), [3.2 MPa]), ("dot", rgb("#1f4e9c"), [4.3 MPa]), ("dash", rgb("#b050a0"), [5.4 MPa]), ("dash", rgb("#111111"), [6.6 MPa]), ("line", rgb("#1f4e9c"), [7.7 MPa]), ("dot", rgb("#b050a0"), [8.8 MPa])), size: 4.4pt)
})
