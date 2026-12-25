// ============================================================
// 图 5.6 纯铝 650°C 应变速率—应力关系
// 原图：figures/fig5.6.png（886×746 px）
// 双对数坐标；稳态模型与不同时间非稳态模型及实验数据。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 746
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 746 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.01, 1, 100, 860)
  let Y1(v) = lgmap(v, 1e-09, 0.0001, 690, 40)
  // 坐标框与刻度
  ln((100, 40), (860, 40), stroke: st(ink, 0.75pt))
  ln((860, 40), (860, 690), stroke: st(ink, 0.75pt))
  ln((100, 690), (860, 690), stroke: st(ink, 0.75pt))
  ln((100, 40), (100, 690), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.01, [$10^(-2)$]), (0.1, [$10^(-1)$]), (1, [$10^0$]),) {
    let px = X1(v)
    ln((px, 690), (px, 690 + 6), stroke: st(ink, 0.75pt))
    txt(px, 690 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-08, [$10^(-8)$]), (1e-06, [$10^(-6)$]), (0.0001, [$10^(-4)$]),) {
    let py = Y1(v)
    ln((100, py), (100 - 6, py), stroke: st(ink, 0.75pt))
    txt(100 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0.2, 4e-09), (0.5, 6.25e-08), (1, 5e-07))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((0.05, 5e-09), (0.1, 2e-08), (0.2, 8e-08), (0.5, 5e-07), (1, 2e-06))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c1_3 = ((0.05, 3e-09), (0.1, 1.2e-08), (0.2, 4.8e-08), (0.5, 3e-07), (1, 1.2e-06))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  let c1_4 = ((0.05, 1.5e-09), (0.1, 6e-09), (0.2, 2.4e-08), (0.5, 1.5e-07), (1, 6e-07))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  for (qx, qy) in ((0.012, 3e-08), (0.018, 1.2e-08), (0.022, 6e-09), (0.03, 8e-08), (0.04, 2e-08), (0.05, 5e-09), (0.06, 1.5e-08), (0.08, 5e-08), (0.1, 1.2e-07), (0.15, 8e-08), (0.2, 3e-07), (0.25, 5e-07),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0.015, 4e-09), (0.02, 1e-08), (0.03, 5e-08), (0.05, 2e-07), (0.08, 8e-07), (0.1, 2e-06), (0.15, 8e-06), (0.2, 2e-05), (0.3, 6e-05),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0.03, 3e-08), (0.05, 2e-07), (0.08, 8e-07), (0.12, 3e-06), (0.2, 8e-06), (0.3, 3e-05), (0.5, 8e-05),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.5, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0.025, 4e-09), (0.03, 1.5e-08), (0.04, 8e-08), (0.06, 2e-06), (0.1, 1e-05), (0.15, 2e-05),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 7.8, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0.12, 2e-06), (0.25, 8e-06), (0.4, 2.5e-05), (0.55, 6e-05), (0.8, 0.0001),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 7.8, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  txt(660, 85, [Al 650°C], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 738, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 350, [应变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 50, 500, 390, (("o", rgb("#d62728"), [Barrett et al. 1972]), ("x", rgb("#1f4e9c"), [Ginter et al. 2001]), ("+", rgb("#b050a0"), [Harper & Dorn 1957 (corr.)]), ("*", rgb("#111111"), [Kumar et al. 2009]), ("s", rgb("#1f4e9c"), [Mohamed & Ginter 1982]), ("line", rgb("#d62728"), [stationary 模型]), ("dot", rgb("#1f4e9c"), [模型 32 h]), ("dash", rgb("#b050a0"), [模型 355 h]), ("dash", rgb("#111111"), [模型 1000 h])), size: 7.1pt)
})
