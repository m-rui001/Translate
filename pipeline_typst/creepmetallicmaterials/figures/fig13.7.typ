// ============================================================
// 图 13.7 多轴延性因子—应力三轴度关系
// 原图：figures/fig13.7.png（1358×572 px）
// a 含实验数据；b 模型曲线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 572
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 572 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 1.6, 80, 600)
  let Y1(v) = lmap(v, 0, 3, 480, 40)
  // 坐标框与刻度
  ln((80, 40), (600, 40), stroke: st(ink, 0.75pt))
  ln((600, 40), (600, 480), stroke: st(ink, 0.75pt))
  ln((80, 480), (600, 480), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 480), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.4, [0.4]), (0.8, [0.8]), (1.2, [1.2]), (1.6, [1.6]),) {
    let px = X1(v)
    ln((px, 480), (px, 480 + 6), stroke: st(ink, 0.75pt))
    txt(px, 480 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (0.5, [0.5]), (1, [1]), (1.5, [1.5]), (2, [2]), (2.5, [2.5]), (3, [3]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0, 1), (0.2, 0.72), (0.4, 0.55), (0.6, 0.45), (0.8, 0.38), (1, 0.34), (1.2, 0.31), (1.4, 0.29), (1.6, 0.27))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 2.0pt))
  let c1_2 = ((0, 1), (0.2, 0.78), (0.4, 0.6), (0.6, 0.48), (0.8, 0.4), (1, 0.35), (1.2, 0.31), (1.4, 0.29), (1.6, 0.27))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dotted"))
  let c1_3 = ((0, 1), (0.2, 0.84), (0.4, 0.68), (0.6, 0.55), (0.8, 0.46), (1, 0.4), (1.2, 0.36), (1.4, 0.33), (1.6, 0.3))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dotted"))
  let c1_4 = ((0, 1), (0.2, 0.88), (0.4, 0.74), (0.6, 0.61), (0.8, 0.51), (1, 0.44), (1.2, 0.39), (1.4, 0.36), (1.6, 0.33))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt, dash: "dashed"))
  for (qx, qy) in ((0, 1.25), (0.12, 0.9), (0.25, 0.75), (0.4, 0.62), (0.55, 0.55), (0.7, 0.48), (0.85, 0.42), (1, 0.38), (1.15, 0.35), (1.3, 0.33), (1.45, 0.31),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((0.15, 1), (0.3, 0.8), (0.45, 0.68), (0.6, 0.58), (0.75, 0.5), (0.9, 0.45), (1.05, 0.4), (1.2, 0.36),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.1, col: rgb("#1f4e9c"), fill: none, t: 2.47pt)
  }
  for (qx, qy) in ((0.2, 1.15), (0.35, 0.9), (0.5, 0.75), (0.65, 0.65), (0.8, 0.57), (0.95, 0.5), (1.1, 0.45), (1.25, 0.4),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.2, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  txt(340, 536, [应力 triaxiality, $sigma_h / sigma_e$], size: 8.3pt, fill: ink, anchor: "center")
  txt(25, 260, [延性因子], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(340, 555, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 380, 330, 590, 420, (("line", rgb("#111111"), [模型]), ("o", rgb("#d62728"), [实验]),), size: 5.2pt)
  let X2(v) = lmap(v, 0, 1.6, 760, 1280)
  let Y2(v) = lmap(v, 0, 3, 480, 40)
  // 坐标框与刻度
  ln((760, 40), (1280, 40), stroke: st(ink, 0.75pt))
  ln((1280, 40), (1280, 480), stroke: st(ink, 0.75pt))
  ln((760, 480), (1280, 480), stroke: st(ink, 0.75pt))
  ln((760, 40), (760, 480), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.4, [0.4]), (0.8, [0.8]), (1.2, [1.2]), (1.6, [1.6]),) {
    let px = X2(v)
    ln((px, 480), (px, 480 + 6), stroke: st(ink, 0.75pt))
    txt(px, 480 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (0.5, [0.5]), (1, [1]), (1.5, [1.5]), (2, [2]), (2.5, [2.5]), (3, [3]),) {
    let py = Y2(v)
    ln((760, py), (760 - 6, py), stroke: st(ink, 0.75pt))
    txt(760 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0, 1), (0.2, 0.72), (0.4, 0.55), (0.6, 0.45), (0.8, 0.38), (1, 0.34), (1.2, 0.31), (1.4, 0.29), (1.6, 0.27))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 2.0pt))
  let c2_2 = ((0, 1), (0.2, 0.78), (0.4, 0.6), (0.6, 0.48), (0.8, 0.4), (1, 0.35), (1.2, 0.31), (1.4, 0.29), (1.6, 0.27))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dotted"))
  let c2_3 = ((0, 1), (0.2, 0.84), (0.4, 0.68), (0.6, 0.55), (0.8, 0.46), (1, 0.4), (1.2, 0.36), (1.4, 0.33), (1.6, 0.3))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dotted"))
  let c2_4 = ((0, 1), (0.2, 0.88), (0.4, 0.74), (0.6, 0.61), (0.8, 0.51), (1, 0.44), (1.2, 0.39), (1.4, 0.36), (1.6, 0.33))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt, dash: "dashed"))
  txt(1020, 536, [应力 triaxiality, $sigma_h / sigma_e$], size: 8.3pt, fill: ink, anchor: "center")
  txt(675, 260, [延性因子], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1020, 555, [b], size: 8.3pt, fill: ink, anchor: "center")
})
