// ============================================================
// 图 7.3 Cu-Co 析出相累积尺寸分布
// 原图：figures/fig7.3.png（886×687 px）
// 纵轴对数；三种合金模型与临界半径。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 687
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 687 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 8, 95, 860)
  let Y1(v) = lgmap(v, 1e+08, 1e+15, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (2, [2]), (4, [4]), (6, [6]), (8, [8]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e+08, [$10^8$]), (1e+10, [$10^(10)$]), (1e+12, [$10^(12)$]), (1e+14, [$10^(14)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 2e+14), (0.5, 2e+13), (1, 2e+12), (1.5, 3e+11), (2, 4e+10), (3, 1e+09), (4, 1e+08))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt))
  let c1_2 = ((0, 3e+14), (1, 2e+13), (2, 1e+12), (3, 1e+11), (4, 6e+10), (5, 4e+10), (6, 3e+10))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((0, 5e+13), (1, 3e+13), (2, 2e+13), (4, 1e+13), (6, 7e+12), (7.2, 6e+12))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((1, 2e+13), (1, 2e+13), (1.05, 8e+12), (1.1, 5e+12), (1.15, 3e+12), (1.2, 2e+12),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.5, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0.9, 5e+13), (1.1, 3e+13), (1.3, 1.7e+13), (1.5, 9e+12), (1.7, 5e+12), (1.9, 2e+12),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 6.8, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0.8, 5e+13), (1.1, 2e+13), (1.5, 1e+13), (2, 8e+12), (2.5, 5e+12),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 7.8, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  txt(480, 665, [半径，m    $times 10^(-8)$], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [累积尺寸分布，1/m²], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 140, 370, 480, 590, (("line", rgb("#d62728"), [Cu0.88Co]), ("o", rgb("#d62728"), [Cu0.88Co $r_c$]), ("dot", rgb("#1f4e9c"), [Cu2.48Co]), ("x", rgb("#1f4e9c"), [Cu2.48Co $r_c$]), ("dash", rgb("#b050a0"), [Cu4.04Co]), ("+", rgb("#b050a0"), [Cu4.04Co $r_c$])), size: 7.9pt)
})
