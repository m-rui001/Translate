// ============================================================
// 图 12.1 Cu-OFP 75°C、175 MPa 真应力、位错应力与蠕变应力—时间关系
// 原图：figures/fig12.1.png（886×706 px）
// 模型计算曲线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 706
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 706 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 1200, 135, 860)
  let Y1(v) = lmap(v, 50, 300, 610, 45)
  // 坐标框与刻度
  ln((135, 45), (860, 45), stroke: st(ink, 0.75pt))
  ln((860, 45), (860, 610), stroke: st(ink, 0.75pt))
  ln((135, 610), (860, 610), stroke: st(ink, 0.75pt))
  ln((135, 45), (135, 610), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (200, [200]), (400, [400]), (600, [600]), (800, [800]), (1000, [1000]), (1200, [1200]),) {
    let px = X1(v)
    ln((px, 610), (px, 610 + 6), stroke: st(ink, 0.75pt))
    txt(px, 610 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((50, [50]), (100, [100]), (150, [150]), (200, [200]), (250, [250]), (300, [300]),) {
    let py = Y1(v)
    ln((135, py), (135 - 6, py), stroke: st(ink, 0.75pt))
    txt(135 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 201), (1, 205), (5, 207), (100, 210), (400, 214), (700, 218), (1000, 224), (1100, 231), (1200, 235))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 2.2pt, dash: "dotted"))
  let c1_2 = ((0, 200), (1, 203), (5, 205), (100, 208), (400, 213), (700, 217), (1000, 223), (1100, 230), (1200, 242))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 2.6pt))
  let c1_3 = ((0, 180), (1, 176), (5, 173), (100, 173), (400, 175), (700, 177), (1000, 180), (1100, 183), (1200, 186))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 2.4pt, dash: "dashed"))
  for (qx, qy) in ((0, 200), (20, 204), (100, 207), (300, 211), (600, 215), (900, 221), (1100, 228), (1180, 245),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 5.4, col: rgb("#1f4e9c"), fill: none, t: 1.30pt)
  }
  txt(290, 150, [Cu-OFP], size: 16.0pt, fill: ink, anchor: "center")
  txt(290, 200, [75°C, 175MPa], size: 16.0pt, fill: ink, anchor: "center")
  txt(560, 671, [时间，h], size: 16.0pt, fill: ink, anchor: "center")
  txt(60, 330, [应力，MPa], size: 16.0pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 390, 370, 830, 590, (("dot", rgb("#1f4e9c"), [真应力]), ("line", rgb("#b050a0"), [位错应力]), ("dash", rgb("#d62728"), [蠕变应力]),), size: 13.9pt)
})
