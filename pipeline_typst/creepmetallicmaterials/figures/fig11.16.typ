// ============================================================
// 图 11.16 空穴半径—形核循环数关系
// 原图：figures/fig11.16.png（1358×560 px）
// a 535°C ±0.64%；b 预蠕变 535°C ±0.83%。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 560
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 560 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 1600, 85, 400)
  let Y1(v) = lmap(v, 0, 1.5, 420, 40)
  // 坐标框与刻度
  ln((85, 40), (400, 40), stroke: st(ink, 0.75pt))
  ln((400, 40), (400, 420), stroke: st(ink, 0.75pt))
  ln((85, 420), (400, 420), stroke: st(ink, 0.75pt))
  ln((85, 40), (85, 420), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (500, [500]), (1000, [1000]), (1500, [1500]),) {
    let px = X1(v)
    ln((px, 420), (px, 420 + 6), stroke: st(ink, 0.75pt))
    txt(px, 420 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (0.5, [0.5]), (1, [1]), (1.5, [1.5]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0, 1.05), (200, 0.95), (500, 0.83), (800, 0.72), (1200, 0.58), (1450, 0.42), (1500, 0.25), (1480, 0.1), (1400, 0.03))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dotted"))
  let c1_2 = ((300, 1.4), (600, 1.22), (900, 1.04), (1200, 0.85), (1500, 0.66), (1600, 0.52))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dashed"))
  txt(230, 180, [1Cr0.5Mo LCF], size: 6.8pt, fill: ink, anchor: "center")
  txt(230, 215, [535°C ±0.64%], size: 6.8pt, fill: ink, anchor: "center")
  txt(240, 474, [形核循环], size: 7.5pt, fill: ink, anchor: "center")
  txt(22, 230, [空洞半径，$mu$m], size: 7.5pt, fill: ink, anchor: "center", angle: -90deg)
  txt(240, 490, [a], size: 7.5pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 300, 40, 560, 110, (("dot", rgb("#b050a0"), [时间相关长大]), ("dash", rgb("#d62728"), [应变 dep. growth])), size: 4.6pt)
  let X2(v) = lmap(v, 0, 700, 590, 905)
  let Y2(v) = lmap(v, 0, 1, 420, 40)
  // 坐标框与刻度
  ln((590, 40), (905, 40), stroke: st(ink, 0.75pt))
  ln((905, 40), (905, 420), stroke: st(ink, 0.75pt))
  ln((590, 420), (905, 420), stroke: st(ink, 0.75pt))
  ln((590, 40), (590, 420), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (100, [100]), (200, [200]), (300, [300]), (400, [400]), (500, [500]), (600, [600]),) {
    let px = X2(v)
    ln((px, 420), (px, 420 + 6), stroke: st(ink, 0.75pt))
    txt(px, 420 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (0.2, [0.2]), (0.4, [0.4]), (0.6, [0.6]), (0.8, [0.8]), (1, [1]),) {
    let py = Y2(v)
    ln((590, py), (590 - 6, py), stroke: st(ink, 0.75pt))
    txt(590 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0, 0.73), (100, 0.69), (200, 0.64), (300, 0.58), (400, 0.53), (500, 0.47), (600, 0.4), (650, 0.33), (660, 0.2), (680, 0.02))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dotted"))
  let c2_2 = ((0, 0.98), (150, 0.83), (300, 0.68), (450, 0.53), (600, 0.38), (680, 0.25), (650, 0.15), (560, 0.05), (480, 0.02))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dashed"))
  txt(730, 230, [1Cr0.5Mo LCF], size: 6.8pt, fill: ink, anchor: "center")
  txt(730, 260, [预蠕变], size: 6.8pt, fill: ink, anchor: "center")
  txt(730, 290, [535°C ±0.83%], size: 6.8pt, fill: ink, anchor: "center")
  txt(745, 474, [形核循环], size: 7.5pt, fill: ink, anchor: "center")
  txt(527, 230, [空洞半径，$mu$m], size: 7.5pt, fill: ink, anchor: "center", angle: -90deg)
  txt(745, 490, [b], size: 7.5pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 640, 40, 900, 110, (("dot", rgb("#b050a0"), [时间相关长大]), ("dash", rgb("#d62728"), [应变 dep. growth])), size: 4.6pt)
})
