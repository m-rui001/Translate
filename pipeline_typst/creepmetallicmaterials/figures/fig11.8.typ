// ============================================================
// 图 11.8 1Cr0.5Mo 应变速率—应力关系
// 原图：figures/fig11.8.png（886×665 px）
// 双对数坐标；各温度实验与模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 665
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 665 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 40, 300, 95, 620)
  let Y1(v) = lgmap(v, 4e-10, 6e-07, 570, 35)
  // 坐标框与刻度
  ln((95, 35), (620, 35), stroke: st(ink, 0.75pt))
  ln((620, 35), (620, 570), stroke: st(ink, 0.75pt))
  ln((95, 570), (620, 570), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 570), stroke: st(ink, 0.75pt))
  for (v, lab) in ((50, [50]), (100, [100]), (200, [200]),) {
    let px = X1(v)
    ln((px, 570), (px, 570 + 6), stroke: st(ink, 0.75pt))
    txt(px, 570 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-09, [$10^(-9)$]), (1e-08, [$10^(-8)$]), (1e-07, [$10^(-7)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_3 = ((40, 2.70973e-08), (60, 1.03283e-07), (80, 2.66886e-07), (100, 5.5735e-07))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  let c1_4 = ((45, 1.36577e-09), (60, 3.42911e-09), (80, 8.60966e-09), (100, 1.75832e-08))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((130, 1.4e-09), (150, 2e-09), (170, 3.5e-09), (200, 6e-09), (230, 5e-09), (260, 8e-09),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.2, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((65, 2.5e-09), (75, 5e-09), (90, 1.2e-08), (110, 2.5e-08), (130, 6e-08), (150, 1.2e-07), (170, 2.2e-07), (200, 4e-07),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.5, col: rgb("#1f4e9c"), fill: none, t: 2.47pt)
  }
  for (qx, qy) in ((40, 2.2e-09), (55, 4e-09), (65, 8e-09), (80, 1.8e-08), (95, 3.5e-08), (110, 6e-08), (125, 1.4e-07),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.2, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((42, 2.5e-09), (48, 4e-09), (55, 5e-09), (62, 8e-09), (70, 1.2e-08),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 7.5, col: rgb("#111111"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((100, 2.3e-09), (100, 4.5e-09),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 7.1, col: rgb("#1f4e9c"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((100, 1.2e-08),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.34pt)
  }
  txt(170, 95, [1Cr0.5Mo], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(360, 624, [应力，MPa], size: 11.2pt, fill: ink, anchor: "center")
  txt(22, 300, [应变速率，1/s], size: 11.2pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 630, 35, 875, 400, (("o", rgb("#d62728"), [500°C 拟合]), ("line", rgb("#d62728"), [500°C 模型]), ("x", rgb("#1f4e9c"), [550°C 拟合]), ("dot", rgb("#1f4e9c"), [550°C 模型]), ("+", rgb("#b050a0"), [600°C 拟合]), ("dash", rgb("#b050a0"), [600°C 模型]), ("d", rgb("#111111"), [650°C 拟合]), ("dash", rgb("#111111"), [650°C 模型]), ("s", rgb("#1f4e9c"), [560°C 实验]), ("d", rgb("#1f4e9c"), [600°C 实验])), size: 7.1pt)
})
