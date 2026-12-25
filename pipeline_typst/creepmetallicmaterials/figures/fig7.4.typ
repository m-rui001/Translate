// ============================================================
// 图 7.4 临界 Orowan 应力随外加应力变化
// 原图：figures/fig7.4.png（886×669 px）
// 三种 Cu-Co 合金模型与外加应力线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 669
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 669 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 20, 160, 95, 860)
  let Y1(v) = lmap(v, 0, 140, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100]), (120, [120]), (140, [140]), (160, [160]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100]), (120, [120]), (140, [140]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((30, 5), (40, 15), (60, 35), (80, 50), (100, 62), (115, 70))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((30, 10), (40, 22), (60, 45), (80, 65), (100, 82), (120, 96), (142, 110))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dotted"))
  let c1_3 = ((30, 15), (40, 28), (60, 52), (80, 70), (100, 80), (120, 86), (142, 90))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dashed"))
  let c1_4 = ((30, 18), (50, 38), (70, 62), (90, 90), (110, 115), (130, 138))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.7pt, dash: "dashed"))
  txt(480, 655, [外加应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [临界 Orowan 应力，MPa], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 560, 400, 850, 590, (("line", rgb("#d62728"), [Cu0.88Co 模型]), ("dot", rgb("#1f4e9c"), [Cu2.48Co 模型]), ("dash", rgb("#b050a0"), [Cu4.04Co 模型]), ("dash", rgb("#111111"), [外加应力])), size: 8.3pt)
})
