// ============================================================
// 图 11.7 1Cr0.5Mo 应力—断裂时间关系
// 原图：figures/fig11.7.png（886×680 px）
// 双对数坐标；各温度实验与拟合线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 680
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 680 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1, 100000, 95, 860)
  let Y1(v) = lgmap(v, 25, 400, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((50, [50]), (100, [100]), (200, [200]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((4500, 320), (8000, 260), (15000, 220), (60000, 160), (100000, 145))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((55, 300), (500, 220), (3000, 140), (20000, 95), (100000, 62))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dotted"))
  let c1_3 = ((35, 160), (100, 120), (300, 85), (1500, 58), (5000, 35))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt, dash: "dashed"))
  let c1_4 = ((55, 78), (300, 67), (1500, 48), (5000, 30))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.8pt, dash: "dashed"))
  for (qx, qy) in ((5000, 300), (10000, 260), (20000, 230), (30000, 250), (50000, 230), (70000, 200), (100000, 170), (100000, 160), (100000, 145), (15000, 230), (25000, 220), (70000, 175), (90000, 170),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.5, col: rgb("#d62728"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((60, 240), (80, 235), (110, 230), (400, 230), (1500, 165), (1700, 195), (2200, 170), (10000, 90), (15000, 95), (20000, 90), (50000, 70), (80000, 65),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((40, 150), (100, 115), (150, 112), (250, 122), (400, 95), (900, 90), (1200, 85), (20000, 63), (25000, 55), (30000, 45), (50000, 55),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 9.9, col: rgb("#b050a0"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((60, 70), (150, 68), (300, 65), (1200, 65), (1300, 52), (1500, 48), (2500, 40), (2600, 38), (4000, 32),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 9.2, col: rgb("#111111"), fill: none, t: 2.86pt)
  }
  txt(230, 180, [1Cr0.5Mo], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 656, [断裂时间，h], size: 12.3pt, fill: ink, anchor: "center")
  txt(30, 320, [应力，MPa], size: 12.3pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 260, 470, 580, (("o", rgb("#d62728"), [500°C 实验]), ("line", rgb("#d62728"), [500°C 拟合]), ("x", rgb("#1f4e9c"), [550°C 实验]), ("dot", rgb("#1f4e9c"), [550°C 拟合]), ("+", rgb("#b050a0"), [600°C 实验]), ("dash", rgb("#b050a0"), [600°C 拟合]), ("d", rgb("#111111"), [650°C 实验]), ("dash", rgb("#111111"), [650°C 拟合])), size: 8.3pt)
})
