// ============================================================
// 图 13.2 316H 断面收缩率与蠕变伸长率—应力关系
// 原图：figures/fig13.2.png（1358×596 px）
// a 断面收缩率；b 蠕变伸长率。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 596
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 596 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 25, 250, 80, 600)
  let Y1(v) = lmap(v, 0, 100, 500, 40)
  // 坐标框与刻度
  ln((80, 40), (600, 40), stroke: st(ink, 0.75pt))
  ln((600, 40), (600, 500), stroke: st(ink, 0.75pt))
  ln((80, 500), (600, 500), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 500), stroke: st(ink, 0.75pt))
  for (v, lab) in ((30, [30]), (40, [40]), (60, [60]), (100, [100]), (200, [200]),) {
    let px = X1(v)
    ln((px, 500), (px, 500 + 6), stroke: st(ink, 0.75pt))
    txt(px, 500 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  for (qx, qy) in ((38, 80), (42, 75), (48, 70), (55, 65), (60, 60), (65, 55), (72, 50), (80, 45), (90, 53), (100, 43), (110, 40), (130, 35), (150, 30), (180, 25), (200, 22), (230, 20),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((45, 62), (50, 58), (58, 52), (65, 48), (75, 45), (85, 42), (95, 38), (110, 35), (125, 32), (140, 30), (160, 28), (180, 25), (200, 22), (230, 20),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((55, 55), (65, 48), (75, 42), (90, 38), (105, 34), (120, 30), (140, 26), (160, 22), (180, 20), (210, 18),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.8, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((70, 50), (85, 45), (100, 40), (118, 45), (135, 38), (155, 55), (170, 35), (190, 52), (215, 42), (230, 48),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 8.5, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  txt(340, 115, [316H], size: 8.3pt, fill: ink, anchor: "center")
  txt(340, 145, [600-750°C], size: 8.3pt, fill: ink, anchor: "center")
  txt(340, 557, [应力，MPa], size: 8.6pt, fill: ink, anchor: "center")
  txt(25, 270, [断面收缩率，%], size: 8.6pt, fill: ink, anchor: "center", angle: -90deg)
  txt(340, 570, [a], size: 8.6pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 340, 45, 590, 170, (("o", rgb("#d62728"), [600°C]),), size: 5.2pt)
  let X2(v) = lgmap(v, 25, 250, 760, 1280)
  let Y2(v) = lmap(v, 0, 100, 500, 40)
  // 坐标框与刻度
  ln((760, 40), (1280, 40), stroke: st(ink, 0.75pt))
  ln((1280, 40), (1280, 500), stroke: st(ink, 0.75pt))
  ln((760, 500), (1280, 500), stroke: st(ink, 0.75pt))
  ln((760, 40), (760, 500), stroke: st(ink, 0.75pt))
  for (v, lab) in ((30, [30]), (40, [40]), (60, [60]), (100, [100]), (200, [200]),) {
    let px = X2(v)
    ln((px, 500), (px, 500 + 6), stroke: st(ink, 0.75pt))
    txt(px, 500 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (20, [20]), (40, [40]), (60, [60]), (80, [80]), (100, [100]),) {
    let py = Y2(v)
    ln((760, py), (760 - 6, py), stroke: st(ink, 0.75pt))
    txt(760 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  for (qx, qy) in ((38, 23), (42, 21), (48, 19), (55, 17), (60, 16), (65, 15), (72, 14), (80, 13), (90, 15), (100, 12), (110, 11), (130, 10), (150, 9), (180, 8), (200, 7), (230, 6),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 8.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((45, 18), (50, 17), (58, 15), (65, 14), (75, 13), (85, 12), (95, 11), (110, 10), (125, 9), (140, 8), (160, 8), (180, 7), (200, 6), (230, 6),) {
    marker(X2(qx), Y2(qy), shape: "x", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((55, 16), (65, 14), (75, 12), (90, 11), (105, 10), (120, 9), (140, 8), (160, 7), (180, 6), (210, 6),) {
    marker(X2(qx), Y2(qy), shape: "+", r: 8.8, col: rgb("#b050a0"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((70, 15), (85, 13), (100, 12), (118, 13), (135, 11), (155, 16), (170, 10), (190, 15), (215, 12), (230, 14),) {
    marker(X2(qx), Y2(qy), shape: "*", r: 8.5, col: rgb("#111111"), fill: none, t: 2.60pt)
  }
  txt(1020, 115, [316H], size: 8.3pt, fill: ink, anchor: "center")
  txt(1020, 145, [600-750°C], size: 8.3pt, fill: ink, anchor: "center")
  txt(1020, 557, [应力，MPa], size: 8.6pt, fill: ink, anchor: "center")
  txt(675, 270, [蠕变伸长率，%], size: 8.6pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1020, 570, [b], size: 8.6pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 1020, 45, 1270, 170, (("o", rgb("#d62728"), [600°C]),), size: 5.2pt)
})
