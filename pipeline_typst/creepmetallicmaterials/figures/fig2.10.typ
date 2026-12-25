// ============================================================
// 图 2.10 纯镍稳态蠕变速率随温度变化（六个应力）
// 原图：figures/fig2.10.png（1064×698 px）
// 半对数坐标；右侧为图例。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1064
#let H = 698
#let k = kit(W, H, wcm: 14.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.5cm, height: 698 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 220, 670, 135, 735)
  let Y1(v) = lgmap(v, 5e-07, 0.001, 582, 0)
  // 坐标框与刻度
  ln((135, 0), (735, 0), stroke: st(ink, 0.75pt))
  ln((735, 0), (735, 582), stroke: st(ink, 0.75pt))
  ln((135, 582), (735, 582), stroke: st(ink, 0.75pt))
  ln((135, 0), (135, 582), stroke: st(ink, 0.75pt))
  for (v, lab) in ((300, [300]), (400, [400]), (500, [500]), (600, [600]),) {
    let px = X1(v)
    ln((px, 582), (px, 582 + 6), stroke: st(ink, 0.75pt))
    txt(px, 582 + 18, lab, size: 9.6pt)
  }
  for (v, lab) in ((1e-06, [$10^(-6)$]), (1e-05, [$10^(-5)$]), (0.0001, [$10^(-4)$]),) {
    let py = Y1(v)
    ln((135, py), (135 - 6, py), stroke: st(ink, 0.75pt))
    txt(135 - 10, py, lab, size: 9.6pt, anchor: "east")
  }
  let c1_1 = ((500, 4e-06), (530, 1.2e-05), (560, 3e-05), (600, 8e-05), (635, 0.00025))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt))
  let c1_2 = ((380, 1e-05), (410, 4e-05), (440, 0.00012), (460, 0.00035))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c1_3 = ((350, 3e-05), (380, 8e-05), (410, 0.0002), (440, 0.0005))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  let c1_4 = ((300, 1.2e-05), (330, 4e-05), (360, 0.00012), (390, 0.0003))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  let c1_5 = ((320, 1e-05), (340, 2.5e-05), (360, 6e-05), (380, 0.00015))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt))
  let c1_6 = ((240, 6e-06), (270, 2e-05), (300, 7e-05), (330, 0.0002))
  pl(c1_6.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dotted"))
  for (qx, qy) in ((480, 1.1e-06), (500, 2e-06), (520, 4e-06), (535, 8e-06), (550, 7e-06), (560, 1.8e-05), (580, 3e-05), (600, 5e-05), (620, 0.00011), (640, 0.00014),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.5, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((410, 1.2e-06), (450, 4e-06), (465, 1e-05), (480, 3e-05), (495, 8e-05), (510, 4e-05), (530, 0.00015), (555, 0.0003),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((330, 1.5e-06), (390, 3e-06), (415, 5e-06), (450, 1e-05), (465, 4e-05), (480, 6e-05), (490, 0.0001),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.5, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((340, 4e-06), (360, 1.2e-05), (375, 7.5e-05), (400, 0.0002), (430, 0.0003),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((300, 3.5e-06), (315, 8e-06), (330, 1.7e-05), (350, 3e-05), (365, 7e-05), (380, 0.00025),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((250, 7e-07), (290, 1.5e-05), (310, 7e-05), (325, 0.0001), (335, 0.00014), (350, 0.0002), (360, 0.0004),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 8.5, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  txt(590, 60, [Ni], size: 12.3pt, fill: ink, anchor: "center", weight: "bold")
  txt(420, 672, [温度，°C], size: 10.8pt, fill: ink, anchor: "center")
  txt(26, 300, [蠕变速率，1/s], size: 10.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 752, 8, 1063, 565, (("o", rgb("#d62728"), [45 MPa 实验]), ("line", rgb("#d62728"), [45 MPa 模型]), ("x", rgb("#1f4e9c"), [72 MPa 实验]), ("dot", rgb("#1f4e9c"), [72 MPa 模型]), ("+", rgb("#b050a0"), [99 MPa 实验]), ("dash", rgb("#b050a0"), [99 MPa 模型]), ("x", rgb("#111111"), [153 MPa 实验]), ("dash", rgb("#111111"), [153 MPa 模型]), ("s", rgb("#1f4e9c"), [199 MPa 实验]), ("line", rgb("#1f4e9c"), [199 MPa 模型]), ("d", rgb("#b050a0"), [245 MPa 实验]), ("dot", rgb("#b050a0"), [245 MPa 模型])), size: 7.8pt)
})
