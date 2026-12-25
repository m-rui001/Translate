// ============================================================
// 图 5.13 Cu 820°C 蠕变速率—应力关系（稳态与非稳态模型）
// 原图：figures/fig5.13.png（886×691 px）
// 双对数坐标；不同时间模型与 Burton & Greenwood 数据。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 691
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 691 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.05, 12, 95, 855)
  let Y1(v) = lgmap(v, 1e-08, 0.001, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (855, 35), stroke: st(ink, 0.75pt))
  ln((855, 35), (855, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (855, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.05, [0.05]), (0.1, [0.1]), (0.5, [0.5]), (1, [1]), (5, [5]), (10, [10]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-08, [$10^(-8)$]), (1e-07, [$10^(-7)$]), (1e-06, [$10^(-6)$]), (1e-05, [$10^(-5)$]), (0.0001, [$10^(-4)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0.05, 1e-07), (0.1, 1.5e-07), (0.5, 5e-07), (1, 1.2e-06), (3, 4e-06), (7, 3e-05), (12, 0.00012))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((0.05, 6e-08), (0.1, 9e-08), (0.5, 3e-07), (1, 7e-07), (3, 2.2e-06), (7, 1.4e-05), (12, 6e-05))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c1_3 = ((0.05, 4.5e-08), (0.1, 6.5e-08), (0.5, 2.2e-07), (1, 5e-07), (3, 1.6e-06), (7, 9e-06), (12, 4e-05))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  let c1_4 = ((0.05, 3.5e-08), (0.1, 5e-08), (0.5, 1.6e-07), (1, 3.8e-07), (3, 1.2e-06), (7, 6e-06), (12, 2.5e-05))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  let c1_5 = ((0.06, 4e-08), (0.2, 1e-07), (0.5, 3e-07), (1, 6e-07), (2, 1.5e-06), (5, 5e-06), (10, 2e-05))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dotted"))
  for (qx, qy) in ((0.07, 3e-07), (0.1, 1.5e-07), (0.15, 8e-08), (0.25, 5e-07), (0.35, 3e-07), (0.5, 6e-07), (0.8, 1e-06), (1, 4e-06), (1.5, 1e-05), (2, 3e-06), (3, 1e-05), (3.5, 5e-05), (5, 0.0002), (7, 0.0001),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.8, col: rgb("#111111"), fill: rgb("#111111"), t: 1.30pt)
  }
  txt(640, 460, [Cu 820°C], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(470, 655, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 300, [应变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 110, 50, 520, 330, (("line", rgb("#d62728"), [模型 0.2 h]), ("dot", rgb("#1f4e9c"), [模型 0.43 h]), ("dash", rgb("#b050a0"), [模型 0.67 h]), ("dash", rgb("#111111"), [模型 0.9 h]), ("of", rgb("#111111"), [Burton & Greenwood (1970)]), ("dot", rgb("#111111"), [稳态蠕变])), size: 7.9pt)
})
