// ============================================================
// 图 11.15 空穴数量密度—循环数关系（预蠕变 5%，560°C）
// 原图：figures/fig11.15.png（886×620 px）
// 不同 Δε_t 实验与模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 620
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 620 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 1800, 95, 620)
  let Y1(v) = lmap(v, 0, 3500, 540, 35)
  // 坐标框与刻度
  ln((95, 35), (620, 35), stroke: st(ink, 0.75pt))
  ln((620, 35), (620, 540), stroke: st(ink, 0.75pt))
  ln((95, 540), (620, 540), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 540), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (200, [200]), (400, [400]), (600, [600]), (800, [800]), (1000, [1000]), (1200, [1200]), (1400, [1400]), (1600, [1600]), (1800, [1800]),) {
    let px = X1(v)
    ln((px, 540), (px, 540 + 6), stroke: st(ink, 0.75pt))
    txt(px, 540 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0, [0]), (500, [500]), (1000, [1000]), (1500, [1500]), (2000, [2000]), (2500, [2500]), (3000, [3000]), (3500, [3500]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 370), (1700, 1320))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((0, 470), (620, 2260))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dotted"))
  let c1_3 = ((0, 480), (540, 2470))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt, dash: "dashed"))
  for (qx, qy) in ((20, 450), (25, 470), (30, 420), (900, 830), (1680, 3230),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.9, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((30, 520), (330, 850), (630, 3370), (170, 540),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.8, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0, 460),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 9.9, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  txt(390, 150, [预蠕变 5%], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(390, 195, [@ 560°C], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(350, 595, [循环次数], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 280, [空洞数，1/mm²], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 650, 35, 880, 280, (("o", rgb("#d62728"), [$Delta epsilon_t$=0.55% 实验]), ("x", rgb("#1f4e9c"), [$Delta epsilon_t$=0.83% 实验]), ("+", rgb("#b050a0"), [$Delta epsilon_t$=1.11% 实验]), ("line", rgb("#d62728"), [$Delta epsilon_t$=0.55% 模型]), ("dot", rgb("#1f4e9c"), [$Delta epsilon_t$=0.83% 模型]), ("dash", rgb("#b050a0"), [$Delta epsilon_t$=1.11% 模型])), size: 6.8pt)
})
