// ============================================================
// 图 14.8 Super304H m 与 d²logR/dlogσ² —时间关系（PATS 1.3）
// 原图：figures/fig14.8.png（1358×622 px）
// a m—时间；b 二阶导数—时间。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 622
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 622 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.5, 200, 80, 430)
  let Y1(v) = lmap(v, 2.2, 14, 380, 40)
  // 坐标框与刻度
  ln((80, 40), (430, 40), stroke: st(ink, 0.75pt))
  ln((430, 40), (430, 380), stroke: st(ink, 0.75pt))
  ln((80, 380), (430, 380), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 380), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]),) {
    let px = X1(v)
    ln((px, 380), (px, 380 + 6), stroke: st(ink, 0.75pt))
    txt(px, 380 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((3, [3]), (4, [4]), (5, [5]), (6, [6]), (7, [7]), (8, [8]), (10, [10]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0.5, 13.5), (1, 11.5), (3, 8.2), (10, 5.5), (30, 4.3), (100, 3.4), (200, 3.1))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((0.5, 10.5), (1, 9), (3, 6.8), (10, 5), (30, 4.1), (100, 3.4), (200, 3))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((0.5, 8.8), (1, 7.6), (3, 5.8), (10, 4.4), (30, 3.8), (100, 3.2), (200, 2.9))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  let c1_4 = ((0.5, 7), (1, 6.2), (3, 5), (10, 4), (30, 3.4), (100, 2.9), (200, 2.6))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.7pt, dash: "dashed"))
  txt(330, 75, [Super304H], size: 7.1pt, fill: ink, anchor: "center")
  txt(330, 105, [PATS 1.3], size: 7.1pt, fill: ink, anchor: "center")
  txt(240, 434, [时间，kh], size: 7.1pt, fill: ink, anchor: "center")
  txt(20, 210, [m=dlog$sigma$/dlog$epsilon$], size: 7.1pt, fill: ink, anchor: "center", angle: -90deg)
  txt(240, 455, [a], size: 7.1pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 95, 40, 300, 160, (("line", rgb("#d62728"), [600°C NN]), ("dot", rgb("#1f4e9c"), [650°C NN]), ("dash", rgb("#b050a0"), [700°C NN]), ("dash", rgb("#111111"), [750°C NN]),), size: 4.6pt)
  let X2(v) = lgmap(v, 0.5, 200, 720, 1070)
  let Y2(v) = lmap(v, -50, 0, 380, 40)
  // 坐标框与刻度
  ln((720, 40), (1070, 40), stroke: st(ink, 0.75pt))
  ln((1070, 40), (1070, 380), stroke: st(ink, 0.75pt))
  ln((720, 380), (1070, 380), stroke: st(ink, 0.75pt))
  ln((720, 40), (720, 380), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1, [$10^0$]), (10, [$10^1$]), (100, [$10^2$]),) {
    let px = X2(v)
    ln((px, 380), (px, 380 + 6), stroke: st(ink, 0.75pt))
    txt(px, 380 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((-50, [-50]), (-40, [-40]), (-30, [-30]), (-20, [-20]), (-10, [-10]), (0, [0]),) {
    let py = Y2(v)
    ln((720, py), (720 - 6, py), stroke: st(ink, 0.75pt))
    txt(720 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0.5, -34), (1, -42), (3, -45), (8, -40), (20, -25), (50, -14), (100, -10), (200, -6))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c2_2 = ((0.5, -44), (1, -46), (3, -40), (8, -30), (20, -20), (50, -14), (100, -11), (200, -7))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c2_3 = ((0.5, -42), (1, -40), (3, -30), (8, -20), (20, -14), (50, -18), (100, -22), (200, -10))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dotted"))
  let c2_4 = ((0.5, -28), (1, -16), (3, -8), (8, -10), (20, -14), (50, -14), (100, -12), (200, -9))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.7pt, dash: "dashed"))
  txt(850, 75, [Super304H], size: 7.1pt, fill: ink, anchor: "center")
  txt(880, 434, [时间，kh], size: 7.1pt, fill: ink, anchor: "center")
  txt(650, 210, [$d^2 log sigma / d log epsilon^2$], size: 7.1pt, fill: ink, anchor: "center", angle: -90deg)
  txt(880, 455, [b], size: 7.1pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 900, 250, 1070, 370, (("line", rgb("#d62728"), [600°C NN]), ("dot", rgb("#1f4e9c"), [650°C NN]), ("dot", rgb("#b050a0"), [700°C NN]), ("dash", rgb("#111111"), [750°C NN]),), size: 4.6pt)
})
