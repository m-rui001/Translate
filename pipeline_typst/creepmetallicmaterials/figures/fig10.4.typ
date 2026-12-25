// ============================================================
// 图 10.4 Cu 空化参数 $B_s$—应力关系
// 原图：figures/fig10.4.png（886×693 px）
// 半对数纵轴；模型与实验。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 693
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 693 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 70, 125, 95, 860)
  let Y1(v) = lmap(v, 1.4e+12, 8.5e+12, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((80, [80]), (90, [90]), (100, [100]), (110, [110]), (120, [120]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((2e+12, [2]), (3e+12, [3]), (4e+12, [4]), (5e+12, [5]), (6e+12, [6]), (7e+12, [7]), (8e+12, [8]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((80, 3e+12), (90, 4e+12), (100, 5.4e+12), (110, 7.1e+12))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt, dash: "dashed"))
  for (qx, qy) in ((83.5, 1.7e+12), (96, 2e+12), (100.5, 2e+12), (104.5, 2.4e+12), (108, 3.45e+12),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  txt(390, 90, [Cu], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(120, 45, [$times 10^(12)$], size: 10.7pt, fill: ink, anchor: "center")
  txt(480, 665, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [$B_s$, 1/m²], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
})
