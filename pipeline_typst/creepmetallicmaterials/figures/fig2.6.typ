// ============================================================
// 图 2.6 铝的攀移增强因子随应力变化（六个温度）
// 原图：figures/fig2.6.png（886×692 px）
// 半对数坐标；空心标记 gclimb，同色线 fclglide。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 692
#let k = kit(W, H, wcm: 13.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 13.2cm, height: 692 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 35, 115, 870)
  let Y1(v) = lgmap(v, 1, 8e+06, 592, 8)
  // 坐标框与刻度
  ln((115, 8), (870, 8), stroke: st(ink, 0.75pt))
  ln((870, 8), (870, 592), stroke: st(ink, 0.75pt))
  ln((115, 592), (870, 592), stroke: st(ink, 0.75pt))
  ln((115, 8), (115, 592), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (5, [5]), (10, [10]), (15, [15]), (20, [20]), (25, [25]), (30, [30]), (35, [35]),) {
    let px = X1(v)
    ln((px, 592), (px, 592 + 6), stroke: st(ink, 0.75pt))
    txt(px, 592 + 18, lab, size: 10.5pt)
  }
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]), (1e+06, [$10^6$]),) {
    let py = Y1(v)
    ln((115, py), (115 - 6, py), stroke: st(ink, 0.75pt))
    txt(115 - 10, py, lab, size: 10.5pt, anchor: "east")
  }
  let c1_1 = ((24, 2034.1454), (25.5, 5649.2657), (27, 16730.2334), (28.5, 52833.8185), (30, 177918.8652), (31.5, 638898.6935), (33, 2.44648e+06), (34, 6.20557e+06))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt))
  let c1_2 = ((12, 1.0589), (15, 1.8698), (18, 6.0724), (21, 36.2679), (24, 398.3667), (27, 8047.1667), (30, 298953.0579), (33, 2.0425e+07))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c1_3 = ((8, 1.085), (11, 1.5424), (14, 2.8944), (17, 7.1701), (20, 23.4468), (23, 101.2146), (26, 576.7704), (29, 4338.7337), (32, 43084.6927))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  let c1_4 = ((5, 1.0864), (8, 1.0209), (11, 1.3932), (14, 2.7606), (17, 7.9433), (20, 33.1894), (23, 201.3724), (26, 1774.1895))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  let c1_5 = ((4, 2.2278), (8, 1.0614), (12, 1.18), (16, 3.0611), (20, 18.53), (24, 261.743), (28, 8627.302), (32, 663552.0573))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt))
  let c1_6 = ((2, 2.2909), (6, 1.0965), (10, 1.0965), (14, 2.2909), (18, 10), (22, 91.2011), (26, 1737.8008), (30, 69183.0971), (33, 1.77828e+06))
  pl(c1_6.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dotted"))
  for (qx, qy) in ((24, 2034.1454), (25.5, 5649.2657), (27, 16730.2334), (28.5, 52833.8185), (30, 177918.8652), (31.5, 638898.6935), (33, 2.44648e+06), (34, 6.20557e+06),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((12, 1.0589), (15, 1.8698), (18, 6.0724), (20, 18.6811), (23, 167.48), (25, 1013.9184), (27, 8047.1667), (29, 83730.368), (31, 1.14215e+06), (32.5, 9.6834e+06),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((8, 1.085), (10.5, 1.4268), (13, 2.2753), (15.5, 4.4002), (18, 10.3191), (20.5, 29.3473), (23, 101.2146), (25.5, 423.3192), (28, 2147.0542), (30.5, 13205.8999),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.5, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((5.5, 1.0477), (8, 1.0209), (10.5, 1.289), (13, 2.1086), (15.5, 4.4694), (18, 12.2744), (20.5, 43.6767), (23, 201.3724), (25.5, 1202.9567),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((4, 2.2278), (7, 1.18), (10, 1.0066), (13, 1.3832), (16, 3.0611), (19, 10.9113), (22, 62.6434), (25, 579.2619), (28, 8627.302), (31, 206954.56),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((2, 2.2909), (5, 1.2303), (8, 1), (11, 1.2303), (14, 2.2909), (17, 6.4565), (20, 27.5423), (23, 177.8279), (26, 1737.8008), (29, 25703.9578), (32, 575439.9373),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 8.5, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  txt(500, 60, [Al], size: 13.4pt, fill: ink, anchor: "center", weight: "bold")
  txt(455, 672, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(22, 300, [攀移增强因子], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 125, 14, 395, 500, (("o", rgb("#d62728"), [gclimb 127°C]), ("line", rgb("#d62728"), [fclglide 127°C]), ("x", rgb("#1f4e9c"), [gclimb 227°C]), ("dot", rgb("#1f4e9c"), [fclglide 227°C]), ("+", rgb("#b050a0"), [gclimb 277°C]), ("dash", rgb("#b050a0"), [fclglide 277°C]), ("x", rgb("#111111"), [gclimb 327°C]), ("dash", rgb("#111111"), [fclglide 327°C]), ("s", rgb("#1f4e9c"), [gclimb 377°C]), ("line", rgb("#1f4e9c"), [fclglide 377°C]), ("d", rgb("#b050a0"), [gclimb 427°C]), ("dot", rgb("#b050a0"), [fclglide 427°C])), size: 8.3pt)
})
