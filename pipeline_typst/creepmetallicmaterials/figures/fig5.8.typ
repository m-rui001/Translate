// ============================================================
// 图 5.8 纯铝 650°C 不同应力下蠕变应变—时间关系
// 原图：figures/fig5.8.png（886×673 px）
// 双对数坐标；四条模型曲线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 673
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 673 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1, 1000, 100, 860)
  let Y1(v) = lgmap(v, 0.001, 1, 610, 40)
  // 坐标框与刻度
  ln((100, 40), (860, 40), stroke: st(ink, 0.75pt))
  ln((860, 40), (860, 610), stroke: st(ink, 0.75pt))
  ln((100, 610), (860, 610), stroke: st(ink, 0.75pt))
  ln((100, 40), (100, 610), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]),) {
    let px = X1(v)
    ln((px, 610), (px, 610 + 6), stroke: st(ink, 0.75pt))
    txt(px, 610 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.001, [0.001]), (0.005, [0.005]), (0.01, [0.01]), (0.05, [0.05]), (0.1, [0.1]), (0.5, [0.5]),) {
    let py = Y1(v)
    ln((100, py), (100 - 6, py), stroke: st(ink, 0.75pt))
    txt(100 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((1, 0.004), (2, 0.005), (5, 0.0067), (10, 0.0084), (20, 0.0104), (50, 0.014), (100, 0.0175), (200, 0.0218), (500, 0.0292), (1000, 0.0365))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt))
  let c1_2 = ((1, 0.0075), (2, 0.0096), (5, 0.0132), (10, 0.0168), (20, 0.0214), (50, 0.0295), (100, 0.0376), (200, 0.0479), (500, 0.066), (1000, 0.0842))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_3 = ((1, 0.013), (2, 0.0169), (5, 0.024), (10, 0.0312), (20, 0.0406), (50, 0.0575), (100, 0.0748), (200, 0.0973), (500, 0.1379), (1000, 0.1794))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  let c1_4 = ((1, 0.028), (2, 0.0375), (5, 0.055), (10, 0.0736), (20, 0.0985), (50, 0.1448), (100, 0.1937), (200, 0.2592), (500, 0.3808), (1000, 0.5095))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt, dash: "dashed"))
  txt(650, 100, [Al 650°C], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 665, [时间，h], size: 11.8pt, fill: ink, anchor: "center")
  txt(32, 300, [应变], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 130, 55, 400, 260, (("line", rgb("#d62728"), [0.01 MPa]), ("dot", rgb("#1f4e9c"), [0.02 MPa]), ("dash", rgb("#b050a0"), [0.05 MPa]), ("dash", rgb("#111111"), [0.1 MPa])), size: 9.2pt)
})
