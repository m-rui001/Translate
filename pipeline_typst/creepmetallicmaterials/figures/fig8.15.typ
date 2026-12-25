// ============================================================
// 图 8.15 CuOFP 75°C、175 MPa 蠕变速率—时间关系
// 原图：figures/fig8.15.png（886×676 px）
// 双对数坐标；实验与模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1000
#let H = 676
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 676 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.5, 2000, 175, 940)
  let Y1(v) = lgmap(v, 6e-09, 4e-06, 600, 35)
  // 坐标框与刻度
  ln((175, 35), (940, 35), stroke: st(ink, 0.75pt))
  ln((940, 35), (940, 600), stroke: st(ink, 0.75pt))
  ln((175, 600), (940, 600), stroke: st(ink, 0.75pt))
  ln((175, 35), (175, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-08, [$10^(-8)$]), (1e-07, [$10^(-7)$]), (1e-06, [$10^(-6)$]),) {
    let py = Y1(v)
    ln((175, py), (175 - 6, py), stroke: st(ink, 0.75pt))
    txt(175 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((1, 6e-07), (3, 3e-07), (10, 1.2e-07), (30, 5e-08), (100, 2e-08), (300, 1.5e-08), (600, 2e-08), (900, 5e-08), (1000, 1.4e-06))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt))
  for (qx, qy) in ((1, 2.5e-06), (2, 1.6e-06), (4, 1.3e-06), (8, 8e-07), (15, 4.5e-07), (30, 2.2e-07), (60, 4e-08), (100, 5e-08), (200, 2.5e-08), (300, 3e-08), (400, 1e-08), (600, 3e-08), (800, 4e-08), (900, 2e-08),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 3.1, col: rgb("#d62728"), fill: none, t: 1.30pt)
  }
  txt(380, 430, [Cu-OFP], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(380, 470, [75°C, 175MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(557, 655, [时间，h], size: 11.8pt, fill: ink, anchor: "center")
  txt(28, 310, [应变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 195, 485, 505, 575, (("dot", rgb("#d62728"), [实验]), ("line", rgb("#b050a0"), [模型]),), size: 9.2pt)
})
