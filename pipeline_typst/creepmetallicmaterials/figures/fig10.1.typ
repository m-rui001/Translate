// ============================================================
// 图 10.1 Cu-OFP 与 Cu-OF 的 10000 h 断裂应力及最小空化应力—温度关系
// 原图：figures/fig10.1.png（886×690 px）
// 双对数纵轴。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 690
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 690 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 75, 250, 95, 860)
  let Y1(v) = lgmap(v, 20, 220, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [100]), (150, [150]), (200, [200]), (250, [250]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((20, [20]), (30, [30]), (40, [40]), (50, [50]), (60, [60]), (70, [70]), (80, [80]), (100, [100]), (200, [200]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((75, 180), (100, 160), (150, 135), (200, 115), (250, 96))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dashed"))
  let c1_2 = ((75, 160), (100, 145), (150, 122), (200, 105), (250, 82))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.8pt, dash: "dashed"))
  let c1_3 = ((75, 106), (100, 98), (150, 88), (200, 78), (250, 69))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt))
  let c1_4 = ((75, 37), (100, 34), (150, 29), (200, 25), (250, 22))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt, dash: "dotted"))
  txt(450, 655, [温度（°C）], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [应力（MPa）], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 160, 330, 490, 520, (("dash", rgb("#1f4e9c"), [10 000 h 断裂应力 Cu-OFP]), ("dash", rgb("#111111"), [10 000 h 断裂应力 Cu-OF]), ("line", rgb("#b050a0"), [最小空化应力 Cu-OFP]), ("dot", rgb("#d62728"), [最小空化应力 Cu-OF])), size: 8.1pt)
})
