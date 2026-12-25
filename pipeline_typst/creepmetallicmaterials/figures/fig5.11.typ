// ============================================================
// 图 5.11 Cu-OFP 600°C、1.5 MPa 蠕变速率—时间关系
// 原图：figures/fig5.11.png（886×703 px）
// 双对数坐标；实验与模型比较。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 703
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 703 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 100, 30000, 95, 855)
  let Y1(v) = lgmap(v, 5e-11, 1e-09, 630, 35)
  // 坐标框与刻度
  ln((95, 35), (855, 35), stroke: st(ink, 0.75pt))
  ln((855, 35), (855, 630), stroke: st(ink, 0.75pt))
  ln((95, 630), (855, 630), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 630), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]),) {
    let px = X1(v)
    ln((px, 630), (px, 630 + 6), stroke: st(ink, 0.75pt))
    txt(px, 630 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-10, [$10^(-10)$]), (1e-09, [$10^(-9)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((100, 6e-10), (300, 4.08469e-10), (1000, 2.6801e-10), (3000, 1.82456e-10), (10000, 1.19716e-10), (30000, 8.15002e-11))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dotted"))
  let c1_2 = ((100, 5.5e-10), (300, 3.82748e-10), (1000, 2.57254e-10), (3000, 1.79025e-10), (10000, 1.20327e-10), (30000, 8.37361e-11))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt))
  txt(430, 120, [CuOFP], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(430, 175, [600°C 1.5 MPa], size: 11.2pt, fill: ink, anchor: "center")
  txt(470, 685, [时间，h], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [应变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 560, 50, 850, 160, (("dot", rgb("#d62728"), [实验]), ("line", rgb("#1f4e9c"), [模型])), size: 9.2pt)
})
