// ============================================================
// 图 7.7 Cu0.88Co 不同状态析出相累积尺寸分布
// 原图：figures/fig7.7.png（886×678 px）
// 纵轴对数；欠时效、时效、过时效。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 678
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 678 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 6, 95, 860)
  let Y1(v) = lgmap(v, 500000, 1e+15, 590, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 590), stroke: st(ink, 0.75pt))
  ln((95, 590), (860, 590), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 590), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (2, [2]), (4, [4]), (6, [6]),) {
    let px = X1(v)
    ln((px, 590), (px, 590 + 6), stroke: st(ink, 0.75pt))
    txt(px, 590 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e+06, [$10^6$]), (1e+08, [$10^8$]), (1e+10, [$10^(10)$]), (1e+12, [$10^(12)$]), (1e+14, [$10^(14)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 2e+14), (0.5, 1e+13), (1, 5e+11), (1.5, 1e+10), (2, 2e+08), (2.5, 500000))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt))
  let c1_2 = ((0, 3e+14), (1, 1e+13), (2, 1e+12), (4, 3e+10), (6, 1e+09))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((0, 1.5e+14), (1, 6e+13), (2, 2e+13), (4, 5e+12), (6, 2e+12))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((0.55, 2e+12), (0.6, 5e+11), (0.65, 2e+11), (0.7, 8e+10), (0.75, 3e+10),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 6.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0.6, 1.5e+13), (0.8, 5e+12), (1, 2e+12), (1.2, 8e+11), (1.5, 2e+11),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.1, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0.5, 1e+13), (1, 6e+12), (1.5, 3e+12), (2, 1.5e+12),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 7.8, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  txt(480, 655, [半径，m    $times 10^(-8)$], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 310, [累积尺寸分布，1/m²], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 360, 370, 700, 570, (("line", rgb("#d62728"), [under时效态]), ("o", rgb("#d62728"), [under时效态 $r_c$]), ("dot", rgb("#1f4e9c"), [时效态]), ("x", rgb("#1f4e9c"), [时效态 $r_c$]), ("dash", rgb("#b050a0"), [over时效态]), ("+", rgb("#b050a0"), [over时效态 $r_c$])), size: 8.3pt)
})
