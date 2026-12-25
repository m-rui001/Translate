// ============================================================
// 图 9.10 Zn22Al 130°C 蠕变速率—应力关系
// 原图：figures/fig9.10.png（886×705 px）
// 双对数坐标；2.5 μm 试验与模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 705
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 705 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 2, 250, 95, 860)
  let Y1(v) = lgmap(v, 1e-06, 0.1, 610, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 610), stroke: st(ink, 0.75pt))
  ln((95, 610), (860, 610), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 610), stroke: st(ink, 0.75pt))
  for (v, lab) in ((5, [5]), (10, [10]), (20, [20]), (50, [50]), (100, [100]), (200, [200]),) {
    let px = X1(v)
    ln((px, 610), (px, 610 + 6), stroke: st(ink, 0.75pt))
    txt(px, 610 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.0001, [$10^(-4)$]), (0.01, [$10^(-2)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((2, 2e-05), (3, 3e-05), (5, 5e-05), (8, 8e-05), (12, 0.00012), (20, 0.0002), (30, 0.0003), (50, 0.0005), (80, 0.0008), (120, 0.0012), (200, 0.002))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt))
  for (qx, qy) in ((2.2, 1.5e-06), (2.8, 2e-06), (3.5, 2.5e-06), (5, 5e-06), (8, 1.5e-05), (12, 4e-05), (20, 0.0002), (35, 0.0012), (50, 0.0015), (75, 0.0025), (100, 0.006), (120, 0.015), (140, 0.02), (160, 0.03), (180, 0.015),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.86pt)
  }
  txt(350, 110, [Zn22Al 130°C], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 666, [应力，MPa], size: 12.8pt, fill: ink, anchor: "center")
  txt(30, 320, [蠕变速率，1/s], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 450, 470, 850, 600, (("o", rgb("#d62728"), [2.5 $mu$m 实验]), ("line", rgb("#d62728"), [2.5 $mu$m 模型])), size: 9.4pt)
})
