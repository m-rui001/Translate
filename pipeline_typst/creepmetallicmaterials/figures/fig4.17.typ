// ============================================================
// 图 4.17 12CrMoV 钢实验与模型最小蠕变速率比较
// 原图：figures/fig4.17.png（886×687 px）
// 双对数坐标；红色空心圆为数据点，黑线为 1:1 线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 687
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.5cm, height: 687 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1e-10, 2e-08, 132, 860)
  let Y1(v) = lgmap(v, 1e-10, 2e-08, 560, 0)
  // 坐标框与刻度
  ln((132, 0), (860, 0), stroke: st(ink, 0.75pt))
  ln((860, 0), (860, 560), stroke: st(ink, 0.75pt))
  ln((132, 560), (860, 560), stroke: st(ink, 0.75pt))
  ln((132, 0), (132, 560), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1e-10, [$10^(-10)$]), (1e-09, [$10^(-9)$]), (1e-08, [$10^(-8)$]),) {
    let px = X1(v)
    ln((px, 560), (px, 560 + 6), stroke: st(ink, 0.75pt))
    txt(px, 560 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-10, [$10^(-10)$]), (1e-09, [$10^(-9)$]), (1e-08, [$10^(-8)$]),) {
    let py = Y1(v)
    ln((132, py), (132 - 6, py), stroke: st(ink, 0.75pt))
    txt(132 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((1.1e-10, 1e-10), (2e-08, 1.1e-08))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.7pt))
  for (qx, qy) in ((3e-10, 1.8e-10), (5.5e-10, 3.2e-10), (8e-10, 5e-10), (9.2e-10, 6.8e-10), (9.5e-10, 4.6e-10), (2.5e-09, 1.3e-09), (2.6e-09, 3e-09), (4.8e-09, 3.8e-09), (5.8e-09, 8e-09), (1e-08, 9.2e-09), (1.8e-08, 9.5e-09),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.3, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  txt(420, 80, [12CrMoV], size: 14.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(490, 650, [蠕变应变速率（实验），1/s], size: 12.7pt, fill: ink, anchor: "center")
  txt(32, 280, [蠕变应变速率（模型），1/s], size: 12.7pt, fill: ink, anchor: "center", angle: -90deg)
})
