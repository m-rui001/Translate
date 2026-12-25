// ============================================================
// 图 12.3 Sanicro 25 700°C、200 MPa 应力—应变与蠕变速率—应变
// 原图：figures/fig12.3.png（1358×555 px）
// a 应力—应变；b 蠕变速率—应变。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 555
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 555 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 0.4, 80, 440)
  let Y1(v) = lmap(v, 0, 300, 400, 40)
  // 坐标框与刻度
  ln((80, 40), (440, 40), stroke: st(ink, 0.75pt))
  ln((440, 40), (440, 400), stroke: st(ink, 0.75pt))
  ln((80, 400), (440, 400), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 400), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let px = X1(v)
    ln((px, 400), (px, 400 + 6), stroke: st(ink, 0.75pt))
    txt(px, 400 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (50, [50]), (100, [100]), (150, [150]), (200, [200]), (250, [250]), (300, [300]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (0.03, 80), (0.06, 160), (0.08, 205), (0.1, 222), (0.15, 235), (0.2, 242), (0.3, 248), (0.4, 252))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dotted"))
  let c1_2 = ((0, 0), (0.03, 75), (0.06, 150), (0.08, 200), (0.1, 215), (0.15, 225), (0.2, 232), (0.3, 238), (0.4, 241))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dotted"))
  let c1_3 = ((0, 195), (0.05, 203), (0.1, 215), (0.15, 235), (0.2, 250), (0.3, 275), (0.4, 298))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt, dash: "dashed"))
  txt(110, 75, [Sanicro 25], size: 6.0pt, fill: ink, anchor: "center")
  txt(110, 100, [700°C], size: 6.0pt, fill: ink, anchor: "center")
  txt(110, 125, [200 MPa], size: 6.0pt, fill: ink, anchor: "center")
  txt(260, 454, [应变], size: 7.1pt, fill: ink, anchor: "center")
  txt(20, 220, [应力，MPa], size: 7.1pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 310, 340, 435, 395, (("dash", rgb("#1f4e9c"), [$M_(c l)$]), ("dot", rgb("#b050a0"), [$M_(c l) + M_r$]), ("dash", rgb("#d62728"), [真应力]),), size: 4.1pt)
  let X2(v) = lgmap(v, 0.01, 0.4, 720, 1080)
  let Y2(v) = lgmap(v, 1e-08, 0.01, 400, 40)
  // 坐标框与刻度
  ln((720, 40), (1080, 40), stroke: st(ink, 0.75pt))
  ln((1080, 40), (1080, 400), stroke: st(ink, 0.75pt))
  ln((720, 400), (1080, 400), stroke: st(ink, 0.75pt))
  ln((720, 40), (720, 400), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let px = X2(v)
    ln((px, 400), (px, 400 + 6), stroke: st(ink, 0.75pt))
    txt(px, 400 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((1e-08, [$10^(-8)$]), (1e-06, [$10^(-6)$]), (0.0001, [$10^(-4)$]), (0.01, [$10^(-2)$]),) {
    let py = Y2(v)
    ln((720, py), (720 - 6, py), stroke: st(ink, 0.75pt))
    txt(720 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0.01, 0.01), (0.02, 0.001), (0.04, 5e-05), (0.06, 5e-07), (0.08, 3e-08), (0.1, 2e-08), (0.2, 1e-07), (0.3, 5e-07), (0.4, 4e-06))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dashed"))
  let c2_2 = ((0.01, 0.001), (0.02, 0.0002), (0.04, 2e-06), (0.06, 5e-08), (0.2, 1.5e-08), (0.3, 8e-08), (0.4, 6e-07))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt))
  let c2_3 = ((0.01, 1e-08), (0.03, 1e-08), (0.05, 8e-08), (0.1, 8e-08), (0.15, 4e-07), (0.2, 1.2e-06), (0.25, 3e-06))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((0.03, 5e-07), (0.04, 1.2e-06), (0.05, 2.5e-07), (0.055, 1.5e-06), (0.06, 4e-07), (0.065, 2.5e-06), (0.07, 1.2e-06), (0.075, 4e-06), (0.08, 1.1e-06), (0.085, 1.5e-07), (0.09, 5e-06), (0.1, 2e-08), (0.12, 3e-08), (0.15, 1.5e-07), (0.2, 3e-07), (0.25, 2e-06), (0.3, 3e-07), (0.35, 4e-07), (0.4, 9e-07),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 3.1, col: rgb("#111111"), fill: none, t: 1.17pt)
  }
  txt(830, 75, [Sanicro 25], size: 6.0pt, fill: ink, anchor: "center")
  txt(830, 100, [700°C], size: 6.0pt, fill: ink, anchor: "center")
  txt(830, 125, [200 MPa], size: 6.0pt, fill: ink, anchor: "center")
  txt(900, 454, [应变], size: 7.1pt, fill: ink, anchor: "center")
  txt(650, 220, [蠕变速率，1/s], size: 7.1pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 930, 40, 1075, 150, (("dash", rgb("#1f4e9c"), [$M_(c l)$]), ("line", rgb("#b050a0"), [$M_(c l) + M_r$]), ("dash", rgb("#d62728"), [实验]),), size: 4.4pt)
})
