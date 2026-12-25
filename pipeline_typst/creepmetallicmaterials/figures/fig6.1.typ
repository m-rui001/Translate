// ============================================================
// 图 6.1 Al–Mg 合金蠕变速率—应力关系
// 原图：figures/fig6.1.png（886×792 px）
// 双对数坐标；各温度和含 Mg 量数据与模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 792
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 792 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 3, 100, 95, 860)
  let Y1(v) = lgmap(v, 1e-07, 0.1, 740, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 740), stroke: st(ink, 0.75pt))
  ln((95, 740), (860, 740), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 740), stroke: st(ink, 0.75pt))
  for (v, lab) in ((5, [5]), (10, [10]), (20, [20]), (50, [50]), (100, [100]),) {
    let px = X1(v)
    ln((px, 740), (px, 740 + 6), stroke: st(ink, 0.75pt))
    txt(px, 740 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-06, [$10^(-6)$]), (0.0001, [$10^(-4)$]), (0.01, [$10^(-2)$]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((4, 1.93094e-05), (6, 6.00929e-05), (10, 0.000251189), (15, 0.000781728), (20, 0.0017))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt))
  let c1_2 = ((4, 1.61142e-05), (6, 6.66085e-05), (10, 0.000398107), (15, 0.0016), (20, 0.0045))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt, dash: "dotted"))
  let c1_3 = ((10, 0.0013), (15, 0.0048), (20, 0.0124), (30, 0.0473))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dashed"))
  let c1_4 = ((5, 8.62331e-05), (8, 0.000620838), (12, 0.0034), (18, 0.0187), (25, 0.0744))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt))
  let c1_5 = ((10, 0.000630957), (15, 0.0032), (20, 0.0101), (30, 0.0511))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt))
  let c1_6 = ((3, 0.00029022), (4, 0.0016), (5, 0.0062), (6, 0.0186))
  pl(c1_6.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.4pt, dash: "dash-dotted"))
  for (qx, qy) in ((4, 2e-07), (5, 8e-07), (7, 4e-06), (10, 2e-05), (15, 9e-05), (20, 0.0003),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((4.2, 4e-07), (6, 2e-06), (10, 8e-06), (15, 3e-05), (25, 0.0003),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.5, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((10, 1e-05), (14, 5e-05), (20, 0.0003), (30, 0.002), (45, 0.008),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.5, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((5, 2e-06), (8, 1e-05), (12, 0.0001), (18, 0.0005), (25, 0.002), (35, 0.01),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 7.8, col: rgb("#111111"), fill: none, t: 2.47pt)
  }
  for (qx, qy) in ((3, 2e-07), (5, 2e-06), (10, 2e-05), (20, 0.0002), (30, 0.0004),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 7.8, col: rgb("#1f4e9c"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((3, 3e-05), (5, 8e-05), (8, 0.0002), (12, 0.003), (20, 0.008),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 8.2, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  txt(520, 90, [Al-Mg], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 784, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 400, [蠕变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 540, 400, 852, 730, (("o", rgb("#d62728"), [Al0.5Mg 实验 327°C]), ("line", rgb("#d62728"), [Al0.5Mg 模型 327°C]), ("x", rgb("#1f4e9c"), [Al1.09Mg 实验 327°C]), ("dot", rgb("#1f4e9c"), [Al1.09Mg 模型 327°C]), ("+", rgb("#b050a0"), [Al2.0Mg 实验 377°C]), ("dash", rgb("#b050a0"), [Al2.0Mg 模型 377°C]), ("*", rgb("#111111"), [Al3.25Mg 实验 327°C]), ("line", rgb("#111111"), [Al3.25Mg 模型 327°C]), ("s", rgb("#1f4e9c"), [Al5.0Mg 实验 330°C]), ("line", rgb("#1f4e9c"), [Al5.0Mg 模型 330°C]), ("o", rgb("#b050a0"), [Al 实验 330°C]), ("dashdot", rgb("#b050a0"), [Al 模型 330°C])), size: 7.9pt)
})
