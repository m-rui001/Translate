// ============================================================
// 图 6.6 Cu-OFP 75°C 二级蠕变速率与应力关系
// 原图：figures/fig6.6.png（886×695 px）
// 半对数坐标；OFP 与 OF 比较。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 695
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 695 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 135, 195, 95, 860)
  let Y1(v) = lgmap(v, 1e-11, 2e-05, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((140, [140]), (150, [150]), (160, [160]), (170, [170]), (180, [180]), (190, [190]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-10, [$10^(-10)$]), (1e-08, [$10^(-8)$]), (1e-06, [$10^(-6)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((155, 1e-11), (160, 6e-11), (165, 3e-10), (170, 2e-09), (175, 8e-09), (180, 5e-08), (185, 3e-07))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((140, 1e-10), (150, 1e-09), (160, 1e-08), (170, 1e-07), (180, 2e-06), (185, 6e-06))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dotted"))
  for (qx, qy) in ((150, 1.3e-10), (160, 7e-10), (170, 3.5e-09), (171, 1.5e-09), (172, 3e-09), (175, 5e-09), (176, 1.3e-08), (180, 1.5e-07), (183, 1.2e-07),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.5, col: rgb("#d62728"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((140, 3e-09), (151, 1.5e-09), (160, 4e-08), (170, 1.2e-06), (176, 5e-06),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.8, col: rgb("#1f4e9c"), fill: none, t: 3.12pt)
  }
  txt(470, 655, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 300, [稳态蠕变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 45, 500, 300, (("line", rgb("#d62728"), [75°C, 模型 OFP]), ("o", rgb("#d62728"), [75°C, 实验 OFP]), ("dot", rgb("#1f4e9c"), [75°C, 模型 OF]), ("x", rgb("#1f4e9c"), [75°C, 实验 OF])), size: 9.2pt)
})
