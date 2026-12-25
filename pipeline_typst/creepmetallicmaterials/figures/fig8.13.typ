// ============================================================
// 图 8.13 CuOFP 75°C、175 MPa 蠕变应变—时间曲线
// 原图：figures/fig8.13.png（886×673 px）
// 实验、模型与恒定真应变速率比较。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 673
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 673 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 1400, 95, 860)
  let Y1(v) = lmap(v, 0, 0.4, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (200, [200]), (400, [400]), (600, [600]), (800, [800]), (1000, [1000]), (1200, [1200]), (1400, [1400]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (10, 0.15), (40, 0.17), (200, 0.19), (400, 0.2), (600, 0.215), (800, 0.235), (1000, 0.27), (1100, 0.29), (1150, 0.34))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt))
  let c1_2 = ((0, 0), (10, 0.155), (300, 0.175), (400, 0.18), (500, 0.19), (600, 0.2), (605, 0.2), (612, 0.38))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dashed"))
  for (qx, qy) in ((20, 0.15), (40, 0.17), (100, 0.18), (200, 0.19), (300, 0.2), (400, 0.21), (500, 0.225), (600, 0.24), (700, 0.25), (800, 0.26), (900, 0.27), (1000, 0.29), (1100, 0.32), (1150, 0.37),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 3.1, col: rgb("#d62728"), fill: none, t: 1.30pt)
  }
  txt(330, 480, [Cu-OFP], size: 12.8pt, fill: ink, anchor: "center")
  txt(330, 515, [75°C, 175MPa], size: 10.7pt, fill: ink, anchor: "center")
  txt(480, 655, [时间，h], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [应变], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 560, 350, 850, 540, (("dot", rgb("#d62728"), [实验]), ("line", rgb("#b050a0"), [模型]), ("dash", rgb("#1f4e9c"), [恒定真应变速率]),), size: 9.2pt)
})
