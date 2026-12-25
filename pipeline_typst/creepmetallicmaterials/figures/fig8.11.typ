// ============================================================
// 图 8.11 CuOFP 12% 冷加工 75°C、192 MPa 蠕变速率—时间关系
// 原图：figures/fig8.11.png（887×676 px）
// 双对数坐标；实验与模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 887
#let H = 676
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 676 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.05, 30000, 95, 860)
  let Y1(v) = lgmap(v, 8e-10, 4e-05, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.1, [$10^(-1)$]), (1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-09, [$10^(-9)$]), (1e-08, [$10^(-8)$]), (1e-07, [$10^(-7)$]), (1e-06, [$10^(-6)$]), (1e-05, [$10^(-5)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0.05, 4e-05), (0.2, 1e-05), (1, 3e-06), (10, 7e-07), (100, 1.4e-07), (1000, 2.4e-08), (3000, 1.4e-08), (10000, 1.35e-08), (20000, 1.5e-08), (30000, 2.2e-08))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt))
  for (qx, qy) in ((1, 2e-07), (2, 1.7e-07), (5, 7e-08), (10, 6e-08), (20, 4e-08), (50, 2.8e-08), (100, 2.5e-08), (150, 2.5e-08), (200, 2.6e-08), (400, 1.5e-08), (1000, 8e-09), (2000, 7e-09), (3000, 6e-09), (5000, 2.8e-08), (10000, 1e-08), (20000, 6e-08), (30000, 5e-08),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 3.1, col: rgb("#d62728"), fill: none, t: 1.30pt)
  }
  txt(520, 190, [12% CW, 75°C, 192MPa], size: 10.7pt, fill: ink, anchor: "center")
  txt(480, 655, [时间，h], size: 11.7pt, fill: ink, anchor: "center")
  txt(30, 310, [蠕变速率，1/s], size: 11.7pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 590, 35, 855, 150, (("dot", rgb("#d62728"), [实验]), ("line", rgb("#b050a0"), [模型]),), size: 9.2pt)
})
