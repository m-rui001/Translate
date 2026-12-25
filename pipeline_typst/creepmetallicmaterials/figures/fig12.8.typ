// ============================================================
// 图 12.8 Cu-OFP 断裂伸长率—温度关系
// 原图：figures/fig12.8.png（886×665 px）
// 半对数纵轴。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 665
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 665 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 50, 320, 95, 860)
  let Y1(v) = lgmap(v, 0.004, 1, 610, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 610), stroke: st(ink, 0.75pt))
  ln((95, 610), (860, 610), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 610), stroke: st(ink, 0.75pt))
  for (v, lab) in ((50, [50]), (100, [100]), (150, [150]), (200, [200]), (250, [250]), (300, [300]),) {
    let px = X1(v)
    ln((px, 610), (px, 610 + 6), stroke: st(ink, 0.75pt))
    txt(px, 610 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.005, [0.005]), (0.01, [0.01]), (0.05, [0.05]), (0.1, [0.1]), (0.5, [0.5]), (1, [1]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((60, 0.2), (100, 0.17), (140, 0.12), (180, 0.07), (220, 0.035), (260, 0.012), (275, 0.006), (300, 0.01), (315, 0.04), (320, 0.1))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 2.2pt))
  for (qx, qy) in ((73, 0.63), (75, 0.58), (77, 0.52), (76, 0.47), (74, 0.32), (113, 0.18), (115, 0.15), (117, 0.1), (144, 0.055), (146, 0.048), (148, 0.06), (178, 0.12), (180, 0.09), (182, 0.07), (184, 0.05), (186, 0.035), (188, 0.009), (215, 0.14), (218, 0.08), (220, 0.007), (219, 0.005), (252, 0.008), (254, 0.006), (256, 0.004),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.2, col: rgb("#d62728"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((73, 0.6), (75, 0.55), (77, 0.5), (113, 0.28), (115, 0.25), (145, 0.4), (177, 0.44), (180, 0.34), (218, 0.58), (220, 0.52), (252, 0.58), (254, 0.52), (300, 0.55), (302, 0.48),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  txt(480, 665, [温度，°C], size: 13.9pt, fill: ink, anchor: "center")
  txt(35, 320, [伸长率], size: 13.9pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 170, 360, 560, 560, (("line", rgb("#d62728"), [Cu-OF]), ("dash", rgb("#1f4e9c"), [Cu（50 ppm P）]), ("x", rgb("#d62728"), [Cu-OF 实验]), ("o", rgb("#1f4e9c"), [Cu-OFP 实验]),), size: 11.8pt)
})
