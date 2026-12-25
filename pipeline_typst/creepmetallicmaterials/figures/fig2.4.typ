// ============================================================
// 图 2.4 静态回复过程中位错数随时间变化
// 原图：figures/fig2.4.png（886×678 px）
// 双对数坐标；蓝色虚线为位错动力学模拟，红色实线为 2Mτρ² 模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 678
#let k = kit(W, H, wcm: 13.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 13.2cm, height: 678 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1, 10000, 119, 875)
  let Y1(v) = lgmap(v, 1, 2000, 556, 0)
  // 坐标框与刻度
  ln((119, 0), (875, 0), stroke: st(ink, 0.75pt))
  ln((875, 0), (875, 556), stroke: st(ink, 0.75pt))
  ln((119, 556), (875, 556), stroke: st(ink, 0.75pt))
  ln((119, 0), (119, 556), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]),) {
    let px = X1(v)
    ln((px, 556), (px, 556 + 6), stroke: st(ink, 0.75pt))
    txt(px, 556 + 18, lab, size: 10.5pt)
  }
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]),) {
    let py = Y1(v)
    ln((119, py), (119 - 6, py), stroke: st(ink, 0.75pt))
    txt(119 - 10, py, lab, size: 10.5pt, anchor: "east")
  }
  let c1_1 = ((1, 1550), (1.5, 1450), (2, 1350), (3, 1180), (5, 1000), (7, 860), (10, 700), (15, 500), (20, 380), (30, 250), (40, 180), (60, 115), (80, 80), (100, 60), (150, 38), (200, 25), (300, 14), (400, 10), (600, 8), (800, 6), (1000, 5), (1200, 4.2), (1500, 6.5), (1700, 6.8), (2000, 6.2), (2500, 5.5), (3000, 5), (4000, 4.2), (5000, 3.8), (6000, 3.2), (8000, 2.4), (10000, 1.6))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dashed"))
  let c1_2 = ((1, 1550), (1.5, 1450), (2, 1350), (3, 1180), (5, 1000), (7, 860), (10, 700), (15, 500), (20, 380), (30, 250), (40, 180), (60, 115), (80, 80), (100, 60), (150, 38), (200, 25), (300, 14), (400, 10), (600, 7), (800, 5.2), (1000, 4), (1500, 2.7), (2000, 2.2), (3000, 1.8), (4000, 1.5), (6000, 1.2), (8000, 1), (10000, 0.85))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  txt(500, 640, [时间，任意单位], size: 12.3pt, fill: ink, anchor: "center")
  txt(32, 280, [位错数], size: 12.3pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 590, 40, 872, 208, (("dash", rgb("#1f4e9c"), [模拟]), ("line", rgb("#d62728"), [$2M tau rho^2$])), size: 10.6pt)
})
