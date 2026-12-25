// ============================================================
// 图 14.16 18Cr12CrNb (347H) 断裂曲线斜率与应力—时间关系
// 原图：figures/fig14.16.png（1358×680 px）
// a 斜率—断裂时间；b 应力—时间。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 680
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 680 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 10, 100000, 80, 430)
  let Y1(v) = lgmap(v, 2.5, 30, 580, 40)
  // 坐标框与刻度
  ln((80, 40), (430, 40), stroke: st(ink, 0.75pt))
  ln((430, 40), (430, 580), stroke: st(ink, 0.75pt))
  ln((80, 580), (430, 580), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 580), stroke: st(ink, 0.75pt))
  for (v, lab) in ((10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X1(v)
    ln((px, 580), (px, 580 + 6), stroke: st(ink, 0.75pt))
    txt(px, 580 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((3, [3]), (4, [4]), (5, [5]), (7, [7]), (9, [9]), (13, [13]), (20, [20]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((20, 23), (100, 17), (1000, 12), (10000, 8.8), (100000, 6.2))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((20, 19), (100, 14), (1000, 9.5), (10000, 6.4), (100000, 4.2))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dotted"))
  let c1_3 = ((20, 14), (100, 11), (1000, 7.8), (10000, 5.2), (100000, 3.6))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dashed"))
  let c1_4 = ((20, 10.5), (100, 7.8), (1000, 5.2), (10000, 3.6), (100000, 3.1))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.8pt, dash: "dashed"))
  txt(300, 130, [18Cr12CrNb (347H)], size: 6.0pt, fill: ink, anchor: "center")
  txt(300, 160, [600-750 °C], size: 6.0pt, fill: ink, anchor: "center")
  txt(240, 633, [断裂时间，h], size: 6.9pt, fill: ink, anchor: "center")
  txt(20, 310, [断裂曲线斜率，m], size: 6.9pt, fill: ink, anchor: "center", angle: -90deg)
  txt(240, 655, [a], size: 6.9pt, fill: ink, anchor: "center")
  let X2(v) = lgmap(v, 10, 100000, 720, 1150)
  let Y2(v) = lgmap(v, 25, 300, 580, 40)
  // 坐标框与刻度
  ln((720, 40), (1150, 40), stroke: st(ink, 0.75pt))
  ln((1150, 40), (1150, 580), stroke: st(ink, 0.75pt))
  ln((720, 580), (1150, 580), stroke: st(ink, 0.75pt))
  ln((720, 40), (720, 580), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]),) {
    let px = X2(v)
    ln((px, 580), (px, 580 + 6), stroke: st(ink, 0.75pt))
    txt(px, 580 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((30, [30]), (50, [50]), (100, [100]), (200, [200]),) {
    let py = Y2(v)
    ln((720, py), (720 - 6, py), stroke: st(ink, 0.75pt))
    txt(720 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((20, 190), (100, 155), (1000, 105), (10000, 60), (30000, 35))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c2_2 = ((20, 260), (100, 210), (1000, 140), (10000, 80), (40000, 55))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dotted"))
  let c2_3 = ((20, 230), (100, 190), (1000, 128), (10000, 72), (40000, 48))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dotted"))
  txt(920, 130, [347H, 700°C], size: 7.1pt, fill: ink, anchor: "center", weight: "bold")
  txt(920, 633, [时间，h], size: 6.9pt, fill: ink, anchor: "center")
  txt(660, 310, [应力，MPa], size: 6.9pt, fill: ink, anchor: "center", angle: -90deg)
  txt(920, 655, [b], size: 6.9pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 760, 180, 1050, 310, (("line", rgb("#d62728"), [位错硬化]), ("dot", rgb("#1f4e9c"), [+ 析出硬化]), ("dot", rgb("#b050a0"), [+ 固溶硬化]),), size: 5.0pt)
})
