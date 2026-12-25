// ============================================================
// 图 8.8 CuOFP 断裂伸长率—断裂时间关系
// 原图：figures/fig8.8.png（886×716 px）
// 半对数横轴；四种状态。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 716
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 716 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 10, 100000, 95, 860)
  let Y1(v) = lmap(v, 0, 70, 640, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 640), stroke: st(ink, 0.75pt))
  ln((95, 640), (860, 640), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 640), stroke: st(ink, 0.75pt))
  for (v, lab) in ((10, [$10^1$]), (100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let px = X1(v)
    ln((px, 640), (px, 640 + 6), stroke: st(ink, 0.75pt))
    txt(px, 640 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0, [0]), (10, [10]), (20, [20]), (30, [30]), (40, [40]), (50, [50]), (60, [60]), (70, [70]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  for (qx, qy) in ((120, 29.5), (520, 34), (2600, 29), (21000, 38.5),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.9, col: rgb("#d62728"), fill: none, t: 3.38pt)
  }
  for (qx, qy) in ((140, 14), (2800, 26), (3600, 11.8), (12000, 12.5),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 8.8, col: rgb("#1f4e9c"), fill: none, t: 3.12pt)
  }
  for (qx, qy) in ((60, 13), (180, 14.2), (900, 13.5), (4800, 12.8), (5800, 13),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 9.9, col: rgb("#b050a0"), fill: none, t: 3.38pt)
  }
  for (qx, qy) in ((190, 45.5), (1300, 44), (9000, 43.8), (10000, 51.5),) {
    marker(X1(qx), Y1(qy), shape: "*", r: 9.5, col: rgb("#111111"), fill: none, t: 3.12pt)
  }
  txt(690, 100, [CuOFP], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 695, [断裂时间，h], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 330, [断裂伸长率，%], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 40, 520, 250, (("o", rgb("#d62728"), [12% 冷加工；拉伸]), ("x", rgb("#1f4e9c"), [24% 冷加工；拉伸]), ("+", rgb("#b050a0"), [12% 冷加工；压缩]), ("*", rgb("#111111"), [0% 冷加工；锻造]),), size: 7.7pt)
})
