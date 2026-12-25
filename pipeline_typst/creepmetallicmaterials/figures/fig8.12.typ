// ============================================================
// 图 8.12 CuOFP 24% 冷加工蠕变应变—时间曲线
// 原图：figures/fig8.12.png（1359×585 px）
// a 75°C 235 MPa；b 75°C 223 MPa。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1359
#let H = 585
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 585 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 180, 85, 420)
  let Y1(v) = lmap(v, 0, 0.14, 430, 40)
  // 坐标框与刻度
  ln((85, 40), (420, 40), stroke: st(ink, 0.75pt))
  ln((420, 40), (420, 430), stroke: st(ink, 0.75pt))
  ln((85, 430), (420, 430), stroke: st(ink, 0.75pt))
  ln((85, 40), (85, 430), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (50, [50]), (100, [100]), (150, [150]),) {
    let px = X1(v)
    ln((px, 430), (px, 430 + 6), stroke: st(ink, 0.75pt))
    txt(px, 430 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.05, [0.05]), (0.1, [0.1]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (20, 0.006), (60, 0.015), (100, 0.028), (130, 0.048), (150, 0.075), (165, 0.11), (172, 0.135))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt))
  for (qx, qy) in ((10, 0.003), (40, 0.01), (80, 0.02), (120, 0.035), (145, 0.06), (160, 0.085), (170, 0.11),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 3.1, col: rgb("#d62728"), fill: none, t: 1.30pt)
  }
  txt(250, 75, [24% CW, 75°C, 235MPa], size: 6.4pt, fill: ink, anchor: "center")
  txt(250, 486, [时间，h], size: 8.2pt, fill: ink, anchor: "center")
  txt(22, 230, [应变], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(250, 495, [a], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 265, 35, 415, 110, (("dot", rgb("#d62728"), [实验]), ("line", rgb("#b050a0"), [模型]),), size: 4.9pt)
  let X2(v) = lmap(v, 0, 8500, 570, 910)
  let Y2(v) = lmap(v, 0, 0.06, 430, 40)
  // 坐标框与刻度
  ln((570, 40), (910, 40), stroke: st(ink, 0.75pt))
  ln((910, 40), (910, 430), stroke: st(ink, 0.75pt))
  ln((570, 430), (910, 430), stroke: st(ink, 0.75pt))
  ln((570, 40), (570, 430), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (2000, [2000]), (4000, [4000]), (6000, [6000]), (8000, [8000]),) {
    let px = X2(v)
    ln((px, 430), (px, 430 + 6), stroke: st(ink, 0.75pt))
    txt(px, 430 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.01, [0.01]), (0.02, [0.02]), (0.03, [0.03]), (0.04, [0.04]), (0.05, [0.05]), (0.06, [0.06]),) {
    let py = Y2(v)
    ln((570, py), (570 - 6, py), stroke: st(ink, 0.75pt))
    txt(570 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0, 0.002), (2000, 0.006), (4000, 0.011), (6000, 0.019), (7000, 0.026), (8000, 0.04), (8300, 0.055))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt))
  for (qx, qy) in ((500, 0.003), (1500, 0.0055), (3000, 0.009), (4500, 0.014), (6000, 0.02), (7000, 0.027), (7800, 0.036), (8100, 0.048),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 3.1, col: rgb("#d62728"), fill: none, t: 1.30pt)
  }
  txt(740, 75, [24% CW, 75°C, 223MPa], size: 6.4pt, fill: ink, anchor: "center")
  txt(740, 486, [时间，h], size: 8.2pt, fill: ink, anchor: "center")
  txt(510, 230, [应变], size: 8.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(740, 495, [b], size: 8.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 760, 35, 905, 110, (("dot", rgb("#d62728"), [实验]), ("line", rgb("#b050a0"), [模型]),), size: 4.9pt)
})
