// ============================================================
// 图 10.3 Cu 空化数—应力关系
// 原图：figures/fig10.3.png（886×704 px）
// 试验与模型；10.5 h 和 17.5 h 两组。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 704
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 704 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 75, 115, 95, 860)
  let Y1(v) = lgmap(v, 0.12, 3, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((80, [80]), (90, [90]), (100, [100]), (110, [110]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.2, [0.2]), (0.5, [0.5]), (1, [1]), (2, [2]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((80, 0.125), (90, 0.17), (100, 0.22), (110, 0.3), (115, 0.34))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((80, 0.18), (90, 0.24), (100, 0.31), (110, 0.42), (115, 0.48))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dotted"))
  for (qx, qy) in ((84.5, 0.36), (91, 0.48), (97.5, 0.7), (102.5, 1.05), (105, 0.9), (107.5, 1.2), (110, 0.9), (112.5, 2.4),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.2, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((84, 0.95), (90.5, 0.75), (98, 1), (104, 1.5), (107.5, 2.1), (110, 2.2),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.8, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  txt(330, 90, [Cu], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 665, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [空洞数，1/$mu$m²], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 110, 40, 380, 240, (("o", rgb("#d62728"), [实验 10.5 h]), ("line", rgb("#d62728"), [模型 10.5 h]), ("x", rgb("#1f4e9c"), [实验 17.5 h]), ("dot", rgb("#1f4e9c"), [模型 17.5 h])), size: 8.8pt)
})
