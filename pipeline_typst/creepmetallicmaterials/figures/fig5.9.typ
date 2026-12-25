// ============================================================
// 图 5.9 纯铝 650°C 四个应力下的蠕变曲线
// 原图：figures/fig5.9.png（1358×579 px）
// a 应变速率—时间；b 应变速率—应变。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 579
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 579 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1, 1000, 90, 650)
  let Y1(v) = lgmap(v, 1e-09, 1e-05, 490, 40)
  // 坐标框与刻度
  ln((90, 40), (650, 40), stroke: st(ink, 0.75pt))
  ln((650, 40), (650, 490), stroke: st(ink, 0.75pt))
  ln((90, 490), (650, 490), stroke: st(ink, 0.75pt))
  ln((90, 40), (90, 490), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]),) {
    let px = X1(v)
    ln((px, 490), (px, 490 + 6), stroke: st(ink, 0.75pt))
    txt(px, 490 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((1e-09, [$10^(-9)$]), (1e-08, [$10^(-8)$]), (1e-07, [$10^(-7)$]), (1e-06, [$10^(-6)$]), (1e-05, [$10^(-5)$]),) {
    let py = Y1(v)
    ln((90, py), (90 - 6, py), stroke: st(ink, 0.75pt))
    txt(90 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((1, 6.93474e-06), (10, 4.58174e-06), (100, 3.02712e-06), (1000, 2e-06))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt))
  let c1_2 = ((100, 4.92519e-06), (1000, 2.2e-06))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c1_3 = ((100, 6.38664e-06), (1000, 1.8e-06))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  let c1_4 = ((100, 6.70025e-06), (1000, 1.5e-06))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  txt(270, 80, [Al 650°C], size: 8.3pt, fill: ink, anchor: "center", weight: "bold")
  txt(370, 550, [时间，h], size: 8.3pt, fill: ink, anchor: "center")
  txt(30, 250, [应变速率，1/s], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(370, 565, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 380, 20, 560, 220, (("line", rgb("#d62728"), [0.01 MPa]), ("dot", rgb("#1f4e9c"), [0.02 MPa]), ("dash", rgb("#b050a0"), [0.05 MPa]), ("dash", rgb("#111111"), [0.1 MPa])), size: 4.6pt)
  let X2(v) = lgmap(v, 0.001, 0.5, 760, 1320)
  let Y2(v) = lgmap(v, 1e-09, 1e-05, 490, 40)
  // 坐标框与刻度
  ln((760, 40), (1320, 40), stroke: st(ink, 0.75pt))
  ln((1320, 40), (1320, 490), stroke: st(ink, 0.75pt))
  ln((760, 490), (1320, 490), stroke: st(ink, 0.75pt))
  ln((760, 40), (760, 490), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.001, [0.001]), (0.005, [0.005]), (0.01, [0.01]), (0.05, [0.05]), (0.1, [0.1]), (0.5, [0.5]),) {
    let px = X2(v)
    ln((px, 490), (px, 490 + 6), stroke: st(ink, 0.75pt))
    txt(px, 490 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((1e-09, [$10^(-9)$]), (1e-08, [$10^(-8)$]), (1e-07, [$10^(-7)$]), (1e-06, [$10^(-6)$]), (1e-05, [$10^(-5)$]),) {
    let py = Y2(v)
    ln((760, py), (760 - 6, py), stroke: st(ink, 0.75pt))
    txt(760 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0.002, 4.02869e-06), (0.005, 1.76611e-06), (0.01, 9.46436e-07), (0.02, 5.07183e-07), (0.05, 2.2234e-07), (0.1, 1.19149e-07), (0.2, 6.38505e-08))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt))
  let c2_2 = ((0.01, 7.57149e-06), (0.02, 4.05746e-06), (0.05, 1.77872e-06), (0.1, 9.53194e-07), (0.2, 5.10804e-07))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c2_3 = ((0.05, 7.41134e-06), (0.1, 3.97164e-06), (0.2, 2.12835e-06))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  let c2_4 = ((0.1, 9.53194e-06), (0.2, 5.10804e-06))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  txt(940, 80, [Al 650°C], size: 8.3pt, fill: ink, anchor: "center", weight: "bold")
  txt(1040, 550, [应变], size: 8.3pt, fill: ink, anchor: "center")
  txt(700, 250, [应变速率，1/s], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1040, 565, [b], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 1150, 20, 1310, 220, (("line", rgb("#d62728"), [0.01 MPa]), ("dot", rgb("#1f4e9c"), [0.02 MPa]), ("dash", rgb("#b050a0"), [0.05 MPa]), ("dash", rgb("#111111"), [0.1 MPa])), size: 4.6pt)
})
