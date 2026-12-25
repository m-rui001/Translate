// ============================================================
// 图 7.6 临界 Orowan 应力与 RT Orowan 应力之比随外加应力变化
// 原图：figures/fig7.6.png（886×704 px）
// 三种 Cu-Co 合金模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 704
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 704 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 20, 160, 95, 860)
  let Y1(v) = lmap(v, 0, 0.45, 630, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 630), stroke: st(ink, 0.75pt))
  ln((95, 630), (860, 630), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 630), stroke: st(ink, 0.75pt))
  for (v, lab) in ((20, [20]), (50, [50]), (100, [100]), (150, [150]),) {
    let px = X1(v)
    ln((px, 630), (px, 630 + 6), stroke: st(ink, 0.75pt))
    txt(px, 630 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((30, 0.03), (50, 0.08), (70, 0.105), (90, 0.125), (110, 0.145))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((30, 0.04), (50, 0.11), (70, 0.16), (90, 0.2), (115, 0.235))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dotted"))
  let c1_3 = ((30, 0.145), (50, 0.26), (70, 0.33), (90, 0.385), (115, 0.41), (143, 0.42))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dashed"))
  txt(480, 685, [外加应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 330, [临界/室温 Orowan 应力], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 580, 390, 855, 560, (("line", rgb("#d62728"), [Cu0.88Co 模型]), ("dot", rgb("#1f4e9c"), [Cu2.48Co 模型]), ("dash", rgb("#b050a0"), [Cu4.04Co 模型])), size: 8.8pt)
})
