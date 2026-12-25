// ============================================================
// 图 10.7 18Cr10Ni 727°C 折减应力—时间关系
// 原图：figures/fig10.7.png（886×679 px）
// 半对数横轴；He & Sandstrom 与 Rice 模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 679
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 679 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.03, 10000, 95, 860)
  let Y1(v) = lmap(v, 0, 120, 590, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 590), stroke: st(ink, 0.75pt))
  ln((95, 590), (860, 590), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 590), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.1, [$10^(-1)$]), (1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]),) {
    let px = X1(v)
    ln((px, 590), (px, 590 + 6), stroke: st(ink, 0.75pt))
    txt(px, 590 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0, [0]), (20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100]), (120, [120]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0.03, 100), (1, 99), (5, 97), (10, 92), (20, 80), (40, 62), (80, 40), (150, 24), (300, 11), (2000, 9.5), (10000, 9.5))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dashed"))
  let c1_2 = ((0.03, 100), (1, 100), (10, 98), (30, 94), (60, 85), (100, 72), (200, 54), (300, 40), (500, 32), (10000, 32))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt, dash: "dashed"))
  txt(480, 520, [18Cr10Ni 727°C], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 650, [时间，h], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 310, [$sigma_"red"$, MPa], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 550, 45, 850, 150, (("dash", rgb("#1f4e9c"), [He & Sandstrom]), ("dash", rgb("#d62728"), [Rice])), size: 9.4pt)
})
