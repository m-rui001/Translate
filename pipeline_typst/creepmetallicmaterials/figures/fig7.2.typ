// ============================================================
// 图 7.2 临界半径随外加应力变化
// 原图：figures/fig7.2.png（886×760 px）
// 纵轴对数；三种 Cu-Co 合金。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 760
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 760 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 20, 160, 95, 860)
  let Y1(v) = lgmap(v, 0.004, 0.08, 690, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 690), stroke: st(ink, 0.75pt))
  ln((95, 690), (860, 690), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 690), stroke: st(ink, 0.75pt))
  for (v, lab) in ((20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100]), (120, [120]), (140, [140]), (160, [160]),) {
    let px = X1(v)
    ln((px, 690), (px, 690 + 6), stroke: st(ink, 0.75pt))
    txt(px, 690 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.005, [0.005]), (0.01, [0.01]), (0.02, [0.02]), (0.05, [0.05]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((30, 0.016), (50, 0.0135), (70, 0.012), (90, 0.0115), (110, 0.011))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt))
  let c1_2 = ((30, 0.033), (50, 0.024), (70, 0.019), (90, 0.0165), (110, 0.015), (140, 0.013))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((30, 0.07), (50, 0.05), (70, 0.039), (90, 0.031), (110, 0.026), (140, 0.021))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((30, 0.0042), (142, 0.0042),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.8, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((30, 0.0072), (142, 0.0072),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((30, 0.023), (142, 0.023),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 9.5, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  txt(490, 745, [外加应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 360, [临界半径，$mu$m], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 590, 45, 855, 300, (("line", rgb("#d62728"), [Cu0.88Co]), ("o", rgb("#d62728"), [Cu0.88Co $r_c$]), ("dot", rgb("#1f4e9c"), [Cu2.48Co]), ("x", rgb("#1f4e9c"), [Cu2.48Co $r_c$]), ("dash", rgb("#b050a0"), [Cu4.04Co]), ("+", rgb("#b050a0"), [Cu4.04Co $r_c$])), size: 8.1pt)
})
