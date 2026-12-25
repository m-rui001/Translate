// ============================================================
// 图 8.10 CuOFP 12% 冷加工蠕变应变—时间曲线
// 原图：figures/fig8.10.png（1359×575 px）
// a 75°C 205 MPa；b 75°C 192 MPa。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1359
#let H = 575
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 575 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 100, 85, 420)
  let Y1(v) = lmap(v, 0, 0.22, 430, 40)
  // 坐标框与刻度
  ln((85, 40), (420, 40), stroke: st(ink, 0.75pt))
  ln((420, 40), (420, 430), stroke: st(ink, 0.75pt))
  ln((85, 430), (420, 430), stroke: st(ink, 0.75pt))
  ln((85, 40), (85, 430), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (20, [20]), (40, [40]), (60, [60]), (80, [80]),) {
    let px = X1(v)
    ln((px, 430), (px, 430 + 6), stroke: st(ink, 0.75pt))
    txt(px, 430 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.05, [0.05]), (0.1, [0.1]), (0.15, [0.15]), (0.2, [0.2]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (1, 0.08), (5, 0.095), (20, 0.115), (40, 0.135), (60, 0.15), (80, 0.165), (95, 0.18))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt))
  for (qx, qy) in ((0.5, 0.02), (2, 0.06), (5, 0.075), (10, 0.08), (20, 0.09), (30, 0.105), (40, 0.12), (60, 0.14), (80, 0.155), (90, 0.168),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 3.1, col: rgb("#d62728"), fill: none, t: 1.30pt)
  }
  txt(260, 75, [12% CW, 75°C, 205MPa], size: 6.4pt, fill: ink, anchor: "center")
  txt(250, 486, [时间，h], size: 8.2pt, fill: ink, anchor: "center")
  txt(22, 230, [应变], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(250, 495, [a], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 270, 35, 415, 110, (("dot", rgb("#d62728"), [实验]), ("line", rgb("#b050a0"), [模型]),), size: 4.9pt)
  let X2(v) = lmap(v, 0, 28000, 570, 910)
  let Y2(v) = lmap(v, 0, 0.26, 430, 40)
  // 坐标框与刻度
  ln((570, 40), (910, 40), stroke: st(ink, 0.75pt))
  ln((910, 40), (910, 430), stroke: st(ink, 0.75pt))
  ln((570, 430), (910, 430), stroke: st(ink, 0.75pt))
  ln((570, 40), (570, 430), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (5000, [0.5]), (10000, [1.0]), (15000, [1.5]), (20000, [2.0]), (25000, [2.5]),) {
    let px = X2(v)
    ln((px, 430), (px, 430 + 6), stroke: st(ink, 0.75pt))
    txt(px, 430 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.05, [0.05]), (0.1, [0.1]), (0.15, [0.15]), (0.2, [0.2]), (0.25, [0.25]),) {
    let py = Y2(v)
    ln((570, py), (570 - 6, py), stroke: st(ink, 0.75pt))
    txt(570 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0, 0), (1000, 0.06), (5000, 0.095), (10000, 0.125), (15000, 0.155), (20000, 0.18), (25000, 0.21), (27000, 0.25))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt))
  for (qx, qy) in ((100, 0.005), (500, 0.035), (1500, 0.06), (3000, 0.075), (5000, 0.085), (8000, 0.1), (12000, 0.12), (16000, 0.145), (20000, 0.165), (24000, 0.19), (26000, 0.22),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 3.1, col: rgb("#d62728"), fill: none, t: 1.30pt)
  }
  txt(760, 75, [12% CW, 75°C, 192MPa], size: 6.4pt, fill: ink, anchor: "center")
  txt(740, 486, [时间，h    $times 10^4$], size: 8.2pt, fill: ink, anchor: "center")
  txt(510, 230, [应变], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(740, 495, [b], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 790, 35, 905, 110, (("dot", rgb("#d62728"), [实验]), ("line", rgb("#b050a0"), [模型]),), size: 4.9pt)
})
