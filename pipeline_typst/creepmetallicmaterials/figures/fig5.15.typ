// ============================================================
// 图 5.15 Cu 820°C 七个应力下非稳态蠕变模型曲线
// 原图：figures/fig5.15.png（1358×627 px）
// a 应变—时间；b 应变速率—时间。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 627
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 627 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 0.001, 1, 90, 650)
  let Y1(v) = lgmap(v, 0.0001, 0.1, 540, 50)
  // 坐标框与刻度
  ln((90, 50), (650, 50), stroke: st(ink, 0.75pt))
  ln((650, 50), (650, 540), stroke: st(ink, 0.75pt))
  ln((90, 540), (650, 540), stroke: st(ink, 0.75pt))
  ln((90, 50), (90, 540), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.001, [$10^(-3)$]), (0.01, [$10^(-2)$]), (0.1, [$10^(-1)$]), (1, [$10^0$]),) {
    let px = X1(v)
    ln((px, 540), (px, 540 + 6), stroke: st(ink, 0.75pt))
    txt(px, 540 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.0001, [$10^(-4)$]), (0.001, [$10^(-3)$]), (0.01, [$10^(-2)$]), (0.1, [$10^(-1)$]),) {
    let py = Y1(v)
    ln((90, py), (90 - 6, py), stroke: st(ink, 0.75pt))
    txt(90 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0.1, 0.000200475), (1, 0.000448807))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.3pt))
  let c1_2 = ((0.01, 0.000200951), (0.1, 0.000504766), (1, 0.0013))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.3pt))
  let c1_3 = ((0.001, 0.0002), (0.01, 0.000563677), (0.1, 0.0016), (1, 0.0045))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.3pt))
  let c1_4 = ((0.001, 0.0004), (0.01, 0.0011), (0.1, 0.0032), (1, 0.009))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.3pt))
  let c1_5 = ((0.001, 0.001), (0.01, 0.0026), (0.1, 0.0069), (1, 0.0182))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.3pt))
  let c1_6 = ((0.001, 0.002), (0.01, 0.005), (0.1, 0.0126), (1, 0.0317))
  pl(c1_6.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.3pt))
  let c1_7 = ((0.001, 0.004), (0.01, 0.0092), (0.1, 0.021), (1, 0.0481))
  pl(c1_7.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.3pt))
  txt(260, 80, [Cu 820°C], size: 8.3pt, fill: ink, anchor: "center", weight: "bold")
  txt(360, 596, [时间，h], size: 8.3pt, fill: ink, anchor: "center")
  txt(30, 280, [应变], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(360, 612, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 330, 20, 560, 250, (("line", rgb("#d62728"), [0.1 MPa]), ("dot", rgb("#1f4e9c"), [0.22 MPa]), ("dash", rgb("#b050a0"), [0.46 MPa]), ("dash", rgb("#111111"), [1 MPa]), ("line", rgb("#1f4e9c"), [2.15 MPa]), ("dot", rgb("#b050a0"), [4.64 MPa]), ("dot", rgb("#111111"), [10 MPa])), size: 4.4pt)
  let X2(v) = lgmap(v, 0.001, 1, 760, 1320)
  let Y2(v) = lgmap(v, 1e-07, 0.01, 540, 50)
  // 坐标框与刻度
  ln((760, 50), (1320, 50), stroke: st(ink, 0.75pt))
  ln((1320, 50), (1320, 540), stroke: st(ink, 0.75pt))
  ln((760, 540), (1320, 540), stroke: st(ink, 0.75pt))
  ln((760, 50), (760, 540), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0.001, [$10^(-3)$]), (0.01, [$10^(-2)$]), (0.1, [$10^(-1)$]), (1, [$10^0$]),) {
    let px = X2(v)
    ln((px, 540), (px, 540 + 6), stroke: st(ink, 0.75pt))
    txt(px, 540 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((1e-07, [$10^(-7)$]), (1e-06, [$10^(-6)$]), (1e-05, [$10^(-5)$]), (0.0001, [$10^(-4)$]), (0.001, [$10^(-3)$]), (0.01, [$10^(-2)$]),) {
    let py = Y2(v)
    ln((760, py), (760 - 6, py), stroke: st(ink, 0.75pt))
    txt(760 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0.001, 6e-06), (0.01, 1.34323e-06), (0.1, 3.00712e-07))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.3pt))
  let c2_2 = ((0.001, 1.2e-05), (0.01, 2.68647e-06), (0.1, 6.01425e-07), (1, 1.34642e-07))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.3pt))
  let c2_3 = ((0.001, 3e-05), (0.01, 6.71616e-06), (0.1, 1.50356e-06), (1, 3.36606e-07))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.3pt))
  let c2_4 = ((0.001, 6e-05), (0.01, 1.34323e-05), (0.1, 3.00712e-06), (1, 6.73211e-07))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.3pt))
  let c2_5 = ((0.001, 0.00012), (0.01, 2.68647e-05), (0.1, 6.01425e-06), (1, 1.34642e-06))
  pl(c2_5.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.3pt))
  let c2_6 = ((0.001, 0.0002), (0.01, 4.47744e-05), (0.1, 1.00237e-05), (1, 2.24404e-06))
  pl(c2_6.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.3pt))
  let c2_7 = ((0.001, 0.0003), (0.01, 6.71616e-05), (0.1, 1.50356e-05), (1, 3.36606e-06))
  pl(c2_7.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.3pt))
  txt(1000, 80, [Cu 820°C], size: 8.3pt, fill: ink, anchor: "center", weight: "bold")
  txt(1040, 596, [时间，h], size: 8.3pt, fill: ink, anchor: "center")
  txt(700, 300, [应变速率，1/s], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1040, 612, [b], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 1070, 20, 1300, 250, (("line", rgb("#d62728"), [0.1 MPa]), ("dot", rgb("#1f4e9c"), [0.22 MPa]), ("dash", rgb("#b050a0"), [0.46 MPa]), ("dash", rgb("#111111"), [1 MPa]), ("line", rgb("#1f4e9c"), [2.15 MPa]), ("dot", rgb("#b050a0"), [4.64 MPa]), ("dot", rgb("#111111"), [10 MPa])), size: 4.1pt)
})
