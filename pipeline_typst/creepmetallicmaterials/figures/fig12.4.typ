// ============================================================
// 图 12.4 Sanicro 25 与 P91 三级蠕变应变—时间曲线
// 原图：figures/fig12.4.png（1358×592 px）
// a Sanicro 25 750°C、200 MPa；b P91 600°C、150 MPa。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 592
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 592 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 160, 80, 440)
  let Y1(v) = lmap(v, 0, 0.7, 430, 40)
  // 坐标框与刻度
  ln((80, 40), (440, 40), stroke: st(ink, 0.75pt))
  ln((440, 40), (440, 430), stroke: st(ink, 0.75pt))
  ln((80, 430), (440, 430), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 430), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (50, [50]), (100, [100]), (150, [150]),) {
    let px = X1(v)
    ln((px, 430), (px, 430 + 6), stroke: st(ink, 0.75pt))
    txt(px, 430 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]), (0.5, [0.5]), (0.6, [0.6]), (0.7, [0.7]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (20, 0.08), (50, 0.14), (80, 0.19), (110, 0.25), (130, 0.3), (145, 0.37), (153, 0.42), (156, 0.5), (156.5, 0.68))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dotted"))
  let c1_2 = ((0, 0), (20, 0.075), (50, 0.13), (80, 0.165), (110, 0.2), (130, 0.24), (145, 0.3), (154, 0.37), (157, 0.47), (157, 0.62), (157, 0.68))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((0, 0), (20, 0.015), (50, 0.02), (100, 0.035), (130, 0.06), (145, 0.1), (155, 0.18), (159, 0.28), (160, 0.5), (159, 0.62), (158, 0.68))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt, dash: "dashed"))
  txt(100, 75, [Sanicro 25], size: 6.0pt, fill: ink, anchor: "center")
  txt(100, 100, [750°C, 200 MPa], size: 6.0pt, fill: ink, anchor: "center")
  txt(260, 484, [第三阶段时间，h], size: 7.2pt, fill: ink, anchor: "center")
  txt(20, 235, [应变], size: 7.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(260, 500, [a], size: 7.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 250, 50, 445, 145, (("dot", rgb("#d62728"), [颈缩分析]), ("dot", rgb("#1f4e9c"), [棒件分析]), ("dash", rgb("#111111"), [颈缩—棒件差]),), size: 4.7pt)
  let X2(v) = lmap(v, 0, 400, 720, 1080)
  let Y2(v) = lmap(v, 0, 0.8, 430, 40)
  // 坐标框与刻度
  ln((720, 40), (1080, 40), stroke: st(ink, 0.75pt))
  ln((1080, 40), (1080, 430), stroke: st(ink, 0.75pt))
  ln((720, 430), (1080, 430), stroke: st(ink, 0.75pt))
  ln((720, 40), (720, 430), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (100, [100]), (200, [200]), (300, [300]), (400, [400]),) {
    let px = X2(v)
    ln((px, 430), (px, 430 + 6), stroke: st(ink, 0.75pt))
    txt(px, 430 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]), (0.5, [0.5]), (0.6, [0.6]), (0.7, [0.7]), (0.8, [0.8]),) {
    let py = Y2(v)
    ln((720, py), (720 - 6, py), stroke: st(ink, 0.75pt))
    txt(720 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0, 0), (100, 0.02), (200, 0.04), (300, 0.065), (350, 0.09), (370, 0.13), (380, 0.22), (384, 0.4), (385, 0.55), (385.5, 0.68))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dotted"))
  let c2_2 = ((0, 0), (100, 0.015), (200, 0.025), (300, 0.04), (350, 0.06), (370, 0.085), (380, 0.13), (384, 0.25), (385, 0.45), (385.5, 0.62))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c2_3 = ((0, 0), (100, 0.005), (200, 0.02), (300, 0.03), (350, 0.05), (370, 0.07), (380, 0.11), (385, 0.22), (386, 0.5), (386, 0.62))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt, dash: "dashed"))
  txt(810, 75, [P91], size: 6.0pt, fill: ink, anchor: "center")
  txt(810, 100, [600°C, 150 MPa], size: 6.0pt, fill: ink, anchor: "center")
  txt(900, 484, [第三阶段时间，h], size: 7.2pt, fill: ink, anchor: "center")
  txt(660, 235, [应变], size: 7.2pt, fill: ink, anchor: "center", angle: -90deg)
  txt(900, 500, [b], size: 7.2pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 900, 50, 1075, 145, (("dot", rgb("#d62728"), [颈缩分析]), ("dot", rgb("#1f4e9c"), [棒件分析]), ("dash", rgb("#111111"), [颈缩—棒件差]),), size: 4.7pt)
})
