// ============================================================
// 图 5.17 Cu 480°C 蠕变速率—应力关系（稳态与非稳态比较）
// 原图：figures/fig5.17.png（886×742 px）
// 双对数坐标；模型与实验数据。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 742
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 742 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1, 8, 95, 855)
  let Y1(v) = lgmap(v, 1e-12, 3e-08, 650, 35)
  // 坐标框与刻度
  ln((95, 35), (855, 35), stroke: st(ink, 0.75pt))
  ln((855, 35), (855, 650), stroke: st(ink, 0.75pt))
  ln((95, 650), (855, 650), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 650), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [1]), (2, [2]), (3, [3]), (5, [5]), (7, [7]),) {
    let px = X1(v)
    ln((px, 650), (px, 650 + 6), stroke: st(ink, 0.75pt))
    txt(px, 650 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-12, [$10^(-12)$]), (1e-11, [$10^(-11)$]), (1e-10, [$10^(-10)$]), (1e-09, [$10^(-9)$]), (1e-08, [$10^(-8)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((1, 3e-09), (2, 5.04538e-09), (3, 6.83852e-09), (5, 1.00311e-08), (7, 1.29106e-08))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((1, 2e-09), (2, 3.24901e-09), (3, 4.31534e-09), (5, 6.17034e-09), (7, 7.80906e-09))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_3 = ((1, 1.2e-09), (2, 1.94941e-09), (3, 2.5892e-09), (5, 3.7022e-09), (7, 4.68543e-09))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  let c1_4 = ((1, 5e-10), (2, 7.32043e-10), (3, 9.14928e-10), (5, 1.21172e-09), (7, 1.45806e-09))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dotted"))
  let c1_5 = ((1, 1e-12), (2, 1.5e-12), (3, 2.5e-12), (5, 4.5e-12), (7, 8e-12))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt, dash: "dashed"))
  let c1_6 = ((1, 1.5e-12), (2, 2e-12), (3, 3e-12), (5, 6e-12), (7, 1e-11))
  pl(c1_6.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dotted"))
  for (qx, qy) in ((2.3, 1.5e-09), (3.4, 2.5e-09), (4, 4.5e-09), (4.6, 3.5e-09), (4.6, 4.5e-09), (4.8, 8e-09), (5, 1.2e-08), (5.1, 1.6e-08),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.2, col: rgb("#d62728"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((1, 5e-10), (2, 8e-10), (3, 1.2e-09), (5, 2e-09), (7, 3e-09),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.5, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((1, 1.2e-11), (2, 2e-11), (3, 3.5e-11), (5, 6.5e-11), (7, 1.1e-10),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.2, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  txt(230, 80, [Cu 480°C], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(470, 705, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [应变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 150, 390, 560, 620, (("line", rgb("#d62728"), [模型 177 h]), ("dot", rgb("#1f4e9c"), [模型 339 h]), ("dash", rgb("#b050a0"), [模型 500 h]), ("o", rgb("#d62728"), [McNee et al (2001)]), ("x", rgb("#111111"), [Nabarro-Herring]), ("dot", rgb("#111111"), [Coble]), ("dash", rgb("#d62728"), [稳态位错])), size: 8.1pt)
})
