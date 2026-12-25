// ============================================================
// 图 8.4 AlZn 位错间距随应变变化
// 原图：figures/fig8.4.png（886×674 px）
// 模型与实验。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 674
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 674 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 0.4, 95, 860)
  let Y1(v) = lmap(v, 10, 50, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((10, [10]), (20, [20]), (30, [30]), (40, [40]), (50, [50]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0.02, 31), (0.03, 26), (0.05, 24), (0.08, 23.6), (0.12, 23.5), (0.28, 23.4))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((0.02, 47), (0.055, 33), (0.09, 23.5), (0.16, 21.5), (0.21, 17.6), (0.26, 21), (0.31, 18.4), (0.36, 13.2),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  txt(300, 160, [AlZn], size: 15.0pt, fill: ink, anchor: "center")
  txt(480, 656, [应变], size: 12.8pt, fill: ink, anchor: "center")
  txt(30, 320, [位错间距，nm], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 470, 45, 850, 200, (("+", rgb("#1f4e9c"), [实验]), ("dash", rgb("#d62728"), [模型]),), size: 9.6pt)
})
