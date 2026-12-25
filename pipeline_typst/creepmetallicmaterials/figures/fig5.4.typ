// ============================================================
// 图 5.4 316H 700°C 应变速率—应力关系
// 原图：figures/fig5.4.png（886×696 px）
// 双对数坐标；模型与实验数据比较。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 696
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 696 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 2, 200, 100, 860)
  let Y1(v) = lgmap(v, 1e-17, 0.0001, 640, 40)
  // 坐标框与刻度
  ln((100, 40), (860, 40), stroke: st(ink, 0.75pt))
  ln((860, 40), (860, 640), stroke: st(ink, 0.75pt))
  ln((100, 640), (860, 640), stroke: st(ink, 0.75pt))
  ln((100, 40), (100, 640), stroke: st(ink, 0.75pt))
  for (v, lab) in ((5, [5]), (10, [10]), (50, [50]), (100, [100]),) {
    let px = X1(v)
    ln((px, 640), (px, 640 + 6), stroke: st(ink, 0.75pt))
    txt(px, 640 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-15, [$10^(-15)$]), (1e-10, [$10^(-10)$]), (1e-05, [$10^(-5)$]),) {
    let py = Y1(v)
    ln((100, py), (100 - 6, py), stroke: st(ink, 0.75pt))
    txt(100 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((2.5, 2e-17), (5, 2e-15), (10, 1.5e-13), (50, 3e-09), (100, 1e-07), (200, 2e-06))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt))
  let c1_2 = ((50, 3e-09), (100, 8e-08), (150, 5e-07), (200, 2e-06))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dashed"))
  for (qx, qy) in ((60, 3e-09), (80, 2e-08), (100, 8e-08), (130, 5e-07), (160, 8e-07), (190, 1.5e-06),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((2.5, 1.5e-12), (3, 2e-12), (4, 3e-12), (5, 4e-12), (6, 5e-12), (7, 6e-12), (8, 7e-12), (9, 8e-12),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 6.8, col: rgb("#b050a0"), fill: none, t: 2.34pt)
  }
  txt(700, 430, [316H], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(690, 485, [700°C], size: 12.8pt, fill: ink, anchor: "center")
  txt(480, 688, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 300, [应变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 60, 490, 300, (("line", rgb("#111111"), [模型 sec. creep rate]), ("o", rgb("#d62728"), [实验 sec. creep rate]), ("x", rgb("#b050a0"), [实验 1000 h rate]), ("dash", rgb("#1f4e9c"), [模型 1000 h rate])), size: 8.3pt)
})
