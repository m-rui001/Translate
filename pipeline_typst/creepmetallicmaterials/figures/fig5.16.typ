// ============================================================
// 图 5.16 Cu 480°C 蠕变速率—应力关系
// 原图：figures/fig5.16.png（886×659 px）
// 双对数坐标；McNee 等实验数据与模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 659
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 659 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1, 8, 95, 855)
  let Y1(v) = lgmap(v, 8e-10, 3e-08, 570, 35)
  // 坐标框与刻度
  ln((95, 35), (855, 35), stroke: st(ink, 0.75pt))
  ln((855, 35), (855, 570), stroke: st(ink, 0.75pt))
  ln((95, 570), (855, 570), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 570), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [1]), (2, [2]), (3, [3]), (4, [4]), (5, [5]), (7, [7]),) {
    let px = X1(v)
    ln((px, 570), (px, 570 + 6), stroke: st(ink, 0.75pt))
    txt(px, 570 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-09, [$10^(-9)$]), (1e-08, [$10^(-8)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((1, 3e-09), (2, 5.04538e-09), (3, 6.83852e-09), (4, 8.48528e-09), (5, 1.00311e-08), (7, 1.29106e-08))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((1, 2e-09), (2, 3.24901e-09), (3, 4.31534e-09), (4, 5.27803e-09), (5, 6.17034e-09), (7, 7.80906e-09))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_3 = ((1, 1.2e-09), (2, 1.94941e-09), (3, 2.5892e-09), (4, 3.16682e-09), (5, 3.7022e-09), (7, 4.68543e-09))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  for (qx, qy) in ((4.3, 1.5e-09), (4.6, 1.1e-09), (4.8, 3e-09), (5.2, 1.5e-08), (5.2, 5e-09), (6.5, 1e-08), (7, 9e-09),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.5, col: rgb("#555555"), fill: none, t: 2.60pt)
  }
  txt(650, 430, [Cu 480°C], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(470, 625, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 290, [应变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 55, 420, 240, (("line", rgb("#d62728"), [模型 177 h]), ("dot", rgb("#1f4e9c"), [模型 339 h]), ("dash", rgb("#b050a0"), [模型 500 h]), ("o", rgb("#555555"), [McNee et al (2001)])), size: 8.6pt)
})
