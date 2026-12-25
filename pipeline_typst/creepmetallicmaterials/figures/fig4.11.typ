// ============================================================
// 图 4.11 Cu-OFP 75°C 175 MPa 蠕变试验
// 原图：figures/fig4.11.png（1358×595 px）
// a 蠕变应变—时间；b 蠕变速率—时间（双对数）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 595
#let k = kit(W, H, wcm: 13.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 13.5cm, height: 595 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 1200, 101, 660)
  let Y1(v) = lmap(v, 0, 0.3675, 459, 33)
  // 坐标框与刻度
  ln((101, 33), (660, 33), stroke: st(ink, 0.75pt))
  ln((660, 33), (660, 459), stroke: st(ink, 0.75pt))
  ln((101, 459), (660, 459), stroke: st(ink, 0.75pt))
  ln((101, 33), (101, 459), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (300, [300]), (600, [600]), (900, [900]), (1200, [1200]),) {
    let px = X1(v)
    ln((px, 459), (px, 459 + 6), stroke: st(ink, 0.75pt))
    txt(px, 459 + 18, lab, size: 7.0pt)
  }
  for (v, lab) in ((0.07, [0.07]), (0.14, [0.14]), (0.21, [0.21]), (0.28, [0.28]),) {
    let py = Y1(v)
    ln((101, py), (101 - 6, py), stroke: st(ink, 0.75pt))
    txt(101 - 10, py, lab, size: 7.0pt, anchor: "east")
  }
  let c1_1 = ((0, 0.13), (30, 0.1486), (60, 0.1582), (90, 0.1659), (120, 0.1727), (150, 0.1788), (180, 0.1845), (210, 0.1897), (240, 0.1947), (270, 0.1995), (300, 0.204), (330, 0.2084), (360, 0.2126), (390, 0.2166), (420, 0.2206), (450, 0.2244), (480, 0.2281), (510, 0.2317), (540, 0.2353), (570, 0.2388), (600, 0.2422), (630, 0.2455), (660, 0.2488), (690, 0.252), (720, 0.2551), (750, 0.2582), (780, 0.2613), (810, 0.2643), (840, 0.2672), (870, 0.2702), (900, 0.273), (930, 0.2759), (960, 0.2787), (990, 0.2815), (1020, 0.2842), (1050, 0.2869), (1080, 0.2896), (1110, 0.2922), (1140, 0.2948), (1170, 0.2974), (1200, 0.3))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dotted"))
  let c1_2 = ((0, 0.14), (30, 0.1645), (60, 0.1747), (90, 0.1824), (120, 0.189), (150, 0.1948), (180, 0.2), (210, 0.2048), (240, 0.2093), (270, 0.2135), (300, 0.2175), (330, 0.2213), (360, 0.2249), (390, 0.2284), (420, 0.2317), (450, 0.2349), (480, 0.238), (510, 0.241), (540, 0.244), (570, 0.2468), (600, 0.2496), (630, 0.2523), (660, 0.255), (690, 0.2575), (720, 0.2601), (750, 0.2625), (780, 0.265), (810, 0.2673), (840, 0.2697), (870, 0.272), (900, 0.2742), (930, 0.2765), (960, 0.2786), (990, 0.2808), (1020, 0.2829), (1050, 0.285), (1080, 0.287), (1110, 0.2891), (1140, 0.2911), (1170, 0.2931), (1200, 0.295))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt))
  txt(220, 80, [Cu-OFP 75°C], size: 9.0pt, fill: ink, anchor: "center", weight: "bold")
  txt(380, 520, [时间，h], size: 8.2pt, fill: ink, anchor: "center")
  txt(22, 240, [应变], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(380.5, 579, [a)], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 340, 330, 650, 425, (("dot", rgb("#d62728"), [实验]), ("line", rgb("#b050a0"), [模型])), size: 6.3pt)
  let X2(v) = lgmap(v, 1, 1200, 775, 1330)
  let Y2(v) = lgmap(v, 1e-09, 1e-06, 459, 33)
  // 坐标框与刻度
  ln((775, 33), (1330, 33), stroke: st(ink, 0.75pt))
  ln((1330, 33), (1330, 459), stroke: st(ink, 0.75pt))
  ln((775, 459), (1330, 459), stroke: st(ink, 0.75pt))
  ln((775, 33), (775, 459), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]),) {
    let px = X2(v)
    ln((px, 459), (px, 459 + 6), stroke: st(ink, 0.75pt))
    txt(px, 459 + 18, lab, size: 7.0pt)
  }
  for (v, lab) in ((1e-08, [$10^(-8)$]), (1e-07, [$10^(-7)$]), (1e-06, [$10^(-6)$]),) {
    let py = Y2(v)
    ln((775, py), (775 - 6, py), stroke: st(ink, 0.75pt))
    txt(775 - 10, py, lab, size: 7.0pt, anchor: "east")
  }
  let c2_1 = ((10, 8e-07), (30, 2.8e-07), (100, 1e-07), (300, 6e-08), (1000, 5e-08))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dotted"))
  let c2_2 = ((3, 9e-07), (10, 5e-07), (30, 1.8e-07), (100, 7e-08), (300, 3.5e-08), (1000, 2.8e-08))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt))
  txt(900, 200, [75°C, 175MPa], size: 8.2pt, fill: ink, anchor: "center")
  txt(1050, 520, [时间，h], size: 8.2pt, fill: ink, anchor: "center")
  txt(700, 240, [应变速率，1/s], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1052.5, 579, [b)], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 1050, 40, 1325, 130, (("dot", rgb("#d62728"), [实验]), ("line", rgb("#b050a0"), [模型])), size: 6.3pt)
})
