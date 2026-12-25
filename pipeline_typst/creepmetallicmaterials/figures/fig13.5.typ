// ============================================================
// 图 13.5 Cu-OF 与 Cu-OFP 断裂伸长率—温度关系
// 原图：figures/fig13.5.png（886×690 px）
// 半对数纵轴。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 690
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 690 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 50, 350, 100, 860)
  let Y1(v) = lgmap(v, 0.004, 1, 680, 35)
  // 坐标框与刻度
  ln((100, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 680), stroke: st(ink, 0.75pt))
  ln((100, 680), (860, 680), stroke: st(ink, 0.75pt))
  ln((100, 35), (100, 680), stroke: st(ink, 0.75pt))
  for (v, lab) in ((50, [50]), (100, [100]), (150, [150]), (200, [200]), (250, [250]), (300, [300]), (350, [350]),) {
    let px = X1(v)
    ln((px, 680), (px, 680 + 6), stroke: st(ink, 0.75pt))
    txt(px, 680 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.005, [0.005]), (0.01, [0.01]), (0.05, [0.05]), (0.1, [0.1]), (0.5, [0.5]), (1, [1]),) {
    let py = Y1(v)
    ln((100, py), (100 - 6, py), stroke: st(ink, 0.75pt))
    txt(100 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((50, 0.2), (100, 0.17), (140, 0.12), (170, 0.07), (200, 0.03), (230, 0.013), (260, 0.005), (285, 0.006), (300, 0.018), (320, 0.06), (350, 0.16))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 2.2pt))
  let c1_2 = ((50, 0.42), (100, 0.42), (150, 0.42), (200, 0.42), (250, 0.42), (300, 0.42), (350, 0.42))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 2.0pt, dash: "dashed"))
  for (qx, qy) in ((72, 0.7), (74, 0.62), (76, 0.55), (78, 0.5), (75, 0.32), (112, 0.17), (114, 0.13), (116, 0.1), (144, 0.056), (146, 0.045), (147, 0.06), (177, 0.11), (178, 0.085), (180, 0.07), (182, 0.05), (184, 0.035), (185, 0.009), (213, 0.1), (214, 0.12), (216, 0.07), (217, 0.008), (218, 0.006), (251, 0.007), (252, 0.005),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.8, col: rgb("#d62728"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((72, 0.6), (73, 0.58), (74, 0.55), (75, 0.5), (77, 0.45), (78, 0.42), (79, 0.4), (113, 0.27), (115, 0.25), (145, 0.39), (177, 0.42), (178, 0.38), (180, 0.33), (182, 0.27), (215, 0.58), (217, 0.55), (218, 0.52), (220, 0.48), (252, 0.58), (254, 0.55), (256, 0.52), (322, 0.16), (325, 0.15), (348, 0.55), (350, 0.52), (350, 0.32), (349, 0.29), (350, 0.26),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.8, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  txt(480, 715, [温度，°C], size: 15.0pt, fill: ink, anchor: "center")
  txt(35, 360, [伸长率], size: 15.0pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 360, 520, 600, (("line", rgb("#d62728"), [Cu-OF]), ("dash", rgb("#1f4e9c"), [Cu（50 ppm P）]), ("x", rgb("#d62728"), [Cu-OF 实验]), ("o", rgb("#1f4e9c"), [Cu-OFP 实验]),), size: 12.8pt)
})
