// ============================================================
// 图 5.10 Cu-OFP 600°C 蠕变速率—应力关系
// 原图：figures/fig5.10.png（886×671 px）
// 双对数坐标；含 Cu-OF 与纯 Cu 模型值。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 671
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 671 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.6, 5.5, 95, 855)
  let Y1(v) = lgmap(v, 1e-11, 1e-08, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (855, 35), stroke: st(ink, 0.75pt))
  ln((855, 35), (855, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (855, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [1]), (2, [2]), (3, [3]), (4, [4]), (5, [5]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-11, [$10^(-11)$]), (1e-10, [$10^(-10)$]), (1e-09, [$10^(-9)$]), (1e-08, [$10^(-8)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((1, 3e-11), (2, 6e-10), (3, 2e-09), (5, 6e-09))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dashed"))
  let c1_2 = ((0.6, 7e-11), (1, 1.2e-10), (2, 4e-10), (5, 2e-09))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dotted"))
  let c1_3 = ((0.6, 2.5e-11), (1, 4e-11), (2, 7e-11), (5, 1.3e-10))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_4 = ((0.6, 3.5e-10), (1, 5e-10), (2, 8e-10), (5, 2.2e-09))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dashed"))
  for (qx, qy) in ((0.8, 1.8e-11), (1, 3e-11), (1.5, 6e-11), (2, 1.3e-10),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((1, 4e-11), (2, 7e-11), (4, 1.1e-10), (5, 1.3e-10),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 9.5, col: rgb("#1f4e9c"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((0.6, 3.5e-10), (1, 5e-10), (2, 8e-10), (4, 1.6e-09), (5, 2.2e-09),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.8, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  txt(540, 110, [600°C], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(470, 655, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 300, [应变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 110, 50, 470, 300, (("o", rgb("#d62728"), [Cu-OFP 实验]), ("dash", rgb("#d62728"), [Cu-OFP 模型]), ("dot", rgb("#b050a0"), [Cu-OF 模型]), ("dot", rgb("#1f4e9c"), [Nabarro-Herring]), ("x", rgb("#1f4e9c"), [Coble])), size: 8.3pt)
})
