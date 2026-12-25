// ============================================================
// 图 14.10 蠕变应力—断裂时间关系（数据点与拟合）
// 原图：figures/fig14.10.png（886×680 px）
// 双对数坐标。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 680
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 680 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 10, 12000, 100, 860)
  let Y1(v) = lgmap(v, 12, 260, 600, 35)
  // 坐标框与刻度
  ln((100, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((100, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((100, 35), (100, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((20, [20]), (50, [50]), (100, [100]), (200, [200]),) {
    let py = Y1(v)
    ln((100, py), (100 - 6, py), stroke: st(ink, 0.75pt))
    txt(100 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((12, 180), (30, 170), (100, 145), (300, 115), (1000, 80), (3000, 50), (10000, 30))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.9pt, dash: "dashed"))
  let c1_2 = ((12, 182), (30, 175), (100, 155), (300, 128), (1000, 92), (3000, 60), (10000, 32))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.9pt, dash: "dashed"))
  let c1_3 = ((12, 175), (30, 165), (100, 140), (300, 110), (1000, 75), (3000, 48), (10000, 27))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.9pt, dash: "dotted"))
  for (qx, qy) in ((22, 230), (35, 135), (40, 175), (75, 105), (100, 160), (180, 115), (250, 130), (400, 150), (1000, 145), (2000, 80), (3500, 40), (5000, 35), (8000, 28), (10000, 18), (12000, 22),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 5.1, col: rgb("#111111"), fill: none, t: 1.30pt)
  }
  txt(480, 656, [断裂时间，h], size: 12.8pt, fill: ink, anchor: "center")
  txt(35, 320, [蠕变应力，MPa], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 110, 380, 570, 595, (("dash", rgb("#d62728"), [来源]), ("o", rgb("#111111"), [数据点]), ("dash", rgb("#b050a0"), [多项式拟合]), ("dot", rgb("#1f4e9c"), [约束拟合]),), size: 9.0pt)
})
