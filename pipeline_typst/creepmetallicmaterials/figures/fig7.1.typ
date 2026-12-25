// ============================================================
// 图 7.1 CuOF 蠕变速率—应力关系（四个温度）
// 原图：figures/fig7.1.png（886×778 px）
// 双对数坐标；实验与模型比较。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 778
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 778 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 3, 100, 95, 860)
  let Y1(v) = lgmap(v, 1e-08, 0.01, 710, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 710), stroke: st(ink, 0.75pt))
  ln((95, 710), (860, 710), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 710), stroke: st(ink, 0.75pt))
  for (v, lab) in ((5, [5]), (10, [10]), (20, [20]), (50, [50]), (100, [100]),) {
    let px = X1(v)
    ln((px, 710), (px, 710 + 6), stroke: st(ink, 0.75pt))
    txt(px, 710 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-06, [$10^(-6)$]), (0.0001, [$10^(-4)$]), (0.01, [$10^(-2)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((20, 1e-08), (30, 8e-08), (40, 5e-07), (50, 2e-06), (60, 7e-06), (70, 2e-05), (80, 6e-05), (90, 0.0002))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  for (qx, qy) in ((30, 2e-07), (36, 4e-07), (45, 6e-06), (48, 5e-07), (50, 8e-06), (60, 3e-06), (62, 2e-06), (80, 2e-05), (82, 4e-05), (90, 0.0001),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((32, 8e-07), (35, 1.5e-06), (38, 4e-06), (42, 1e-05), (50, 2e-05), (60, 8e-05), (80, 0.0002),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((20, 2e-06), (30, 1e-05), (40, 5e-05), (50, 0.0002), (60, 0.0005), (80, 0.001),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.8, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((4, 2e-07), (8, 5e-07), (12, 1e-06), (35, 5e-06), (42, 1e-05), (48, 2e-05), (50, 4e-05), (60, 7e-05), (80, 0.0003), (90, 0.0008), (98, 0.0003),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 8.5, col: rgb("#111111"), fill: none, t: 2.73pt)
  }
  txt(450, 230, [CuOF], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 765, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 350, [蠕变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 45, 520, 330, (("o", rgb("#d62728"), [400°C 实验]), ("line", rgb("#d62728"), [400°C 模型]), ("x", rgb("#1f4e9c"), [439°C 实验]), ("dot", rgb("#1f4e9c"), [439°C 模型]), ("+", rgb("#b050a0"), [450°C 实验]), ("dash", rgb("#b050a0"), [450°C 模型]), ("*", rgb("#111111"), [500°C 实验]), ("dash", rgb("#111111"), [500°C 模型])), size: 8.1pt)
})
