// ============================================================
// 图 8.2 AlZn 合金蠕变曲线与应变速率
// 原图：figures/fig8.2.png（1358×576 px）
// a 蠕变应变—时间；b 蠕变应变速率—应变（双对数）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 576
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 576 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 6, 95, 610)
  let Y1(v) = lmap(v, 0, 0.27, 480, 45)
  // 坐标框与刻度
  ln((95, 45), (610, 45), stroke: st(ink, 0.75pt))
  ln((610, 45), (610, 480), stroke: st(ink, 0.75pt))
  ln((95, 480), (610, 480), stroke: st(ink, 0.75pt))
  ln((95, 45), (95, 480), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (2, [2]), (4, [4]), (6, [6]),) {
    let px = X1(v)
    ln((px, 480), (px, 480 + 6), stroke: st(ink, 0.75pt))
    txt(px, 480 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.05, [0.05]), (0.1, [0.1]), (0.15, [0.15]), (0.2, [0.2]), (0.25, [0.25]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0.04, 0.1), (0.1, 0.11), (0.2, 0.1332), (0.4, 0.1633), (0.7, 0.195), (1, 0.2203), (1.5, 0.2556))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dashed"))
  txt(180, 80, [AlZn], size: 9.4pt, fill: ink, anchor: "center")
  txt(350, 536, [时间，h], size: 8.3pt, fill: ink, anchor: "center")
  txt(28, 260, [蠕变应变], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(350, 550, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 410, 35, 600, 100, (("dash", rgb("#d62728"), [模型]),), size: 6.8pt)
  let X2(v) = lgmap(v, 0.0001, 0.4, 760, 1330)
  let Y2(v) = lgmap(v, 1e-06, 0.001, 480, 45)
  // 坐标框与刻度
  ln((760, 45), (1330, 45), stroke: st(ink, 0.75pt))
  ln((1330, 45), (1330, 480), stroke: st(ink, 0.75pt))
  ln((760, 480), (1330, 480), stroke: st(ink, 0.75pt))
  ln((760, 45), (760, 480), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.0001, [$10^(-4)$]), (0.001, [$10^(-3)$]), (0.01, [$10^(-2)$]), (0.1, [$10^(-1)$]),) {
    let px = X2(v)
    ln((px, 480), (px, 480 + 6), stroke: st(ink, 0.75pt))
    txt(px, 480 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((1e-05, [$10^(-5)$]), (0.0001, [$10^(-4)$]),) {
    let py = Y2(v)
    ln((760, py), (760 - 6, py), stroke: st(ink, 0.75pt))
    txt(760 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0.0001, 0.0004), (0.0003, 0.000399995), (0.001, 0.00039982), (0.003, 0.000395233), (0.01, 0.000292817), (0.02, 0.000148816), (0.04, 6.11292e-05), (0.08, 2.41272e-05), (0.15, 1.03342e-05), (0.25, 5.18595e-06))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dashed"))
  for (qx, qy) in ((0.0002, 0.0002), (0.0003, 0.00025), (0.0004, 0.00025), (0.001, 0.0004), (0.002, 0.0003), (0.005, 0.0002), (0.008, 0.00012), (0.01, 8e-05), (0.02, 6e-05), (0.03, 4e-05), (0.05, 3e-05), (0.08, 2e-05), (0.1, 1e-05), (0.2, 6e-06),) {
    marker(X2(qx), Y2(qy), shape: "+", r: 7.1, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  txt(940, 80, [AlZn], size: 9.4pt, fill: ink, anchor: "center")
  txt(1040, 536, [蠕变应变], size: 8.3pt, fill: ink, anchor: "center")
  txt(700, 260, [蠕变应变 rate, 1/s], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1040, 550, [b], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 1130, 35, 1320, 120, (("+", rgb("#1f4e9c"), [实验]), ("dash", rgb("#d62728"), [模型]),), size: 6.1pt)
})
