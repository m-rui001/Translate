// ============================================================
// 图 8.16 Cu-OFP 125°C、1×10⁻⁴ 1/s 位错应力与位错密度
// 原图：figures/fig8.16.png（1358×704 px）
// a 应力—应变；b 位错密度—应变。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 704
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 704 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 0.15, 85, 420)
  let Y1(v) = lmap(v, 110, 230, 500, 40)
  // 坐标框与刻度
  ln((85, 40), (420, 40), stroke: st(ink, 0.75pt))
  ln((420, 40), (420, 500), stroke: st(ink, 0.75pt))
  ln((85, 500), (420, 500), stroke: st(ink, 0.75pt))
  ln((85, 40), (85, 500), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.05, [0.05]), (0.1, [0.1]), (0.15, [0.15]),) {
    let px = X1(v)
    ln((px, 500), (px, 500 + 6), stroke: st(ink, 0.75pt))
    txt(px, 500 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((120, [120]), (140, [140]), (160, [160]), (180, [180]), (200, [200]), (220, [220]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0, 195), (0.03, 200), (0.06, 205), (0.09, 208), (0.12, 211), (0.15, 215))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((0, 187), (0.03, 194), (0.06, 201), (0.09, 206), (0.12, 210), (0.15, 214))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((0.03, 198), (0.06, 202), (0.085, 204), (0.1, 206), (0.12, 209),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 3.4, col: rgb("#1f4e9c"), fill: none, t: 1.30pt)
  }
  txt(140, 140, [Cu-OFP], size: 7.1pt, fill: ink, anchor: "center")
  txt(140, 170, [125°C, 1×$10^(-4)$ 1/s], size: 6.8pt, fill: ink, anchor: "center")
  txt(250, 556, [应变], size: 8.3pt, fill: ink, anchor: "center")
  txt(22, 270, [应力，MPa], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(250, 565, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 190, 340, 415, 480, (("dot", rgb("#d62728"), [位错模型]), ("dash", rgb("#b050a0"), [稳态应力]), ("o", rgb("#1f4e9c"), [实验]),), size: 5.0pt)
  let X2(v) = lmap(v, 0, 0.15, 570, 910)
  let Y2(v) = lmap(v, 0, 14, 500, 40)
  // 坐标框与刻度
  ln((570, 40), (910, 40), stroke: st(ink, 0.75pt))
  ln((910, 40), (910, 500), stroke: st(ink, 0.75pt))
  ln((570, 500), (910, 500), stroke: st(ink, 0.75pt))
  ln((570, 40), (570, 500), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.05, [0.05]), (0.1, [0.1]), (0.15, [0.15]),) {
    let px = X2(v)
    ln((px, 500), (px, 500 + 6), stroke: st(ink, 0.75pt))
    txt(px, 500 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (2, [2]), (4, [4]), (6, [6]), (8, [8]), (10, [10]), (12, [12]), (14, [14]),) {
    let py = Y2(v)
    ln((570, py), (570 - 6, py), stroke: st(ink, 0.75pt))
    txt(570 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0, 8), (0.03, 8), (0.06, 8), (0.09, 8), (0.12, 8), (0.15, 8))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dashed"))
  let c2_2 = ((0, 8), (0.03, 10), (0.06, 11.5), (0.09, 12.5), (0.12, 13.2), (0.15, 13.7))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  txt(650, 300, [Cu-OFP], size: 7.1pt, fill: ink, anchor: "center")
  txt(650, 330, [125°C, 1×$10^(-4)$ 1/s], size: 6.8pt, fill: ink, anchor: "center")
  txt(650, 420, [$times 10^(14)$], size: 7.1pt, fill: ink, anchor: "center")
  txt(740, 556, [应变], size: 8.3pt, fill: ink, anchor: "center")
  txt(510, 270, [位错密度，1/m²], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(740, 565, [b], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 740, 380, 905, 480, (("dash", rgb("#1f4e9c"), [平衡壁]), ("dot", rgb("#1f4e9c"), [非平衡壁]),), size: 5.0pt)
})
