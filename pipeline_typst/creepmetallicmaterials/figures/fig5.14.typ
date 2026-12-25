// ============================================================
// 图 5.14 Cu 820°C 应力指数—应力关系
// 原图：figures/fig5.14.png（886×696 px）
// 四个试验时间。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 696
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 696 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.05, 12, 95, 855)
  let Y1(v) = lmap(v, 0.5, 3.5, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (855, 35), stroke: st(ink, 0.75pt))
  ln((855, 35), (855, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (855, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.1, [0.1]), (0.5, [0.5]), (1, [1]), (5, [5]), (10, [10]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.5, [0.5]), (1, [1]), (1.5, [1.5]), (2, [2]), (2.5, [2.5]), (3, [3]), (3.5, [3.5]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0.05, 0.8), (0.2, 0.78), (0.5, 0.85), (1, 0.95), (2, 1.2), (3, 1.5), (5, 2.2), (7, 2.7), (10, 3))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((0.05, 0.8), (0.2, 0.8), (0.5, 0.9), (1, 1.05), (2, 1.35), (3, 1.7), (5, 2.4), (7, 2.85), (10, 3))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_3 = ((0.05, 0.8), (0.2, 0.82), (0.5, 0.95), (1, 1.15), (2, 1.5), (3, 1.9), (5, 2.55), (7, 2.9), (10, 3))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  let c1_4 = ((0.05, 0.8), (0.2, 0.84), (0.5, 1), (1, 1.25), (2, 1.65), (3, 2.05), (5, 2.7), (7, 2.95), (10, 3))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt, dash: "dashed"))
  txt(560, 110, [Cu 820°C], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(470, 655, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 300, [应力 实验onent], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 55, 450, 260, (("line", rgb("#d62728"), [模型 0.20 h]), ("dot", rgb("#1f4e9c"), [模型 0.43 h]), ("dash", rgb("#b050a0"), [模型 0.67 h]), ("dash", rgb("#111111"), [模型 0.90 h])), size: 8.8pt)
})
