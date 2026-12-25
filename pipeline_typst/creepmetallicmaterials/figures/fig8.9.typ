// ============================================================
// 图 8.9 CuOFP 位错密度随应变变化（胞壁与锁）
// 原图：figures/fig8.9.png（886×679 px）
// 平衡胞壁、非平衡胞壁与锁。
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
  let X1(v) = lmap(v, 0, 0.45, 95, 860)
  let Y1(v) = lmap(v, 0, 2500, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0, [0]), (500, [500]), (1000, [1000]), (1500, [1500]), (2000, [2000]), (2500, [2500]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (0.05, 350), (0.1, 1000), (0.15, 1400), (0.2, 1700), (0.3, 2000), (0.4, 2150), (0.45, 2200))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dashed"))
  let c1_2 = ((0, 0), (0.05, 40), (0.1, 70), (0.2, 130), (0.3, 160), (0.45, 185))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt, dash: "dotted"))
  let c1_3 = ((0, 0), (0.05, 15), (0.1, 40), (0.2, 150), (0.3, 360), (0.4, 480), (0.45, 530))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dotted"))
  txt(640, 250, [CuOFP], size: 15.0pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 655, [应变], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [位错密度，1/$mu$m²], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 120, 45, 450, 240, (("dash", rgb("#b050a0"), [平衡壁]), ("dot", rgb("#d62728"), [非平衡壁]), ("dot", rgb("#1f4e9c"), [位错锁]),), size: 9.2pt)
})
