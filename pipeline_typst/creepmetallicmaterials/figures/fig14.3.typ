// ============================================================
// 图 14.3 321H m 值与 d²logR/dlogσ² —应力关系
// 原图：figures/fig14.3.png（1358×593 px）
// a m 值；b 二阶导数。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 593
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 593 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 10, 260, 80, 430)
  let Y1(v) = lmap(v, 2, 12, 380, 40)
  // 坐标框与刻度
  ln((80, 40), (430, 40), stroke: st(ink, 0.75pt))
  ln((430, 40), (430, 380), stroke: st(ink, 0.75pt))
  ln((80, 380), (430, 380), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 380), stroke: st(ink, 0.75pt))
  for (v, lab) in ((50, [50]), (100, [100]), (200, [200]),) {
    let px = X1(v)
    ln((px, 380), (px, 380 + 6), stroke: st(ink, 0.75pt))
    txt(px, 380 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((3, [3]), (4, [4]), (5, [5]), (7, [7]), (10, [10]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((10, 2.3), (20, 2.9), (50, 4), (100, 5), (105, 5.2), (150, 5.4), (200, 5.8), (230, 7.8), (260, 11.5))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((10, 2.2), (20, 2.8), (50, 3.9), (100, 4.7), (150, 4.9), (200, 5), (230, 6), (260, 10))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((10, 2.4), (20, 3.1), (50, 4.3), (100, 5.2), (150, 5.4), (200, 5.6), (230, 7), (260, 11))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  let c1_4 = ((10, 2.5), (20, 3.2), (50, 4.5), (100, 5.6), (150, 5.8), (200, 6), (230, 7.8), (260, 11.2))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.7pt, dash: "dashed"))
  let c1_5 = ((10, 2.6), (20, 3.4), (50, 4.8), (100, 5.9), (150, 5.95), (200, 5.8), (230, 6.8), (260, 10.5))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt))
  txt(280, 75, [321H], size: 7.2pt, fill: ink, anchor: "center")
  txt(240, 434, [应力，MPa], size: 7.2pt, fill: ink, anchor: "center")
  txt(20, 210, [m 值], size: 7.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(240, 455, [a], size: 7.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 95, 40, 300, 200, (("line", rgb("#d62728"), [550 预测]), ("dot", rgb("#1f4e9c"), [600 预测]), ("dash", rgb("#b050a0"), [650 预测]), ("dash", rgb("#111111"), [700 预测]), ("line", rgb("#1f4e9c"), [750 预测]),), size: 4.4pt)
  let X2(v) = lgmap(v, 10, 260, 720, 1070)
  let Y2(v) = lmap(v, -62, 2, 380, 40)
  // 坐标框与刻度
  ln((720, 40), (1070, 40), stroke: st(ink, 0.75pt))
  ln((1070, 40), (1070, 380), stroke: st(ink, 0.75pt))
  ln((720, 380), (1070, 380), stroke: st(ink, 0.75pt))
  ln((720, 40), (720, 380), stroke: st(ink, 0.75pt))
  for (v, lab) in ((50, [50]), (100, [100]), (200, [200]),) {
    let px = X2(v)
    ln((px, 380), (px, 380 + 6), stroke: st(ink, 0.75pt))
    txt(px, 380 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((-60, [-60]), (-50, [-50]), (-40, [-40]), (-30, [-30]), (-20, [-20]), (-10, [-10]), (0, [0]),) {
    let py = Y2(v)
    ln((720, py), (720 - 6, py), stroke: st(ink, 0.75pt))
    txt(720 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((10, -2), (20, -1), (50, 0), (100, 0), (150, -0.5), (200, -2), (230, -10), (250, -25), (260, -40))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c2_2 = ((10, -3), (20, -2), (50, -1), (100, -0.5), (150, -1.5), (200, -4), (230, -12), (250, -24), (260, -38))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c2_3 = ((10, -2.5), (20, -1.5), (50, -0.5), (100, 0), (150, -0.5), (200, -2), (230, -8), (250, -20), (260, -32))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  let c2_4 = ((10, -3), (20, -2), (50, -1), (100, -1), (150, -2), (200, -5), (230, -12), (250, -22), (260, -34))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.7pt, dash: "dashed"))
  let c2_5 = ((10, -3.5), (20, -2.5), (50, -1.5), (100, -1.5), (150, -2.5), (200, -6), (230, -14), (250, -24), (260, -36))
  pl(c2_5.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt))
  txt(850, 75, [321H], size: 7.2pt, fill: ink, anchor: "center")
  txt(880, 434, [应力，MPa], size: 7.2pt, fill: ink, anchor: "center")
  txt(640, 210, [$d^2 log R / d log sigma^2$], size: 7.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(880, 455, [b], size: 7.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 740, 40, 900, 200, (("line", rgb("#d62728"), [550 预测]), ("dot", rgb("#1f4e9c"), [600 预测]), ("dash", rgb("#b050a0"), [650 预测]), ("dash", rgb("#111111"), [700 预测]), ("line", rgb("#1f4e9c"), [750 预测]),), size: 4.4pt)
})
