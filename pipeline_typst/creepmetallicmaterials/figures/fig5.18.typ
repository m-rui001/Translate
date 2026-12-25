// ============================================================
// 图 5.18 Cu 480°C 应力指数—应力关系
// 原图：figures/fig5.18.png（886×698 px）
// 三个试验时间的非稳态模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 698
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 698 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1, 8, 95, 855)
  let Y1(v) = lmap(v, 0.8, 1.05, 620, 35)
  // 坐标框与刻度
  ln((95, 35), (855, 35), stroke: st(ink, 0.75pt))
  ln((855, 35), (855, 620), stroke: st(ink, 0.75pt))
  ln((95, 620), (855, 620), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 620), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [1]), (2, [2]), (3, [3]), (5, [5]), (7, [7]),) {
    let px = X1(v)
    ln((px, 620), (px, 620 + 6), stroke: st(ink, 0.75pt))
    txt(px, 620 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.8, [0.8]), (0.85, [0.85]), (0.9, [0.9]), (0.95, [0.95]), (1, [1]), (1.05, [1.05]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((1, 0.83), (1.5, 0.815), (2, 0.82), (3, 0.85), (4, 0.88), (5, 0.905), (6, 0.93), (7, 0.965))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((1, 0.82), (1.5, 0.818), (2, 0.83), (3, 0.865), (4, 0.9), (5, 0.935), (6, 0.97), (7, 1.01))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_3 = ((1, 0.82), (1.5, 0.82), (2, 0.835), (3, 0.875), (4, 0.915), (5, 0.955), (6, 0.995), (7, 1.045))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  txt(470, 80, [Cu 480°C], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(470, 675, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 300, [应力 实验onent], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 55, 400, 240, (("line", rgb("#d62728"), [177 h]), ("dot", rgb("#1f4e9c"), [339 h]), ("dash", rgb("#b050a0"), [500 h])), size: 9.2pt)
})
