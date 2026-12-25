// ============================================================
// 图 4.4 P91 钢 600°C 蠕变速率—应变曲线（半对数）
// 原图：figures/fig4.4.png（886×656 px）
// 纵轴对数；四条曲线对应四个应力。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 656
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.5cm, height: 656 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 0.25, 120, 850)
  let Y1(v) = lgmap(v, 1e-09, 0.0001, 545, 0)
  // 坐标框与刻度
  ln((120, 0), (850, 0), stroke: st(ink, 0.75pt))
  ln((850, 0), (850, 545), stroke: st(ink, 0.75pt))
  ln((120, 545), (850, 545), stroke: st(ink, 0.75pt))
  ln((120, 0), (120, 545), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.05, [0.05]), (0.1, [0.1]), (0.15, [0.15]), (0.2, [0.2]),) {
    let px = X1(v)
    ln((px, 545), (px, 545 + 6), stroke: st(ink, 0.75pt))
    txt(px, 545 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-08, [$10^(-8)$]), (1e-07, [$10^(-7)$]), (1e-06, [$10^(-6)$]), (1e-05, [$10^(-5)$]),) {
    let py = Y1(v)
    ln((120, py), (120 - 6, py), stroke: st(ink, 0.75pt))
    txt(120 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 8e-06), (0.02, 2e-06), (0.05, 5e-07), (0.1, 1e-07), (0.2, 2e-08))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt))
  let c1_2 = ((0, 4e-06), (0.02, 1e-06), (0.05, 3e-07), (0.1, 6e-08), (0.18, 1e-08))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dashed"))
  let c1_3 = ((0, 2e-06), (0.02, 5e-07), (0.05, 1.5e-07), (0.1, 3e-08))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dotted"))
  let c1_4 = ((0, 9e-07), (0.02, 2e-07), (0.05, 5e-08), (0.08, 1e-08))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dash-dotted"))
  txt(480, 80, [P91, 600°C], size: 12.7pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 610, [蠕变应变], size: 11.7pt, fill: ink, anchor: "center")
  txt(30, 290, [蠕变速率，1/s], size: 11.7pt, fill: ink, anchor: "center", angle: -90deg)
})
