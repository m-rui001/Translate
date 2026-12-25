// ============================================================
// 图 9.7 Zn22Al 位移/应变—温度关系
// 原图：figures/fig9.7.png（886×738 px）
// 各数据集与模型比较。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 738
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 738 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 100, 650, 95, 860)
  let Y1(v) = lmap(v, 10, 100, 640, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 640), stroke: st(ink, 0.75pt))
  ln((95, 640), (860, 640), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 640), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [100]), (200, [200]), (300, [300]), (400, [400]), (500, [500]), (600, [600]),) {
    let px = X1(v)
    ln((px, 640), (px, 640 + 6), stroke: st(ink, 0.75pt))
    txt(px, 640 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((20, [20]), (30, [30]), (40, [40]), (50, [50]), (60, [60]), (70, [70]), (80, [80]), (90, [90]), (100, [100]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  for (qx, qy) in ((125, 22), (125, 24), (125, 26), (125, 28), (125, 33), (125, 34), (125, 35), (400, 21), (400, 23), (400, 26), (400, 30), (400, 33), (400, 36), (400, 48), (400, 52), (400, 55), (400, 70),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((500, 16), (500, 16.5), (500, 20), (500, 22), (500, 23), (500, 27), (500, 32), (500, 40), (500, 50),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((600, 16), (600, 18), (600, 20), (600, 22), (600, 39), (600, 43),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.2, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((150, 25), (150, 34), (150, 38), (150, 72), (150, 85), (150, 89), (150, 91),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 8.2, col: rgb("#111111"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((200, 34), (200, 51), (200, 57), (200, 61), (200, 63), (200, 67), (200, 71),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 7.5, col: rgb("#1f4e9c"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((125, 50), (125, 66), (400, 50), (400, 54), (500, 53), (600, 52),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 7.8, col: rgb("#b050a0"), fill: none, t: 2.34pt)
  }
  txt(600, 695, [温度（°C）], size: 11.8pt, fill: ink, anchor: "center")
  txt(24, 350, [位移/应变 $C_s$，$mu$m], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 165, 220, 470, 480, (("o", rgb("#d62728"), [400°C Ayensu(1996)]), ("x", rgb("#1f4e9c"), [500°C Ayensu(1996)]), ("+", rgb("#b050a0"), [600°C Ayensu(1996)]), ("*", rgb("#111111"), [150°C Pettersson (2010)]), ("s", rgb("#1f4e9c"), [200°C Pettersson (2010)]), ("d", rgb("#b050a0"), [125°C Sandstrom et al(2016)]), ("d", rgb("#111111"), [模型 Sandstrom et al(2016)])), size: 8.1pt)
})
