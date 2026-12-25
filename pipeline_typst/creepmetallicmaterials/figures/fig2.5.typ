// ============================================================
// 图 2.5 铝的攀移增强因子随温度变化（五个应变速率）
// 原图：figures/fig2.5.png（886×712 px）
// 半对数坐标（纵轴对数）。空心标记为 gclimb，同色线为 fclglide。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 712
#let k = kit(W, H, wcm: 13.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 13.2cm, height: 712 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 350, 115, 860)
  let Y1(v) = lgmap(v, 1, 2e+09, 602, 8)
  // 坐标框与刻度
  ln((115, 8), (860, 8), stroke: st(ink, 0.75pt))
  ln((860, 8), (860, 602), stroke: st(ink, 0.75pt))
  ln((115, 602), (860, 602), stroke: st(ink, 0.75pt))
  ln((115, 8), (115, 602), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (50, [50]), (100, [100]), (200, [200]), (300, [300]),) {
    let px = X1(v)
    ln((px, 602), (px, 602 + 6), stroke: st(ink, 0.75pt))
    txt(px, 602 + 18, lab, size: 10.5pt)
  }
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]), (1e+06, [$10^6$]),) {
    let py = Y1(v)
    ln((115, py), (115 - 6, py), stroke: st(ink, 0.75pt))
    txt(115 - 10, py, lab, size: 10.5pt, anchor: "east")
  }
  let c1_1 = ((0, 160000), (15, 9300), (29, 1200), (44, 72), (58, 4.9), (73, 2.1), (87, 1.5), (100, 1.4))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.3pt))
  let c1_2 = ((0, 1.9e+07), (15, 1.1e+06), (29, 26000), (44, 2700), (58, 350), (73, 51), (87, 12), (102, 5.6), (120, 3), (140, 1.9), (160, 1.5))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.3pt, dash: "dotted"))
  let c1_3 = ((0, 1.47e+09), (15, 2.7e+07), (29, 1.9e+06), (44, 160000), (58, 17500), (73, 2940), (87, 570), (102, 117), (116, 33.6), (131, 10.8), (146, 4.5), (160, 2.2), (175, 1.2))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.3pt, dash: "dashed"))
  let c1_4 = ((25, 2e+08), (44, 4.4e+08), (58, 1.2e+06), (73, 240000), (87, 42000), (102, 9000), (116, 1100), (131, 250), (146, 91), (160, 20), (175, 8), (190, 3.5), (210, 2.3))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.3pt, dash: "dashed"))
  let c1_5 = ((75, 6e+06), (90, 400000), (105, 80000), (120, 20000), (135, 6000), (150, 1800), (165, 600), (180, 220), (195, 90), (210, 40), (225, 18), (240, 8), (255, 4), (270, 2.2), (290, 1.5), (320, 1.3))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.3pt))
  for (qx, qy) in ((0, 160000), (15, 9300), (29, 1200), (44, 72), (58, 4.9), (73, 2.1), (87, 1.5),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0, 1.9e+07), (15, 1.1e+06), (29, 26000), (44, 2700), (58, 350), (73, 51), (87, 12), (102, 5.6),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0, 1.47e+09), (15, 2.7e+07), (29, 1.9e+06), (44, 160000), (58, 17500), (73, 2940), (87, 570), (102, 117), (116, 33.6), (131, 10.8), (146, 4.5), (160, 2.2), (175, 1.2),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.5, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((25, 2e+08), (44, 4.4e+08), (58, 1.2e+06), (73, 240000), (87, 42000), (102, 9000), (116, 1100), (131, 250), (146, 91), (160, 20), (175, 8), (190, 3.5), (210, 2.3),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((75, 6e+06), (90, 400000), (105, 80000), (120, 20000), (135, 6000), (150, 1800), (165, 600), (180, 220), (195, 90), (210, 40), (225, 18), (240, 8), (255, 4), (270, 2.2), (290, 1.5),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  txt(300, 60, [Al], size: 13.4pt, fill: ink, anchor: "center", weight: "bold")
  txt(455, 690, [温度，°C], size: 11.8pt, fill: ink, anchor: "center")
  txt(22, 300, [攀移增强因子], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 505, 190, 852, 450, (("o", rgb("#d62728"), [gclimb 1e-12 1/s]), ("line", rgb("#d62728"), [fclglide 1e-12 1/s]), ("x", rgb("#1f4e9c"), [gclimb 1e-10 1/s]), ("dot", rgb("#1f4e9c"), [fclglide 1e-10 1/s]), ("+", rgb("#b050a0"), [gclimb 1e-08 1/s]), ("dash", rgb("#b050a0"), [fclglide 1e-08 1/s]), ("x", rgb("#111111"), [gclimb 1e-06 1/s]), ("dash", rgb("#111111"), [fclglide 1e-06 1/s]), ("s", rgb("#1f4e9c"), [gclimb 0.0001 1/s]), ("line", rgb("#1f4e9c"), [fclglide 0.0001 1/s])), size: 8.3pt)
})
