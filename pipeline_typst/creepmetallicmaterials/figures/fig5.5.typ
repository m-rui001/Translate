// ============================================================
// 图 5.5 316H 700°C 低应力下应变速率—应力关系的时间依赖
// 原图：figures/fig5.5.png（886×687 px）
// 双对数坐标；不同试验时间曲线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 687
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 687 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 2, 11, 100, 860)
  let Y1(v) = lgmap(v, 2e-12, 1e-09, 640, 40)
  // 坐标框与刻度
  ln((100, 40), (860, 40), stroke: st(ink, 0.75pt))
  ln((860, 40), (860, 640), stroke: st(ink, 0.75pt))
  ln((100, 640), (860, 640), stroke: st(ink, 0.75pt))
  ln((100, 40), (100, 640), stroke: st(ink, 0.75pt))
  for (v, lab) in ((3, [3]), (4, [4]), (5, [5]), (7, [7]), (10, [10]),) {
    let px = X1(v)
    ln((px, 640), (px, 640 + 6), stroke: st(ink, 0.75pt))
    txt(px, 640 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((1e-11, [$10^(-11)$]), (1e-10, [$10^(-10)$]),) {
    let py = Y1(v)
    ln((100, py), (100 - 6, py), stroke: st(ink, 0.75pt))
    txt(100 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((2, 4e-10), (3, 6e-10), (5, 1e-09))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((2, 2e-11), (3, 3.2e-11), (5, 6e-11), (10, 1.4e-10))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((2, 1.2e-11), (3, 1.8e-11), (5, 3e-11), (10, 7e-11))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  let c1_4 = ((2, 7.5e-12), (3, 1.1e-11), (5, 2e-11), (10, 4.5e-11))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt, dash: "dashed"))
  let c1_5 = ((2, 6e-12), (3, 9e-12), (5, 1.6e-11), (10, 3.5e-11))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt))
  let c1_6 = ((2, 4.7e-12), (3, 7e-12), (5, 1.2e-11), (10, 2.7e-11))
  pl(c1_6.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dotted"))
  let c1_7 = ((2, 3.8e-12), (3, 5.5e-12), (5, 9.5e-12), (10, 2.2e-11))
  pl(c1_7.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt, dash: "dash-dotted"))
  txt(540, 170, [316H], size: 16.0pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 679, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 300, [应变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 140, 60, 430, 400, (("line", rgb("#d62728"), [16 h]), ("dot", rgb("#1f4e9c"), [180 h]), ("dash", rgb("#b050a0"), [344 h]), ("dash", rgb("#111111"), [508 h]), ("line", rgb("#1f4e9c"), [672 h]), ("dot", rgb("#b050a0"), [836 h]), ("dashdot", rgb("#111111"), [1000 h])), size: 8.8pt)
})
