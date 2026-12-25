// ============================================================
// 图 4.13 Cu-OFP 75°C 175 MPa 蠕变试验（至断裂）
// 原图：figures/fig4.13.png（1358×582 px）
// a 蠕变应变—时间；b 蠕变速率—时间（双对数）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 582
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 13.5cm, height: 582 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 1200, 101, 660)
  let Y1(v) = lmap(v, 0, 0.3675, 459, 33)
  // 坐标框与刻度
  ln((101, 33), (660, 33), stroke: st(ink, 0.75pt))
  ln((660, 33), (660, 459), stroke: st(ink, 0.75pt))
  ln((101, 459), (660, 459), stroke: st(ink, 0.75pt))
  ln((101, 33), (101, 459), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (300, [300]), (600, [600]), (900, [900]), (1200, [1200]),) {
    let px = X1(v)
    ln((px, 459), (px, 459 + 6), stroke: st(ink, 0.75pt))
    txt(px, 459 + 18, lab, size: 7.0pt)
  }
  for (v, lab) in ((0.07, [0.07]), (0.14, [0.14]), (0.21, [0.21]), (0.28, [0.28]),) {
    let py = Y1(v)
    ln((101, py), (101 - 6, py), stroke: st(ink, 0.75pt))
    txt(101 - 10, py, lab, size: 7.0pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (30, 0.0703), (60, 0.1044), (90, 0.1304), (120, 0.1518), (150, 0.1701), (180, 0.186), (210, 0.2), (240, 0.2125), (270, 0.2237), (300, 0.2338), (330, 0.243), (360, 0.2513), (390, 0.2589), (420, 0.2658), (450, 0.2721), (480, 0.278), (510, 0.2833), (540, 0.2882), (570, 0.2928), (600, 0.2969), (630, 0.3008), (660, 0.3044), (690, 0.3076), (720, 0.3107), (750, 0.3135), (780, 0.3161), (810, 0.3185), (840, 0.3208), (870, 0.3228), (900, 0.3248), (930, 0.3265), (960, 0.3282), (990, 0.3297), (1020, 0.3311), (1050, 0.3325), (1080, 0.3337), (1110, 0.3348), (1140, 0.3359), (1170, 0.3369), (1200, 0.3378))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dotted"))
  for (qx, qy) in ((0, 0), (60, 0.1044), (120, 0.1518), (180, 0.186), (240, 0.2125), (300, 0.2338), (360, 0.2513), (420, 0.2658), (480, 0.278), (540, 0.2882), (600, 0.2969), (660, 0.3044), (720, 0.3107), (780, 0.3161), (840, 0.3208), (900, 0.3248), (960, 0.3282), (1020, 0.3311), (1080, 0.3337), (1140, 0.3359), (1200, 0.3378),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 4.4, col: rgb("#d62728"), fill: none, t: 1.82pt)
  }
  txt(220, 80, [Cu-OFP 75°C], size: 9.0pt, fill: ink, anchor: "center", weight: "bold")
  txt(380, 520, [时间，h], size: 8.2pt, fill: ink, anchor: "center")
  txt(22, 240, [应变], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(380.5, 566, [a)], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 340, 260, 650, 425, (("of", rgb("#d62728"), [实验]), ("dash", rgb("#1f4e9c"), [应力 adaptation]), ("dashdot", rgb("#b050a0"), [膨胀积分]), ("dot", rgb("#111111"), [最大应力积分])), size: 6.0pt)
  let X2(v) = lgmap(v, 1, 1200, 775, 1330)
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
  txt(1052.5, 566, [b)], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 1050, 40, 1325, 160, (("of", rgb("#d62728"), [实验]), ("dash", rgb("#1f4e9c"), [应力 adaptation])), size: 6.0pt)
})
