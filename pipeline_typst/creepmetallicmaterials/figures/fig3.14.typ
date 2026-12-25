// ============================================================
// 图 3.14 Cu-OFP 饱和应力与蠕变应力随温度变化
// 原图：figures/fig3.14.png（1358×587 px）
// 左面板 0–500°C 线性纵轴；右面板 500–800°C 对数纵轴。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 587
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.0cm, height: 587 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 500, 74, 651)
  let Y1(v) = lmap(v, 0, 250, 444, 9)
  // 坐标框与刻度
  ln((74, 9), (651, 9), stroke: st(ink, 0.75pt))
  ln((651, 9), (651, 444), stroke: st(ink, 0.75pt))
  ln((74, 444), (651, 444), stroke: st(ink, 0.75pt))
  ln((74, 9), (74, 444), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (50, [50]), (100, [100]), (200, [200]), (300, [300]), (400, [400]), (500, [500]),) {
    let px = X1(v)
    ln((px, 444), (px, 444 + 6), stroke: st(ink, 0.75pt))
    txt(px, 444 + 18, lab, size: 7.3pt)
  }
  for (v, lab) in ((0, [0]), (50, [50]), (100, [100]), (150, [150]), (200, [200]), (250, [250]),) {
    let py = Y1(v)
    ln((74, py), (74 - 6, py), stroke: st(ink, 0.75pt))
    txt(74 - 10, py, lab, size: 7.3pt, anchor: "east")
  }
  let c1_1 = ((0, 210), (50, 196), (100, 180), (150, 162), (200, 143), (250, 124), (300, 104), (350, 85), (400, 66), (450, 49), (500, 33))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((0, 218), (50, 202), (100, 185), (150, 168), (200, 152), (250, 137), (300, 122), (350, 111), (400, 99), (450, 90), (500, 82))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((0, 218), (50, 205), (100, 205), (150, 206), (200, 208), (250, 210), (300, 213), (350, 216), (400, 218), (450, 220), (500, 219))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  txt(245, 45, [Cu-OFP], size: 10.1pt, fill: ink, anchor: "center", weight: "bold")
  txt(360, 530, [温度，°C], size: 8.9pt, fill: ink, anchor: "center")
  txt(28, 225, [应力], size: 8.9pt, fill: ink, anchor: "center", angle: -90deg)
  txt(362.5, 569, [a)], size: 8.5pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 96, 269, 332, 407, (("line", rgb("#d62728"), [$sigma_("creep")$   1e-05 1/s]), ("dot", rgb("#1f4e9c"), [$sigma_("sat")$]), ("dash", rgb("#b050a0"), [$sigma_("sat")(G_("RT") \/ G_T)^2$])), size: 6.5pt)
  let X2(v) = lmap(v, 500, 800, 760, 1336)
  let Y2(v) = lgmap(v, 1, 100, 444, 9)
  // 坐标框与刻度
  ln((760, 9), (1336, 9), stroke: st(ink, 0.75pt))
  ln((1336, 9), (1336, 444), stroke: st(ink, 0.75pt))
  ln((760, 444), (1336, 444), stroke: st(ink, 0.75pt))
  ln((760, 9), (760, 444), stroke: st(ink, 0.75pt))
  for (v, lab) in ((500, [500]), (550, [550]), (600, [600]), (650, [650]), (700, [700]), (750, [750]), (800, [800]),) {
    let px = X2(v)
    ln((px, 444), (px, 444 + 6), stroke: st(ink, 0.75pt))
    txt(px, 444 + 18, lab, size: 7.3pt)
  }
  for (v, lab) in ((1, [1]), (5, [5]), (10, [10]), (50, [50]), (100, [100]),) {
    let py = Y2(v)
    ln((760, py), (760 - 6, py), stroke: st(ink, 0.75pt))
    txt(760 - 10, py, lab, size: 7.3pt, anchor: "east")
  }
  let c2_1 = ((500, 33), (550, 22), (600, 14), (650, 9), (700, 5.5), (750, 3.2), (800, 1.2))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c2_2 = ((500, 82), (550, 78), (600, 74), (650, 68), (700, 63), (750, 57), (800, 50))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  txt(1140, 105, [Cu-OFP], size: 10.1pt, fill: ink, anchor: "center", weight: "bold")
  txt(1050, 530, [温度，°C], size: 8.9pt, fill: ink, anchor: "center")
  txt(718, 225, [应力], size: 8.9pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1048, 569, [b)], size: 8.5pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 800, 380, 1048, 470, (("line", rgb("#d62728"), [$sigma_("creep")$   1e-05 1/s]), ("dot", rgb("#1f4e9c"), [$sigma_("sat")$])), size: 6.2pt)
})
