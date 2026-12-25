// ============================================================
// 图 7.8 Cu0.88Co 439°C 不同状态蠕变速率—应力关系
// 原图：figures/fig7.8.png（886×685 px）
// 双对数坐标；欠时效、时效、过时效。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 685
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 685 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 20, 120, 95, 860)
  let Y1(v) = lgmap(v, 1e-10, 0.001, 610, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 610), stroke: st(ink, 0.75pt))
  ln((95, 610), (860, 610), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 610), stroke: st(ink, 0.75pt))
  for (v, lab) in ((20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100]), (120, [120]),) {
    let px = X1(v)
    ln((px, 610), (px, 610 + 6), stroke: st(ink, 0.75pt))
    txt(px, 610 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-08, [$10^(-8)$]), (1e-06, [$10^(-6)$]), (0.0001, [$10^(-4)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((20, 2e-10), (40, 1e-08), (60, 3e-07), (80, 4e-06), (100, 4e-05), (115, 0.0002))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt))
  let c1_2 = ((40, 4e-09), (60, 1e-07), (80, 1e-06), (100, 8e-06), (120, 4e-05))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((20, 2e-10), (40, 1.5e-09), (60, 3e-08), (80, 3e-07), (100, 2e-06), (120, 1e-05))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((20, 1.5e-09), (30, 1e-08), (42, 2e-08), (45, 3e-08), (45, 1e-08), (60, 2e-08), (80, 2e-06), (82, 4e-06), (92, 2e-05), (92, 1e-05),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((30, 2e-09), (42, 6e-09), (45, 1.4e-08), (60, 2e-08), (80, 3e-07), (92, 3e-06), (100, 5e-06),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.8, col: rgb("#1f4e9c"), fill: none, t: 2.73pt)
  }
  for (qx, qy) in ((30, 2e-09), (42, 5e-09), (45, 1e-08), (60, 1.5e-08), (78, 1e-07), (80, 3e-07),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.5, col: rgb("#b050a0"), fill: none, t: 2.73pt)
  }
  txt(640, 560, [439°C], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(490, 665, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 300, [蠕变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 45, 500, 290, (("o", rgb("#d62728"), [under时效态 实验]), ("line", rgb("#d62728"), [under时效态 模型]), ("x", rgb("#1f4e9c"), [时效态 实验]), ("dot", rgb("#1f4e9c"), [时效态 模型]), ("+", rgb("#b050a0"), [over时效态 实验]), ("dash", rgb("#b050a0"), [over时效态 模型])), size: 8.3pt)
})
