// ============================================================
// 图 11.2 1Cr0.5Mo 工业纯蠕变(CC) 总、塑性及弹性应变范围—裂纹萌生循环数
// 原图：figures/fig11.2.png（886×730 px）
// 双对数坐标；总、塑性、弹性。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 730
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 730 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 300, 4000, 95, 860)
  let Y1(v) = lgmap(v, 0.22, 2.6, 630, 40)
  // 坐标框与刻度
  ln((95, 40), (860, 40), stroke: st(ink, 0.75pt))
  ln((860, 40), (860, 630), stroke: st(ink, 0.75pt))
  ln((95, 630), (860, 630), stroke: st(ink, 0.75pt))
  ln((95, 40), (95, 630), stroke: st(ink, 0.75pt))
  for (v, lab) in ((500, [500]), (1000, [1000]), (2000, [2000]),) {
    let px = X1(v)
    ln((px, 630), (px, 630 + 6), stroke: st(ink, 0.75pt))
    txt(px, 630 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.3, [0.3]), (0.4, [0.4]), (0.5, [0.5]), (0.7, [0.7]), (1, [1]), (2, [2]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((310, 2.1), (500, 1.65), (1000, 1.15), (1800, 0.82), (3000, 0.55), (3800, 0.51))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 2.0pt))
  let c1_2 = ((310, 1.85), (500, 1.3), (1000, 0.82), (1800, 0.52), (3000, 0.3), (3800, 0.24))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 2.0pt, dash: "dotted"))
  let c1_3 = ((340, 0.47), (500, 0.45), (800, 0.42), (1800, 0.38), (3500, 0.33))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt, dash: "dashed"))
  for (qx, qy) in ((330, 2.15), (480, 1.55), (720, 1.1), (1750, 0.82), (3600, 0.52),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 11.9, col: rgb("#d62728"), fill: none, t: 3.64pt)
  }
  for (qx, qy) in ((330, 1.75), (480, 1.25), (720, 0.8), (1750, 0.5), (3700, 0.24),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 9.5, col: rgb("#1f4e9c"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((340, 0.47), (490, 0.45), (750, 0.42), (1750, 0.38), (3700, 0.33),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 11.2, col: rgb("#b050a0"), fill: none, t: 3.38pt)
  }
  txt(500, 110, [1Cr0.5Mo CC], size: 15.0pt, fill: ink, anchor: "center", weight: "bold")
  txt(470, 686, [至裂纹萌生的循环数], size: 12.8pt, fill: ink, anchor: "center")
  txt(28, 340, [总（塑性+弹性）应变范围，%], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 570, 55, 850, 310, (("o", rgb("#d62728"), [总]), ("x", rgb("#1f4e9c"), [塑性]), ("+", rgb("#b050a0"), [弹性])), size: 11.8pt)
})
