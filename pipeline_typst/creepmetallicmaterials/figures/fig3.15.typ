// ============================================================
// 图 3.15 Cu-OFP 动态回复参数与饱和应力随温度变化
// 原图：figures/fig3.15.png（1358×572 px）
// 左面板动态回复参数；右面板饱和应力除以剪切模量。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 572
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.0cm, height: 572 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 20, 180, 78, 669)
  let Y1(v) = lmap(v, 12.5, 16.8, 472, 33)
  // 坐标框与刻度
  ln((78, 33), (669, 33), stroke: st(ink, 0.75pt))
  ln((669, 33), (669, 472), stroke: st(ink, 0.75pt))
  ln((78, 472), (669, 472), stroke: st(ink, 0.75pt))
  ln((78, 33), (78, 472), stroke: st(ink, 0.75pt))
  for (v, lab) in ((50, [50]), (100, [100]), (150, [150]),) {
    let px = X1(v)
    ln((px, 472), (px, 472 + 6), stroke: st(ink, 0.75pt))
    txt(px, 472 + 18, lab, size: 7.3pt)
  }
  for (v, lab) in ((13, [13]), (14, [14]), (15, [15]), (16, [16]),) {
    let py = Y1(v)
    ln((78, py), (78 - 6, py), stroke: st(ink, 0.75pt))
    txt(78 - 10, py, lab, size: 7.3pt, anchor: "east")
  }
  for (qx, qy) in ((25, 13.2), (75, 14.18), (125, 15.36), (175, 15.68),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.2, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((25, 13.18), (75, 14.17), (125, 15.35), (175, 15.66),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((25, 13.16), (75, 14.15), (125, 15.34), (175, 15.65),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 9.5, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((25, 12.9), (75, 14.16), (125, 15.35), (175, 15.9),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 8.5, col: rgb("#111111"), fill: none, t: 3.12pt)
  }
  txt(140, 85, [CuOFP], size: 10.1pt, fill: ink, anchor: "center", weight: "bold")
  txt(370, 530, [温度，°C], size: 8.9pt, fill: ink, anchor: "center")
  txt(28, 250, [$omega$], size: 9.7pt, fill: ink, anchor: "center", angle: -90deg)
  txt(373.5, 554, [a)], size: 8.5pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 435, 290, 656, 462, (("o", rgb("#d62728"), [1e-07 1/s]), ("x", rgb("#1f4e9c"), [1e-06 1/s]), ("+", rgb("#b050a0"), [1e-05 1/s]), ("d", rgb("#111111"), [0.0001 1/s])), size: 6.5pt)
  let X2(v) = lmap(v, 20, 180, 789, 1357)
  let Y2(v) = lmap(v, 1.1e-07, 1.5e-07, 472, 33)
  // 坐标框与刻度
  ln((789, 33), (1357, 33), stroke: st(ink, 0.75pt))
  ln((1357, 33), (1357, 472), stroke: st(ink, 0.75pt))
  ln((789, 472), (1357, 472), stroke: st(ink, 0.75pt))
  ln((789, 33), (789, 472), stroke: st(ink, 0.75pt))
  for (v, lab) in ((50, [50]), (100, [100]), (150, [150]),) {
    let px = X2(v)
    ln((px, 472), (px, 472 + 6), stroke: st(ink, 0.75pt))
    txt(px, 472 + 18, lab, size: 7.3pt)
  }
  for (v, lab) in ((1.1e-07, [1.1]), (1.2e-07, [1.2]), (1.3e-07, [1.3]), (1.4e-07, [1.4]), (1.5e-07, [1.5]),) {
    let py = Y2(v)
    ln((789, py), (789 - 6, py), stroke: st(ink, 0.75pt))
    txt(789 - 10, py, lab, size: 7.3pt, anchor: "east")
  }
  for (qx, qy) in ((25, 1.33e-07), (75, 1.26e-07), (125, 1.22e-07), (175, 1.15e-07),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 9.2, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((25, 1.4e-07), (75, 1.26e-07), (125, 1.27e-07), (175, 1.26e-07),) {
    marker(X2(qx), Y2(qy), shape: "x", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((25, 1.385e-07), (75, 1.33e-07), (125, 1.265e-07), (175, 1.245e-07),) {
    marker(X2(qx), Y2(qy), shape: "+", r: 9.5, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((25, 1.43e-07), (75, 1.4e-07), (125, 1.26e-07), (175, 1.295e-07),) {
    marker(X2(qx), Y2(qy), shape: "d", r: 8.5, col: rgb("#111111"), fill: none, t: 3.12pt)
  }
  txt(1190, 75, [CuOFP], size: 10.1pt, fill: ink, anchor: "center", weight: "bold")
  txt(1080, 530, [温度，°C], size: 8.9pt, fill: ink, anchor: "center")
  txt(735, 250, [饱和应力\/G], size: 8.9pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1310, 25, [$times 10^(-7)$], size: 8.1pt, fill: ink, anchor: "center")
  txt(1073, 554, [b)], size: 8.5pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 830, 290, 1042, 462, (("o", rgb("#d62728"), [1e-07 1/s]), ("x", rgb("#1f4e9c"), [1e-06 1/s]), ("+", rgb("#b050a0"), [1e-05 1/s]), ("d", rgb("#111111"), [0.0001 1/s])), size: 6.5pt)
})
