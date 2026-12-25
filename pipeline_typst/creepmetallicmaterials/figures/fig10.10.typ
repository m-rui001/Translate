// ============================================================
// 图 10.10 空化半径—应变关系（12CrMo 与 17Cr12NiNb）
// 原图：figures/fig10.10.png（1358×490 px）
// a 12CrMo（X20）；b 17Cr12NiNb（347）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 490
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 490 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.001, 0.2, 85, 495)
  let Y1(v) = lgmap(v, 0.03, 2, 420, 35)
  // 坐标框与刻度
  ln((85, 35), (495, 35), stroke: st(ink, 0.75pt))
  ln((495, 35), (495, 420), stroke: st(ink, 0.75pt))
  ln((85, 420), (495, 420), stroke: st(ink, 0.75pt))
  ln((85, 35), (85, 420), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.001, [0.001]), (0.005, [0.005]), (0.01, [0.01]), (0.05, [0.05]), (0.1, [0.1]),) {
    let px = X1(v)
    ln((px, 420), (px, 420 + 6), stroke: st(ink, 0.75pt))
    txt(px, 420 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.05, [0.05]), (0.1, [0.1]), (0.5, [0.5]), (1, [1]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0.001, 0.035), (0.003, 0.1), (0.01, 0.28), (0.03, 0.55), (0.1, 0.95), (0.18, 1.7))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt))
  for (qx, qy) in ((0.002, 0.095), (0.006, 0.14), (0.0075, 0.14), (0.008, 0.2), (0.01, 0.21), (0.02, 0.14), (0.02, 0.22), (0.025, 0.3), (0.025, 0.4), (0.03, 0.25), (0.03, 0.32), (0.04, 0.65), (0.045, 0.52), (0.08, 1.1), (0.1, 0.55),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 6.5, col: rgb("#d62728"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((0.012, 0.08), (0.018, 0.1), (0.022, 0.14), (0.025, 0.16), (0.03, 0.16), (0.032, 0.2), (0.035, 0.15), (0.04, 0.35), (0.05, 0.9),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 5.8, col: rgb("#1f4e9c"), fill: none, t: 2.08pt)
  }
  txt(300, 350, [12CrMo（X20）], size: 6.3pt, fill: ink, anchor: "center", weight: "bold")
  txt(290, 474, [应变], size: 7.1pt, fill: ink, anchor: "center")
  txt(260, 474, [a], size: 7.1pt, fill: ink, anchor: "center")
  txt(22, 220, [空洞半径，$mu$m], size: 7.1pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 130, 35, 400, 160, (("o", rgb("#d62728"), [600-650°C/80MPa]), ("x", rgb("#1f4e9c"), [90-155MPa/600°C]), ("line", rgb("#d62728"), [模型])), size: 4.6pt)
  let X2(v) = lgmap(v, 0.005, 0.4, 760, 1170)
  let Y2(v) = lgmap(v, 0.03, 2, 420, 35)
  // 坐标框与刻度
  ln((760, 35), (1170, 35), stroke: st(ink, 0.75pt))
  ln((1170, 35), (1170, 420), stroke: st(ink, 0.75pt))
  ln((760, 420), (1170, 420), stroke: st(ink, 0.75pt))
  ln((760, 35), (760, 420), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.005, [0.005]), (0.01, [0.01]), (0.05, [0.05]), (0.1, [0.1]),) {
    let px = X2(v)
    ln((px, 420), (px, 420 + 6), stroke: st(ink, 0.75pt))
    txt(px, 420 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.05, [0.05]), (0.1, [0.1]), (0.5, [0.5]), (1, [1]),) {
    let py = Y2(v)
    ln((760, py), (760 - 6, py), stroke: st(ink, 0.75pt))
    txt(760 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0.005, 0.043), (0.02, 0.1), (0.05, 0.24), (0.1, 0.42), (0.2, 0.72), (0.35, 1.6))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt))
  for (qx, qy) in ((0.065, 0.1), (0.07, 0.25), (0.08, 0.3), (0.085, 0.32), (0.09, 0.35), (0.095, 0.4), (0.1, 0.25), (0.105, 0.33), (0.11, 0.38), (0.12, 0.45), (0.125, 0.5), (0.13, 0.4), (0.14, 0.55), (0.16, 1), (0.18, 0.7), (0.3, 0.62),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 6.5, col: rgb("#d62728"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((0.006, 0.2), (0.01, 0.25), (0.02, 0.4), (0.025, 0.28), (0.03, 0.35), (0.035, 0.3), (0.04, 0.45), (0.05, 0.3), (0.055, 0.55), (0.065, 0.35), (0.07, 0.5), (0.075, 0.4), (0.08, 0.55), (0.1, 0.45), (0.11, 1),) {
    marker(X2(qx), Y2(qy), shape: "x", r: 5.8, col: rgb("#1f4e9c"), fill: none, t: 2.08pt)
  }
  txt(1030, 350, [17Cr12NiNb（347）], size: 6.3pt, fill: ink, anchor: "center", weight: "bold")
  txt(960, 474, [应变], size: 7.1pt, fill: ink, anchor: "center")
  txt(930, 474, [b], size: 7.1pt, fill: ink, anchor: "center")
  txt(695, 220, [空洞半径，$mu$m], size: 7.1pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 800, 35, 990, 130, (("o", rgb("#d62728"), [550°C]), ("x", rgb("#1f4e9c"), [650°C]), ("line", rgb("#d62728"), [模型])), size: 4.6pt)
})
