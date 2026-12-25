// ============================================================
// 图 4.3 P91 钢 600°C 蠕变速率—时间曲线（双对数）
// 原图：figures/fig4.3.png（1064×676 px）
// 四条曲线对应四个应力。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1064
#let H = 676
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.5cm, height: 676 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1, 10000, 132, 755)
  let Y1(v) = lgmap(v, 1e-10, 0.0001, 560, 1)
  // 坐标框与刻度
  ln((132, 1), (755, 1), stroke: st(ink, 0.75pt))
  ln((755, 1), (755, 560), stroke: st(ink, 0.75pt))
  ln((132, 560), (755, 560), stroke: st(ink, 0.75pt))
  ln((132, 1), (132, 560), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]),) {
    let px = X1(v)
    ln((px, 560), (px, 560 + 6), stroke: st(ink, 0.75pt))
    txt(px, 560 + 18, lab, size: 8.3pt)
  }
  for (v, lab) in ((1e-10, [$10^(-10)$]), (1e-09, [$10^(-9)$]), (1e-08, [$10^(-8)$]), (1e-07, [$10^(-7)$]), (1e-06, [$10^(-6)$]),) {
    let py = Y1(v)
    ln((132, py), (132 - 6, py), stroke: st(ink, 0.75pt))
    txt(132 - 10, py, lab, size: 8.3pt, anchor: "east")
  }
  let c1_1 = ((1, 2e-06), (10, 1e-07), (100, 8e-09), (1000, 1e-09), (5000, 2e-10))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt))
  let c1_2 = ((2, 5e-06), (20, 3e-07), (200, 2e-08), (1000, 3e-09), (4000, 6e-10))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dashed"))
  let c1_3 = ((1, 8e-06), (10, 6e-07), (100, 5e-08), (500, 8e-09))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dotted"))
  let c1_4 = ((8, 1.5e-06), (60, 1.5e-07), (300, 2e-08))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dash-dotted"))
  txt(480, 80, [P91, 600°C], size: 10.6pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 630, [时间，h], size: 9.7pt, fill: ink, anchor: "center")
  txt(30, 300, [蠕变速率，1/s], size: 9.7pt, fill: ink, anchor: "center", angle: -90deg)
})
