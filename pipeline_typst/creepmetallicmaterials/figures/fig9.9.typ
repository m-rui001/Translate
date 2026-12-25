// ============================================================
// 图 9.9 Zn22Al 190°C 蠕变速率—应力关系
// 原图：figures/fig9.9.png（886×700 px）
// 双对数坐标；试验与模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 700
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 700 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.4, 60, 95, 650)
  let Y1(v) = lgmap(v, 1e-07, 0.2, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (650, 35), stroke: st(ink, 0.75pt))
  ln((650, 35), (650, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (650, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.5, [0.5]), (1, [1]), (2, [2]), (5, [5]), (10, [10]), (20, [20]), (50, [50]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-06, [$10^(-6)$]), (0.0001, [$10^(-4)$]), (0.01, [$10^(-2)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0.5, 6e-05), (0.7, 8.4e-05), (1, 0.00012), (1.5, 0.00018), (2, 0.00024), (3, 0.00036), (4, 0.00048), (5, 0.0006), (7, 0.00084), (10, 0.0012), (15, 0.0018), (20, 0.0024), (30, 0.0036), (50, 0.006))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt))
  let c1_2 = ((0.5, 3.10579e-05), (0.7, 4.27557e-05), (1, 6e-05), (1.5, 8.81938e-05), (2, 0.000115912), (3, 0.000170379), (4, 0.000223928), (5, 0.000276804), (7, 0.000381061), (10, 0.000534751), (15, 0.000786028), (20, 0.001), (30, 0.0015), (50, 0.0025))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c1_3 = ((0.5, 1.81171e-05), (0.7, 2.49408e-05), (1, 3.5e-05), (1.5, 5.14464e-05), (2, 6.76155e-05), (3, 9.93878e-05), (4, 0.000130625), (5, 0.000161469), (7, 0.000222286), (10, 0.000311938), (15, 0.000458516), (20, 0.000602624), (30, 0.000885795), (50, 0.0014))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  for (qx, qy) in ((0.5, 1.2e-06), (0.7, 7e-07), (0.9, 2e-06), (1, 5e-06), (1.3, 5e-06), (1.5, 6e-06), (2, 1.5e-05), (3, 1.5e-05), (4, 8e-06), (5, 8e-06), (7, 1.5e-05), (10, 2e-05), (15, 5e-05), (20, 0.0002), (30, 0.02),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0.6, 3e-07), (0.9, 6e-07), (1.3, 4e-06), (1.6, 6e-06), (2.5, 6e-06), (3.5, 1.5e-05), (5, 3e-05), (8, 8e-05), (12, 0.00015), (20, 0.0004), (30, 0.0012), (40, 0.002),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0.5, 1.5e-07), (1, 6e-07), (1.5, 2e-06), (2, 5e-06), (3, 8e-06), (5, 2e-05), (8, 6e-05), (12, 0.00012), (20, 0.0003), (30, 0.0008), (45, 0.002),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.2, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  txt(190, 100, [Zn22Al 190°C], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(370, 660, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(24, 320, [蠕变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 660, 35, 875, 300, (("o", rgb("#d62728"), [1.3$mu$m 实验]), ("line", rgb("#d62728"), [1.3$mu$m 模型]), ("x", rgb("#1f4e9c"), [2.6$mu$m 实验]), ("dot", rgb("#1f4e9c"), [2.6$mu$m 模型]), ("+", rgb("#b050a0"), [3.9$mu$m 实验]), ("dash", rgb("#b050a0"), [3.9$mu$m 模型])), size: 6.6pt)
})
