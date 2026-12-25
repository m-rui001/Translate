// ============================================================
// 图 11.14 空穴数量密度—循环数关系（535°C 保温 5 min）
// 原图：figures/fig11.14.png（886×620 px）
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
  let X1(v) = lmap(v, 0, 1600, 95, 620)
  let Y1(v) = lmap(v, 0, 3500, 540, 35)
  // 坐标框与刻度
  ln((95, 35), (620, 35), stroke: st(ink, 0.75pt))
  ln((620, 35), (620, 540), stroke: st(ink, 0.75pt))
  ln((95, 540), (620, 540), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 540), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (200, [200]), (400, [400]), (600, [600]), (800, [800]), (1000, [1000]), (1200, [1200]), (1400, [1400]), (1600, [1600]),) {
    let px = X1(v)
    ln((px, 540), (px, 540 + 6), stroke: st(ink, 0.75pt))
    txt(px, 540 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0, [0]), (500, [500]), (1000, [1000]), (1500, [1500]), (2000, [2000]), (2500, [2500]), (3000, [3000]), (3500, [3500]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (1600, 800))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((0, 0), (700, 1380))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dotted"))
  let c1_3 = ((0, 0), (600, 2950))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt, dash: "dashed"))
  let c1_4 = ((0, 0), (450, 3150))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.8pt, dash: "dashed"))
  for (qx, qy) in ((50, 15), (75, 10), (150, 40), (400, 50), (700, 80), (1580, 1090),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.5, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((150, 20), (330, 100), (400, 60), (600, 80), (730, 900),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((80, 20), (200, 35), (440, 70), (520, 210),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 9.9, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((150, 60), (190, 90), (500, 1170),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 8.5, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  txt(420, 80, [1Cr0.5Mo 535°C], size: 11.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(420, 120, [保载时间 5 min], size: 11.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(350, 595, [循环次数], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 280, [空洞数，1/mm²], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 650, 35, 880, 380, (("o", rgb("#d62728"), [$Delta epsilon_t$=0.64% 实验]), ("x", rgb("#1f4e9c"), [$Delta epsilon_t$=0.92% 实验]), ("+", rgb("#b050a0"), [$Delta epsilon_t$=1.2% 实验]), ("d", rgb("#111111"), [$Delta epsilon_t$=1.53% 实验]), ("line", rgb("#d62728"), [$Delta epsilon_t$=0.64% 模型]), ("dot", rgb("#1f4e9c"), [$Delta epsilon_t$=0.92% 模型]), ("dash", rgb("#b050a0"), [$Delta epsilon_t$=1.2% 模型]), ("dash", rgb("#111111"), [$Delta epsilon_t$=1.53% 模型])), size: 6.8pt)
})
