// ============================================================
// 图 8.7 CuOFP 应力—断裂时间关系
// 原图：figures/fig8.7.png（886×679 px）
// 半对数横轴；四种冷加工状态。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 679
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 679 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 10, 100000, 95, 860)
  let Y1(v) = lmap(v, 150, 300, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((150, [150]), (200, [200]), (250, [250]), (300, [300]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((10, 210), (100, 205), (1000, 199), (10000, 192), (100000, 182))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((10, 242), (100, 237), (1000, 232), (10000, 225), (100000, 218))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  let c1_3 = ((10, 188), (100, 182), (1000, 176), (10000, 170), (100000, 163))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  let c1_4 = ((10, 188), (100, 181), (1000, 174), (10000, 167), (100000, 159))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((130, 205), (520, 200), (2600, 196), (21000, 191),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.5, col: rgb("#d62728"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((140, 236), (2800, 231), (3600, 233), (12000, 224),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.5, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  for (qx, qy) in ((60, 184), (180, 186), (900, 183), (5800, 174), (10000, 173),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 9.5, col: rgb("#b050a0"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((190, 181), (1300, 175), (10000, 171),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 9.2, col: rgb("#111111"), fill: none, t: 2.86pt)
  }
  txt(170, 110, [CuOFP], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 655, [断裂时间，h], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 520, 35, 850, 240, (("o", rgb("#d62728"), [12% 冷加工；拉伸]), ("x", rgb("#1f4e9c"), [24% 冷加工；拉伸]), ("+", rgb("#b050a0"), [12% 冷加工；压缩]), ("*", rgb("#111111"), [0% 冷加工；锻造]),), size: 7.7pt)
})
