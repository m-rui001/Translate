// ============================================================
// 图 12.7 断裂伸长率—温度与应力关系示意（Cu-OFP 与 Cu-OF）
// 原图：figures/fig12.7.png（886×972 px）
// 填色示意区与边界曲线；原图为等高线图。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 972
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 972 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, -8, 12, 95, 860)
  let Y1(v) = lmap(v, -60, 60, 860, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 860), stroke: st(ink, 0.75pt))
  ln((95, 860), (860, 860), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 860), stroke: st(ink, 0.75pt))
  for (v, lab) in ((-8, [-8]), (-6, [-6]), (-4, [-4]), (-2, [-2]), (0, [0]), (2, [2]), (4, [4]), (6, [6]), (8, [8]), (10, [10]), (12, [12]),) {
    let px = X1(v)
    ln((px, 860), (px, 860 + 6), stroke: st(ink, 0.75pt))
    txt(px, 860 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((-60, [-60]), (-40, [-40]), (-20, [-20]), (0, [0]), (20, [20]), (40, [40]), (60, [60]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((-7.8, -35), (-5, -42), (-2, -45), (1, -40), (3, -30), (4.5, -18), (4.9, -8), (4.5, 5), (3, 15), (1, 25), (-2, 25), (-5, 10), (-7.8, -35))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 2.0pt))
  txt(300, 940, [温度，°C], size: 12.8pt, fill: ink, anchor: "center")
  txt(30, 450, [应力，MPa], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 近零伸长率浅色区（示意）
  pl(((X1(-6), Y1(-28)), (X1(-4), Y1(-34)), (X1(-1), Y1(-36)), (X1(1.5), Y1(-32)), (X1(3), Y1(-22)), (X1(3.8), Y1(-10)), (X1(3.2), Y1(4)), (X1(1.5), Y1(14)), (X1(-1.5), Y1(16)), (X1(-4), Y1(6))), close: true, fill: rgb("#dfe9f5"), stroke: none)
})
