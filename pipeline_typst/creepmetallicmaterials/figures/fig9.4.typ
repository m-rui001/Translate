// ============================================================
// 图 9.4 Zn22Al 190°C 蠕变速率—应力关系（不同晶粒尺寸）
// 原图：figures/fig9.4.png（886×870 px）
// 双对数坐标；1.3、2.6、3.9 μm 三组。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 870
#let k = kit(W, H, wcm: 12.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.0cm, height: 870 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1, 300, 95, 860)
  let Y1(v) = lgmap(v, 1e-08, 0.01, 760, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 760), stroke: st(ink, 0.75pt))
  ln((95, 760), (860, 760), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 760), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]),) {
    let px = X1(v)
    ln((px, 760), (px, 760 + 6), stroke: st(ink, 0.75pt))
    txt(px, 760 + 18, lab, size: 9.6pt)
  }
  for (v, lab) in ((1e-06, [$10^(-6)$]), (0.0001, [$10^(-4)$]), (0.01, [$10^(-2)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 9.6pt, anchor: "east")
  }
  for (qx, qy) in ((1.5, 4e-07), (2.2, 1e-06), (3, 1.5e-06), (4, 4e-06), (5, 6e-06), (6, 6e-06), (7.5, 1.5e-05), (9, 9e-06), (11, 2e-05), (15, 2e-05), (20, 8e-05), (30, 0.0003), (50, 0.0012), (70, 0.003), (100, 0.004),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((1.5, 5e-08), (2, 2e-07), (3, 4e-07), (4, 2e-06), (5, 1e-06), (6, 3e-06), (7, 7e-06), (8, 3e-06), (10, 1e-05), (15, 2e-05), (20, 3e-05), (30, 0.0001), (50, 0.0005), (70, 0.0015), (100, 0.003),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((1.5, 4e-08), (3, 1e-07), (4, 2.5e-07), (5, 1e-07), (6, 3e-07), (7, 8e-07), (8, 2e-07), (10, 1e-06), (15, 2.5e-06), (20, 4e-06), (30, 1.5e-05), (50, 8e-05), (70, 0.0002), (100, 0.0005), (150, 0.002), (200, 0.004),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.8, col: rgb("#b050a0"), fill: none, t: 3.12pt)
  }
  txt(250, 110, [Zn22Al 190°C], size: 13.2pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 817, [应力，MPa], size: 12.2pt, fill: ink, anchor: "center")
  txt(30, 400, [蠕变速率，1/s], size: 12.2pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 560, 470, 850, 740, (("o", rgb("#d62728"), [1.3 $mu$m]), ("x", rgb("#1f4e9c"), [2.6 $mu$m]), ("+", rgb("#b050a0"), [3.9 $mu$m])), size: 11.2pt)
})
