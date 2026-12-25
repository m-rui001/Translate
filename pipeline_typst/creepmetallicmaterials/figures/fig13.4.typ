// ============================================================
// 图 13.4 316H 蠕变应变、空穴数密度、空穴半径与空穴面积分数—时间关系
// 原图：figures/fig13.4.png（1358×570 px）
// a 600°C、251 MPa；b 700°C、29 MPa。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 570
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 570 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 3, 1000, 80, 430)
  let Y1(v) = lgmap(v, 1e-05, 1, 360, 40)
  // 坐标框与刻度
  ln((80, 40), (430, 40), stroke: st(ink, 0.75pt))
  ln((430, 40), (430, 360), stroke: st(ink, 0.75pt))
  ln((80, 360), (430, 360), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 360), stroke: st(ink, 0.75pt))
  for (v, lab) in ((5, [5]), (10, [10]), (50, [50]), (100, [100]), (500, [500]), (1000, [1000]),) {
    let px = X1(v)
    ln((px, 360), (px, 360 + 6), stroke: st(ink, 0.75pt))
    txt(px, 360 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.0001, [$10^(-4)$]), (0.01, [$10^(-2)$]), (1, [$10^0$]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((4, 0.0003), (10, 0.0004), (30, 0.0005), (100, 0.00065), (300, 0.0009), (700, 0.0013), (1000, 0.0016))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#2ca02c"), 1.6pt))
  let c1_2 = ((4, 0.0001), (10, 0.00013), (30, 0.0002), (100, 0.00035), (300, 0.0006), (700, 0.0011), (1000, 0.0016))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt, dash: "dashed"))
  let c1_3 = ((4, 0.22), (10, 0.23), (30, 0.24), (100, 0.26), (300, 0.28), (700, 0.31), (1000, 0.33))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  let c1_4 = ((4, 3e-05), (10, 6e-05), (30, 0.00015), (100, 0.0004), (300, 0.001), (700, 0.0025), (1000, 0.004))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dotted"))
  txt(130, 80, [316H], size: 6.0pt, fill: ink, anchor: "center")
  txt(130, 105, [600°C], size: 6.0pt, fill: ink, anchor: "center")
  txt(130, 130, [251 MPa], size: 6.0pt, fill: ink, anchor: "center")
  txt(240, 413, [时间，h], size: 6.8pt, fill: ink, anchor: "center")
  txt(20, 200, [长大], size: 6.8pt, fill: ink, anchor: "center", angle: -90deg)
  txt(240, 420, [a], size: 6.8pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 300, 210, 450, 360, (("line", rgb("#2ca02c"), [蠕变应变]), ("dash", rgb("#111111"), [单位面积空洞数，1/$mu$m²]), ("dash", rgb("#b050a0"), [空洞半径，$mu$m]), ("dot", rgb("#d62728"), [空洞面积分数]),), size: 3.1pt)
  let X2(v) = lgmap(v, 5, 25000, 720, 1070)
  let Y2(v) = lgmap(v, 1e-05, 1, 360, 40)
  // 坐标框与刻度
  ln((720, 40), (1070, 40), stroke: st(ink, 0.75pt))
  ln((1070, 40), (1070, 360), stroke: st(ink, 0.75pt))
  ln((720, 360), (1070, 360), stroke: st(ink, 0.75pt))
  ln((720, 40), (720, 360), stroke: st(ink, 0.75pt))
  for (v, lab) in ((10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]),) {
    let px = X2(v)
    ln((px, 360), (px, 360 + 6), stroke: st(ink, 0.75pt))
    txt(px, 360 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((1e-05, [$10^(-5)$]), (1, [$10^0$]),) {
    let py = Y2(v)
    ln((720, py), (720 - 6, py), stroke: st(ink, 0.75pt))
    txt(720 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((30, 1e-05), (100, 2e-05), (300, 4e-05), (1000, 0.0001), (3000, 0.0003), (10000, 0.001), (25000, 0.003))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#2ca02c"), 1.6pt))
  let c2_2 = ((100, 1e-05), (300, 2e-05), (1000, 5e-05), (3000, 0.00015), (10000, 0.0005), (25000, 0.002))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt, dash: "dashed"))
  let c2_3 = ((5, 0.03), (30, 0.04), (100, 0.06), (300, 0.1), (1000, 0.2), (3000, 0.45), (10000, 0.1))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dotted"))
  let c2_4 = ((5, 1e-05), (100, 3e-05), (1000, 0.0001), (3000, 0.0004), (4000, 0.35))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  txt(810, 80, [316H], size: 6.0pt, fill: ink, anchor: "center")
  txt(810, 105, [700°C], size: 6.0pt, fill: ink, anchor: "center")
  txt(810, 130, [29 MPa], size: 6.0pt, fill: ink, anchor: "center")
  txt(890, 413, [时间，h], size: 6.8pt, fill: ink, anchor: "center")
  txt(660, 200, [长大], size: 6.8pt, fill: ink, anchor: "center", angle: -90deg)
  txt(890, 420, [b], size: 6.8pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 940, 210, 1075, 360, (("line", rgb("#2ca02c"), [蠕变应变]), ("dash", rgb("#111111"), [单位面积空洞数，1/$mu$m²]), ("dash", rgb("#b050a0"), [空洞半径，$mu$m]), ("dot", rgb("#d62728"), [空洞面积分数]),), size: 3.0pt)
})
