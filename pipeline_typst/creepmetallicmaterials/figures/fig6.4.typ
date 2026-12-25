// ============================================================
// 图 6.4 Al–Mg 合金蠕变速率—应力关系（双面板）
// 原图：figures/fig6.4.png（1358×615 px）
// a Al1.09Mg 与 Al2.0Mg；b Al3.25Mg 与 Al5.0Mg。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 615
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 615 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 2, 80, 88, 640)
  let Y1(v) = lgmap(v, 1e-08, 0.1, 510, 45)
  // 坐标框与刻度
  ln((88, 45), (640, 45), stroke: st(ink, 0.75pt))
  ln((640, 45), (640, 510), stroke: st(ink, 0.75pt))
  ln((88, 510), (640, 510), stroke: st(ink, 0.75pt))
  ln((88, 45), (88, 510), stroke: st(ink, 0.75pt))
  for (v, lab) in ((2, [2]), (5, [5]), (10, [10]), (20, [20]), (50, [50]),) {
    let px = X1(v)
    ln((px, 510), (px, 510 + 6), stroke: st(ink, 0.75pt))
    txt(px, 510 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((1e-06, [$10^(-6)$]), (0.0001, [$10^(-4)$]), (0.01, [$10^(-2)$]),) {
    let py = Y1(v)
    ln((88, py), (88 - 6, py), stroke: st(ink, 0.75pt))
    txt(88 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((2, 2.52383e-06), (5, 1.57739e-05), (10, 6.30957e-05), (20, 0.000252383), (50, 0.0016))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt))
  let c1_2 = ((2, 8.7469e-07), (5, 4.55141e-06), (10, 1.58489e-05), (20, 5.51892e-05), (50, 0.000287175))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_3 = ((10, 0.000398107), (20, 0.0018), (40, 0.0084), (60, 0.0205))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  let c1_4 = ((2, 9.39695e-07), (5, 1.33972e-05), (10, 0.0001), (20, 0.000746426))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt, dash: "dashed"))
  for (qx, qy) in ((3, 3e-08), (5, 2e-07), (8, 1e-06), (12, 5e-06), (18, 2e-05), (25, 8e-05), (35, 0.0004),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.5, col: rgb("#d62728"), fill: none, t: 2.47pt)
  }
  for (qx, qy) in ((3, 6e-08), (6, 5e-07), (10, 2e-06), (16, 8e-06), (25, 3e-05), (40, 0.0002),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.1, col: rgb("#1f4e9c"), fill: none, t: 2.47pt)
  }
  for (qx, qy) in ((15, 5e-06), (25, 3e-05), (38, 0.0002), (55, 0.0006),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.2, col: rgb("#b050a0"), fill: none, t: 2.47pt)
  }
  txt(360, 566, [应力，MPa], size: 8.3pt, fill: ink, anchor: "center")
  txt(30, 280, [蠕变速率，1/s], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(360, 595, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 360, 280, 640, 500, (("o", rgb("#d62728"), [Al1.09Mg 实验 327°C]), ("line", rgb("#d62728"), [Al1.09Mg 模型 327°C]), ("x", rgb("#1f4e9c"), [Al2.0Mg 实验 377°C]), ("dot", rgb("#1f4e9c"), [Al2.0Mg 模型 377°C]), ("+", rgb("#b050a0"), [Al3.25Mg 实验 327°C]), ("dash", rgb("#b050a0"), [Al3.25Mg 模型 327°C]), ("dash", rgb("#111111"), [纯 Al 模型 327°C])), size: 4.9pt)
  let X2(v) = lgmap(v, 2, 100, 760, 1315)
  let Y2(v) = lgmap(v, 1e-08, 0.1, 510, 45)
  // 坐标框与刻度
  ln((760, 45), (1315, 45), stroke: st(ink, 0.75pt))
  ln((1315, 45), (1315, 510), stroke: st(ink, 0.75pt))
  ln((760, 510), (1315, 510), stroke: st(ink, 0.75pt))
  ln((760, 45), (760, 510), stroke: st(ink, 0.75pt))
  for (v, lab) in ((2, [2]), (5, [5]), (10, [10]), (20, [20]), (50, [50]), (100, [100]),) {
    let px = X2(v)
    ln((px, 510), (px, 510 + 6), stroke: st(ink, 0.75pt))
    txt(px, 510 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((1e-06, [$10^(-6)$]), (0.0001, [$10^(-4)$]), (0.01, [$10^(-2)$]),) {
    let py = Y2(v)
    ln((760, py), (760 - 6, py), stroke: st(ink, 0.75pt))
    txt(760 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((5, 2.6141e-05), (10, 0.000158489), (20, 0.0009609), (50, 0.0104), (100, 0.0631))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt))
  let c2_2 = ((5, 7.54272e-06), (10, 3.98107e-05), (20, 0.000210122), (50, 0.0019), (100, 0.01))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c2_3 = ((5, 3.00281e-05), (10, 0.000158489), (20, 0.000836512), (50, 0.0075), (80, 0.0233))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  let c2_4 = ((2, 8e-07), (5, 1.25e-05), (10, 0.0001), (20, 0.0008))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt, dash: "dashed"))
  for (qx, qy) in ((5, 4e-08), (10, 6e-07), (20, 8e-06), (35, 5e-05), (50, 0.0003), (70, 0.002), (90, 0.0002),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 7.5, col: rgb("#d62728"), fill: none, t: 2.47pt)
  }
  for (qx, qy) in ((5, 1e-07), (10, 1e-06), (20, 1e-05), (35, 0.0001), (50, 0.0005), (80, 0.002),) {
    marker(X2(qx), Y2(qy), shape: "x", r: 7.1, col: rgb("#1f4e9c"), fill: none, t: 2.47pt)
  }
  for (qx, qy) in ((6, 2e-07), (12, 3e-06), (25, 5e-05), (45, 0.0004), (70, 0.002),) {
    marker(X2(qx), Y2(qy), shape: "+", r: 8.2, col: rgb("#b050a0"), fill: none, t: 2.47pt)
  }
  txt(1030, 566, [应力，MPa], size: 8.3pt, fill: ink, anchor: "center")
  txt(702, 280, [蠕变速率，1/s], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1030, 595, [b], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 1040, 280, 1315, 500, (("o", rgb("#d62728"), [Al3.25Mg 实验 327°C]), ("line", rgb("#d62728"), [Al3.25Mg 模型 327°C]), ("x", rgb("#1f4e9c"), [Al3.0Mg 实验 330°C]), ("dot", rgb("#1f4e9c"), [Al3.0Mg 模型 330°C]), ("+", rgb("#b050a0"), [Al5.0Mg 实验 330°C]), ("dash", rgb("#b050a0"), [Al5.0Mg 模型 330°C]), ("dash", rgb("#111111"), [纯 Al 模型 330°C])), size: 4.9pt)
})
