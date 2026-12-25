// ============================================================
// 图 5.7 纯铝 650°C 应力指数—应力关系
// 原图：figures/fig5.7.png（886×704 px）
// 四个试验时间；半对数横轴。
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
  let X1(v) = lgmap(v, 0.01, 1, 100, 860)
  let Y1(v) = lmap(v, 0.5, 3.5, 640, 40)
  // 坐标框与刻度
  ln((100, 40), (860, 40), stroke: st(ink, 0.75pt))
  ln((860, 40), (860, 640), stroke: st(ink, 0.75pt))
  ln((100, 640), (860, 640), stroke: st(ink, 0.75pt))
  ln((100, 40), (100, 640), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.02, [0.02]), (0.05, [0.05]), (0.1, [0.1]), (0.2, [0.2]), (0.5, [0.5]),) {
    let px = X1(v)
    ln((px, 640), (px, 640 + 6), stroke: st(ink, 0.75pt))
    txt(px, 640 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.5, [0.5]), (1, [1]), (1.5, [1.5]), (2, [2]), (2.5, [2.5]), (3, [3]), (3.5, [3.5]),) {
    let py = Y1(v)
    ln((100, py), (100 - 6, py), stroke: st(ink, 0.75pt))
    txt(100 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0.01, 0.85), (0.02, 0.95), (0.04, 1.2), (0.07, 1.6), (0.1, 2.2), (0.15, 2.9), (0.2, 3), (0.5, 3))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((0.01, 1), (0.02, 1.2), (0.04, 1.7), (0.06, 2.3), (0.08, 2.9), (0.1, 3), (0.5, 3))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_3 = ((0.01, 1.05), (0.02, 1.35), (0.04, 2), (0.06, 2.8), (0.08, 3), (0.5, 3))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  let c1_4 = ((0.01, 1.1), (0.02, 1.5), (0.035, 2.2), (0.05, 2.9), (0.06, 3), (0.5, 3))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt, dash: "dashed"))
  txt(260, 85, [Al 650°C], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 695, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 300, [应力 实验onent], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 660, 330, 850, 500, (("line", rgb("#d62728"), [32 h]), ("dot", rgb("#1f4e9c"), [355 h]), ("dash", rgb("#b050a0"), [677 h]), ("dash", rgb("#111111"), [1000 h])), size: 8.6pt)
})
