// ============================================================
// 图 10.5 单位晶界面积空化数—蠕变应变关系
// 原图：figures/fig10.5.png（886×703 px）
// 双对数坐标；多种材料与模型。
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
  let X1(v) = lmap(v, 0.5, 16, 95, 860)
  let Y1(v) = lmap(v, 0.0002, 0.3, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((2, [2]), (4, [4]), (6, [6]), (8, [8]), (10, [10]), (12, [12]), (14, [14]), (16, [16]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.001, [$10^(-3)$]), (0.01, [$10^(-2)$]), (0.1, [$10^(-1)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0.5, 0.0004), (1, 0.002), (2, 0.006), (4, 0.015), (6, 0.025), (8, 0.035), (10, 0.045), (12, 0.055), (14, 0.065), (16, 0.075))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#20a0a0"), 1.6pt))
  let c1_2 = ((0.5, 0.0003), (1, 0.0012), (2, 0.004), (4, 0.013), (6, 0.022), (8, 0.03), (10, 0.038))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dotted"))
  let c1_3 = ((0.5, 0.00025), (1, 0.001), (2, 0.004), (4, 0.012), (6, 0.018))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt, dash: "dashed"))
  let c1_4 = ((0.5, 0.0004), (1, 0.002), (2, 0.008), (4, 0.025), (6, 0.04), (8, 0.06), (10, 0.075), (12, 0.085), (14, 0.1), (16, 0.11))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dashed"))
  for (qx, qy) in ((1, 0.011), (1.5, 0.01), (2, 0.045), (1, 0.02), (2.5, 0.02), (3, 0.06), (4, 0.1), (5, 0.1), (6, 0.1), (6.5, 0.09), (7.5, 0.09), (8, 0.12), (9, 0.12), (10, 0.1), (12, 0.11),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.1, col: rgb("#20a0a0"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((1, 0.01), (1.2, 0.01), (2, 0.02), (3, 0.04), (4, 0.03), (6, 0.1), (8, 0.11), (10, 0.11),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 6.8, col: rgb("#20a0a0"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((2, 0.03), (4, 0.04), (6, 0.08), (8, 0.1), (10, 0.12), (12, 0.11), (15, 0.13),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 7.5, col: rgb("#20a0a0"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((2.5, 0.02), (3, 0.03), (5, 0.04), (7, 0.02), (9, 0.015), (2.5, 0.005),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 7.5, col: rgb("#d62728"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((3, 0.004), (5, 0.004), (5.5, 0.01), (6.5, 0.006), (0.5, 0.015), (2.5, 0.006), (4, 0.005), (6.5, 0.008), (2.5, 0.01), (4.2, 0.012), (6, 0.009),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 6.5, col: rgb("#111111"), fill: none, t: 2.08pt)
  }
  for (qx, qy) in ((1.6, 0.008), (2, 0.012), (4, 0.015), (12.5, 0.1), (13, 0.15), (2.5, 0.01),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.34pt)
  }
  txt(480, 665, [蠕变应变，%], size: 11.8pt, fill: ink, anchor: "center")
  txt(24, 320, [单位晶界面积空洞数，1/$mu$m²], size: 11.2pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 390, 330, 850, 590, (("o", rgb("#20a0a0"), [304 Laha 2010 750°C]), ("x", rgb("#20a0a0"), [304Nb Laha 2010 750°C]), ("+", rgb("#20a0a0"), [304Ti Laha 2010 750°C]), ("*", rgb("#d62728"), [347 Needham 550°C]), ("s", rgb("#111111"), [347 Needham 650°C]), ("d", rgb("#1f4e9c"), [TP304 Hong 727°C]), ("line", rgb("#20a0a0"), [模型 TP304XX Laha]), ("dot", rgb("#d62728"), [模型 347 Needham 550°C]), ("dash", rgb("#111111"), [模型 347 Needham 650°C]), ("dash", rgb("#1f4e9c"), [模型 TP304 Hong 727°C])), size: 7.1pt)
})
