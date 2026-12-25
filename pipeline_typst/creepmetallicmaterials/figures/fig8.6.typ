// ============================================================
// 图 8.6 CuOFP 位错间距与胞壁宽度随应变变化
// 原图：figures/fig8.6.png（1359×580 px）
// a 位错间距；b 胞壁宽度。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1359
#let H = 580
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 580 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 0.45, 85, 450)
  let Y1(v) = lmap(v, 0, 0.4, 430, 40)
  // 坐标框与刻度
  ln((85, 40), (450, 40), stroke: st(ink, 0.75pt))
  ln((450, 40), (450, 430), stroke: st(ink, 0.75pt))
  ln((85, 430), (450, 430), stroke: st(ink, 0.75pt))
  ln((85, 40), (85, 430), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let px = X1(v)
    ln((px, 430), (px, 430 + 6), stroke: st(ink, 0.75pt))
    txt(px, 430 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0.04, 0.35), (0.08, 0.18), (0.12, 0.09), (0.2, 0.04), (0.3, 0.025), (0.45, 0.018))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt, dash: "dotted"))
  for (qx, qy) in ((0.125, 0.048), (0.245, 0.013),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  txt(240, 486, [应变], size: 8.2pt, fill: ink, anchor: "center")
  txt(22, 230, [位错间距，$mu$m], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(240, 500, [a], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 250, 35, 440, 120, (("dot", rgb("#d62728"), [模型]), ("o", rgb("#1f4e9c"), [实验s]),), size: 5.3pt)
  let X2(v) = lmap(v, 0, 0.45, 610, 990)
  let Y2(v) = lmap(v, 0, 0.7, 430, 40)
  // 坐标框与刻度
  ln((610, 40), (990, 40), stroke: st(ink, 0.75pt))
  ln((990, 40), (990, 430), stroke: st(ink, 0.75pt))
  ln((610, 430), (990, 430), stroke: st(ink, 0.75pt))
  ln((610, 40), (610, 430), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let px = X2(v)
    ln((px, 430), (px, 430 + 6), stroke: st(ink, 0.75pt))
    txt(px, 430 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]), (0.5, [0.5]), (0.6, [0.6]), (0.7, [0.7]),) {
    let py = Y2(v)
    ln((610, py), (610 - 6, py), stroke: st(ink, 0.75pt))
    txt(610 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0.05, 0.55), (0.1, 0.38), (0.15, 0.27), (0.2, 0.18), (0.3, 0.12), (0.45, 0.1))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt, dash: "dotted"))
  for (qx, qy) in ((0.115, 0.2), (0.245, 0.115),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  txt(790, 486, [应变], size: 8.2pt, fill: ink, anchor: "center")
  txt(560, 230, [胞界宽度，$mu$m], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(790, 500, [b], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 790, 35, 985, 120, (("dot", rgb("#d62728"), [模型]), ("o", rgb("#1f4e9c"), [实验s]),), size: 5.3pt)
})
