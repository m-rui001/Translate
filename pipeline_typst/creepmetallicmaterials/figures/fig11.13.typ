// ============================================================
// 图 11.13 空穴数量密度—蠕变应变关系
// 原图：figures/fig11.13.png（886×620 px）
// 模型与实验；560°C 和 600°C。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 620
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 620 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 0.05, 95, 860)
  let Y1(v) = lmap(v, 0, 600, 540, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 540), stroke: st(ink, 0.75pt))
  ln((95, 540), (860, 540), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 540), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.005, [0.005]), (0.01, [0.01]), (0.015, [0.015]), (0.02, [0.02]), (0.025, [0.025]), (0.03, [0.03]), (0.035, [0.035]), (0.04, [0.04]), (0.045, [0.045]), (0.05, [0.05]),) {
    let px = X1(v)
    ln((px, 540), (px, 540 + 6), stroke: st(ink, 0.75pt))
    txt(px, 540 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0, [0]), (100, [100]), (200, [200]), (300, [300]), (400, [400]), (500, [500]), (600, [600]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (0.05, 350))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 2.0pt))
  let c1_2 = ((0, 0), (0.05, 185))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 2.0pt, dash: "dotted"))
  for (qx, qy) in ((0.05, 240), (0.05, 280), (0.05, 295), (0.05, 310), (0.05, 400), (0.05, 455), (0.05, 525), (0.05, 535),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.5, col: rgb("#d62728"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((0.05, 70), (0.05, 85), (0.05, 110), (0.05, 135), (0.05, 90), (0.05, 105), (0.05, 115), (0.05, 125), (0.05, 225), (0.05, 235), (0.05, 255),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  txt(610, 110, [蠕变], size: 15.0pt, fill: ink, anchor: "center", weight: "bold")
  txt(610, 160, [1Cr0.5Mo], size: 15.0pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 596, [蠕变应变], size: 12.3pt, fill: ink, anchor: "center")
  txt(30, 280, [空洞数，1/mm²], size: 12.3pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 110, 45, 380, 200, (("line", rgb("#d62728"), [模型 560°C]), ("o", rgb("#d62728"), [实验 560°C]), ("dot", rgb("#1f4e9c"), [模型 600°C]), ("x", rgb("#1f4e9c"), [实验 600°C])), size: 8.8pt)
})
