// ============================================================
// 图 4.14 12CrMoV 钢 CL/CT 碳化物数量随半径变化
// 原图：figures/fig4.14.png（886×668 px）
// 纵轴对数；蓝色点划线 CL，红色点线 CT。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 668
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.5cm, height: 668 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 0.2, 145, 860)
  let Y1(v) = lgmap(v, 0.02, 50, 564, 0)
  // 坐标框与刻度
  ln((145, 0), (860, 0), stroke: st(ink, 0.75pt))
  ln((860, 0), (860, 564), stroke: st(ink, 0.75pt))
  ln((145, 564), (860, 564), stroke: st(ink, 0.75pt))
  ln((145, 0), (145, 564), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.05, [0.05]), (0.1, [0.1]), (0.15, [0.15]), (0.2, [0.2]),) {
    let px = X1(v)
    ln((px, 564), (px, 564 + 6), stroke: st(ink, 0.75pt))
    txt(px, 564 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.1, [$10^(-1)$]), (1, [$10^0$]), (10, [$10^1$]),) {
    let py = Y1(v)
    ln((145, py), (145 - 6, py), stroke: st(ink, 0.75pt))
    txt(145 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 35), (0.02, 22), (0.05, 12), (0.08, 8), (0.1, 4.5), (0.13, 2), (0.16, 0.4))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dash-dotted"))
  let c1_2 = ((0, 28), (0.02, 18), (0.05, 10), (0.08, 6), (0.1, 2.2), (0.13, 0.55), (0.16, 0.04))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt, dash: "dotted"))
  txt(430, 60, [12CrMoV], size: 13.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(490, 630, [碳化物半径，μm], size: 11.7pt, fill: ink, anchor: "center")
  txt(34, 290, [单位面积碳化物数，1/μm²], size: 11.7pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 690, 60, 845, 160, (("dashdot", rgb("#1f4e9c"), [CL]), ("dot", rgb("#d62728"), [CT])), size: 9.1pt)
})
