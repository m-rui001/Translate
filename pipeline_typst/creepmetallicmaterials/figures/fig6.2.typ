// ============================================================
// 图 6.2 位错与溶质原子交互能随距离变化
// 原图：figures/fig6.2.png（886×668 px）
// 半对数坐标；四种交互能。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 668
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 668 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 5.2, 95, 860)
  let Y1(v) = lgmap(v, 0.0003, 0.5, 560, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 560), stroke: st(ink, 0.75pt))
  ln((95, 560), (860, 560), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 560), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (1, [1]), (2, [2]), (3, [3]), (4, [4]), (5, [5]),) {
    let px = X1(v)
    ln((px, 560), (px, 560 + 6), stroke: st(ink, 0.75pt))
    txt(px, 560 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.001, [$10^(-3)$]), (0.01, [$10^(-2)$]), (0.1, [$10^(-1)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  for (qx, qy) in ((0.04, 0.4), (0.25, 0.35), (0.5, 0.2), (0.75, 0.14), (1, 0.105), (1.25, 0.082), (1.5, 0.062), (1.75, 0.045), (2, 0.031), (2.25, 0.022), (2.5, 0.015), (2.75, 0.011), (3, 0.0078), (3.25, 0.0055), (3.5, 0.0042), (3.75, 0.0033), (4, 0.0026), (4.25, 0.002), (4.5, 0.0016), (5, 0.0011),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.5, col: rgb("#d62728"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((0.05, 0.065), (0.25, 0.055), (0.5, 0.042), (0.75, 0.032), (1, 0.025), (1.25, 0.02), (1.5, 0.0165), (1.75, 0.014), (2, 0.012), (2.25, 0.0115), (2.5, 0.012), (2.75, 0.013), (3, 0.011), (3.25, 0.0098), (3.5, 0.0088), (3.75, 0.0078), (4, 0.007), (4.25, 0.0062), (4.5, 0.0056), (5, 0.0046),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.2, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((0.25, 0.00072), (0.5, 0.0032), (1, 0.0048), (1.5, 0.0038), (2, 0.0027), (2.5, 0.0024), (3, 0.002), (3.5, 0.0017), (4, 0.0014), (4.5, 0.0012), (5, 0.001),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 9.5, col: rgb("#b050a0"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((0.05, 0.0082), (0.25, 0.0076), (0.5, 0.0068), (0.75, 0.0055), (1, 0.0045), (1.25, 0.0036), (1.5, 0.0026), (1.75, 0.0018), (2, 0.0013), (2.25, 0.0011), (2.5, 0.001), (2.75, 0.00088), (3, 0.00078), (3.5, 0.00064), (4, 0.00055), (4.5, 0.00048), (5, 0.0004),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 8.8, col: rgb("#111111"), fill: none, t: 2.86pt)
  }
  txt(470, 620, [$z \/ b$], size: 12.8pt, fill: ink, anchor: "center")
  txt(34, 310, [相互作用能 \/ (G $Omega$ / $delta, mu$)], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 570, 40, 850, 420, (("o", rgb("#d62728"), [$U^(e delta)$]), ("x", rgb("#1f4e9c"), [$U^(s delta)$]), ("+", rgb("#b050a0"), [$U^(e mu)$]), ("*", rgb("#111111"), [$U^(s mu)$])), size: 10.3pt)
})
