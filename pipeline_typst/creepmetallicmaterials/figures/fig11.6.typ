// ============================================================
// 图 11.6 单调 ω 加载应力—应变回线
// 原图：figures/fig11.6.png（886×692 px）
// 紫色回线示意。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 692
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 692 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, -0.5, 0.5, 95, 860)
  let Y1(v) = lmap(v, -80, 80, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((-0.5, [-0.5]), (0, [0]), (0.5, [0.5]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((-50, [-50]), (0, [0]), (50, [50]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((-0.5, -74), (-0.43, -70), (-0.41, 50), (0.28, 74), (0.48, 58), (0.47, -52), (0.3, -58), (-0.47, -70), (-0.5, -74))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 2.6pt))
  txt(280, 110, [单调 ω], size: 16.0pt, fill: ink, anchor: "center")
  txt(480, 660, [应变，%], size: 12.8pt, fill: ink, anchor: "center")
  txt(30, 320, [应力], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
})
