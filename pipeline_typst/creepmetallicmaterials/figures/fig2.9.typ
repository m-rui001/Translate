// ============================================================
// 图 2.9 纯铝稳态蠕变速率随应力变化
// 原图：figures/fig2.9.png（886×744 px）
// 双对数坐标；空心圆/叉号为实验数据，同色线为模型预测。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 744
#let k = kit(W, H, wcm: 13.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 13.2cm, height: 744 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1.2, 40, 117, 885)
  let Y1(v) = lgmap(v, 1e-08, 0.002, 642, 0)
  // 坐标框与刻度
  ln((117, 0), (885, 0), stroke: st(ink, 0.75pt))
  ln((885, 0), (885, 642), stroke: st(ink, 0.75pt))
  ln((117, 642), (885, 642), stroke: st(ink, 0.75pt))
  ln((117, 0), (117, 642), stroke: st(ink, 0.75pt))
  for (v, lab) in ((2, [2]), (5, [5]), (10, [10]), (20, [20]),) {
    let px = X1(v)
    ln((px, 642), (px, 642 + 6), stroke: st(ink, 0.75pt))
    txt(px, 642 + 18, lab, size: 10.5pt)
  }
  for (v, lab) in ((1e-06, [$10^(-6)$]), (0.0001, [$10^(-4)$]),) {
    let py = Y1(v)
    ln((117, py), (117 - 6, py), stroke: st(ink, 0.75pt))
    txt(117 - 10, py, lab, size: 10.5pt, anchor: "east")
  }
  let c1_1 = ((5.5, 2.5e-07), (6, 1e-06), (7, 4e-06), (8, 1.5e-05), (10, 6e-05), (12, 0.00015), (16, 0.0004), (20, 0.001), (25, 0.0025))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt))
  let c1_2 = ((2.5, 2.5e-07), (3, 1.2e-06), (4, 5e-06), (5, 1.2e-05), (7, 0.0001), (10, 0.0004), (14, 0.001), (20, 0.003), (25, 0.006))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c1_3 = ((1.4, 2e-08), (2, 2e-07), (3, 2e-06), (4, 2e-05), (6, 0.0001), (8, 0.0005), (12, 0.002), (16, 0.006))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  for (qx, qy) in ((5.5, 2.5e-07), (6.5, 1e-06), (7, 3e-06), (8, 1.5e-05), (10, 6e-05), (12, 0.00015), (16, 0.0003), (20, 0.001),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.2, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((2.7, 3e-07), (3, 1.2e-06), (4, 4e-06), (5, 1e-05), (6.5, 8e-05), (8, 0.0001), (9, 0.00015), (10, 0.0003), (12, 0.0006), (14, 0.0009), (16, 0.0015), (20, 0.0025),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((1.5, 2e-08), (1.9, 1.2e-07), (2.5, 1.5e-06), (3, 4e-06), (3.5, 2e-05), (4.2, 3e-05), (5.5, 5e-05), (7, 0.0002), (8.5, 0.0009),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.2, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  txt(540, 60, [Al], size: 13.4pt, fill: ink, anchor: "center", weight: "bold")
  txt(500, 722, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [蠕变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 130, 18, 420, 390, (("o", rgb("#d62728"), [实验 204°C]), ("line", rgb("#d62728"), [模型 204°C]), ("x", rgb("#1f4e9c"), [实验 260°C]), ("dot", rgb("#1f4e9c"), [模型 260°C]), ("+", rgb("#b050a0"), [实验 371°C]), ("dash", rgb("#b050a0"), [模型 371°C])), size: 8.5pt)
})
