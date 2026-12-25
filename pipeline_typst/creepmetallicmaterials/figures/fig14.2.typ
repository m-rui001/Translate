// ============================================================
// 图 14.2 321H 应力—Larson-Miller 参数关系
// 原图：figures/fig14.2.png（886×679 px）
// 双对数纵轴；实验点与预测线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 679
#let k = kit(W, H, wcm: 12.4)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.4cm, height: 679 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 1.1, 1.95, 100, 860)
  let Y1(v) = lgmap(v, 18, 400, 690, 35)
  // 坐标框与刻度
  ln((100, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 690), stroke: st(ink, 0.75pt))
  ln((100, 690), (860, 690), stroke: st(ink, 0.75pt))
  ln((100, 35), (100, 690), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1.2, [1.2]), (1.4, [1.4]), (1.6, [1.6]), (1.8, [1.8]),) {
    let px = X1(v)
    ln((px, 690), (px, 690 + 6), stroke: st(ink, 0.75pt))
    txt(px, 690 + 18, lab, size: 9.9pt)
  }
  for (v, lab) in ((20, [20]), (50, [50]), (100, [100]), (200, [200]), (300, [300]),) {
    let py = Y1(v)
    ln((100, py), (100 - 6, py), stroke: st(ink, 0.75pt))
    txt(100 - 10, py, lab, size: 9.9pt, anchor: "east")
  }
  let c1_1 = ((1.13, 360), (1.25, 290), (1.4, 210), (1.55, 140), (1.7, 85), (1.82, 52), (1.9, 32), (1.95, 20))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 2.2pt, dash: "dashed"))
  for (qx, qy) in ((1.28, 300), (1.29, 290), (1.3, 280), (1.32, 310), (1.33, 295), (1.34, 280), (1.36, 270), (1.4, 240), (1.42, 225), (1.43, 210), (1.44, 220), (1.45, 205), (1.46, 200), (1.47, 190), (1.48, 180), (1.5, 170), (1.51, 165), (1.52, 155), (1.53, 160), (1.54, 150), (1.55, 145), (1.56, 140), (1.57, 135), (1.58, 130), (1.59, 125), (1.6, 120), (1.61, 115), (1.62, 110), (1.63, 105), (1.64, 100), (1.65, 95), (1.66, 90), (1.67, 88), (1.68, 85), (1.69, 80), (1.7, 78), (1.71, 75), (1.72, 70), (1.73, 68), (1.74, 65), (1.75, 62), (1.76, 60), (1.77, 58), (1.78, 55), (1.79, 52), (1.8, 50), (1.81, 48), (1.82, 45), (1.83, 42), (1.84, 40), (1.85, 38), (1.86, 35), (1.87, 32),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 13.6, col: rgb("#1f4e9c"), fill: none, t: 2.86pt)
  }
  txt(560, 130, [321H], size: 17.9pt, fill: ink, anchor: "center")
  txt(480, 745, [Larson-Miller $T T P_(L M)$], size: 14.7pt, fill: ink, anchor: "center")
  txt(35, 360, [应力，MPa], size: 14.7pt, fill: ink, anchor: "center", angle: -90deg)
  txt(700, 745, [$times 10^4$], size: 10.5pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 680, 55, 850, 130, (("+", rgb("#1f4e9c"), [n=6]),), size: 13.7pt)
})
