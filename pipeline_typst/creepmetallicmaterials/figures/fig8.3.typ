// ============================================================
// 图 8.3 AlZn 亚晶尺寸与位错密度随蠕变应变变化
// 原图：figures/fig8.3.png（1358×616 px）
// a 亚晶尺寸；b 位错密度。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 616
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 616 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 0.4, 95, 490)
  let Y1(v) = lmap(v, 0, 20, 480, 45)
  // 坐标框与刻度
  ln((95, 45), (490, 45), stroke: st(ink, 0.75pt))
  ln((490, 45), (490, 480), stroke: st(ink, 0.75pt))
  ln((95, 480), (490, 480), stroke: st(ink, 0.75pt))
  ln((95, 45), (95, 480), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]),) {
    let px = X1(v)
    ln((px, 480), (px, 480 + 6), stroke: st(ink, 0.75pt))
    txt(px, 480 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((5, [5]), (10, [10]), (15, [15]), (20, [20]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0.005, 16), (0.02, 12), (0.05, 10), (0.1, 9.8), (0.2, 9.8), (0.3, 9.8), (0.35, 9.8))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt, dash: "dotted"))
  for (qx, qy) in ((0.015, 15), (0.03, 13.5), (0.05, 13.3), (0.1, 12.8), (0.15, 13), (0.2, 8.2), (0.25, 7.8), (0.32, 8.5), (0.37, 11.7),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 7.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  txt(200, 80, [AlZn], size: 8.3pt, fill: ink, anchor: "center")
  txt(280, 536, [蠕变应变], size: 8.3pt, fill: ink, anchor: "center")
  txt(25, 260, [亚晶尺寸，$mu$m], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(280, 550, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 270, 35, 480, 130, (("+", rgb("#1f4e9c"), [实验]), ("dot", rgb("#d62728"), [模型]),), size: 5.8pt)
  let X2(v) = lmap(v, 0, 0.4, 700, 1050)
  let Y2(v) = lmap(v, 0, 14, 480, 45)
  // 坐标框与刻度
  ln((700, 45), (1050, 45), stroke: st(ink, 0.75pt))
  ln((1050, 45), (1050, 480), stroke: st(ink, 0.75pt))
  ln((700, 480), (1050, 480), stroke: st(ink, 0.75pt))
  ln((700, 45), (700, 480), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.05, [0.05]), (0.1, [0.1]), (0.15, [0.15]), (0.2, [0.2]), (0.25, [0.25]), (0.3, [0.3]), (0.35, [0.35]),) {
    let px = X2(v)
    ln((px, 480), (px, 480 + 6), stroke: st(ink, 0.75pt))
    txt(px, 480 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((2, [2]), (4, [4]), (6, [6]), (8, [8]), (10, [10]), (12, [12]), (14, [14]),) {
    let py = Y2(v)
    ln((700, py), (700 - 6, py), stroke: st(ink, 0.75pt))
    txt(700 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0, 4), (0.01, 9), (0.03, 10.5), (0.05, 10.8), (0.1, 10.8), (0.2, 10.8), (0.27, 10.8))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt, dash: "dotted"))
  for (qx, qy) in ((0.005, 2), (0.03, 8.2), (0.075, 8.7), (0.15, 9.3), (0.345, 7.5),) {
    marker(X2(qx), Y2(qy), shape: "+", r: 7.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  txt(860, 75, [AlZn], size: 8.3pt, fill: ink, anchor: "center")
  txt(880, 536, [蠕变应变], size: 8.3pt, fill: ink, anchor: "center")
  txt(642, 260, [位错密度，1/m²], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(880, 550, [b], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 870, 35, 1045, 130, (("+", rgb("#1f4e9c"), [实验]), ("dot", rgb("#d62728"), [模型]),), size: 5.8pt)
})
