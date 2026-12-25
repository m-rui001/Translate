// ============================================================
// 图 7.5 Cu-Co 合金 439°C 蠕变速率—应力关系
// 原图：figures/fig7.5.png（886×832 px）
// 双对数坐标；含 CuOF 对照。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 832
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 832 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 15, 150, 95, 860)
  let Y1(v) = lgmap(v, 1e-10, 3e-05, 760, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 760), stroke: st(ink, 0.75pt))
  ln((95, 760), (860, 760), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 760), stroke: st(ink, 0.75pt))
  for (v, lab) in ((20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100]), (140, [140]),) {
    let px = X1(v)
    ln((px, 760), (px, 760 + 6), stroke: st(ink, 0.75pt))
    txt(px, 760 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-09, [$10^(-9)$]), (1e-08, [$10^(-8)$]), (1e-07, [$10^(-7)$]), (1e-06, [$10^(-6)$]), (1e-05, [$10^(-5)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((30, 4.9295e-06), (40, 1.01193e-05), (60, 2.78855e-05))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((30, 1.70358e-06), (40, 4.03813e-06), (60, 1.36287e-05))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((30, 1.19971e-06), (40, 2.92675e-06), (60, 1.02865e-05), (80, 2.50945e-05))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((30, 2e-09), (45, 1e-08), (48, 4e-09), (60, 3e-08), (62, 5e-08), (80, 7e-07), (90, 1e-06), (100, 4e-06),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((30, 1.4e-09), (38, 1e-08), (45, 3e-08), (60, 1e-07), (80, 4e-07), (100, 1e-06), (110, 2e-06), (120, 3e-06),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.8, col: rgb("#1f4e9c"), fill: none, t: 2.73pt)
  }
  for (qx, qy) in ((25, 3e-09), (35, 6e-09), (45, 1e-08), (60, 3e-08), (80, 1e-07), (100, 2e-07), (120, 1e-06), (140, 2e-06),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.5, col: rgb("#b050a0"), fill: none, t: 2.73pt)
  }
  for (qx, qy) in ((20, 2e-07), (30, 1e-06), (42, 4e-06), (50, 7e-06), (60, 1e-05), (75, 2e-05),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 8.8, col: rgb("#111111"), fill: none, t: 2.86pt)
  }
  txt(160, 120, [439°C], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 815, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 370, [蠕变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 440, 410, 850, 720, (("o", rgb("#d62728"), [Cu0.88Co 实验]), ("line", rgb("#d62728"), [Cu0.88Co 模型]), ("x", rgb("#1f4e9c"), [Cu2.48Co 实验]), ("dot", rgb("#1f4e9c"), [Cu2.48Co 模型]), ("+", rgb("#b050a0"), [Cu4.04Co 实验]), ("dash", rgb("#b050a0"), [Cu4.04Co 模型]), ("*", rgb("#111111"), [CuOF 实验]), ("dash", rgb("#111111"), [CuOF 模型])), size: 7.8pt)
})
