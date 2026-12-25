// ============================================================
// 图 11.5 253MA 750°C 低周疲劳应力—应变回线
// 原图：figures/fig11.5.png（887×720 px）
// 模型与实验比较。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 887
#let H = 720
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 720 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, -0.5, 0.5, 95, 860)
  let Y1(v) = lmap(v, -200, 200, 620, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 620), stroke: st(ink, 0.75pt))
  ln((95, 620), (860, 620), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 620), stroke: st(ink, 0.75pt))
  for (v, lab) in ((-0.5, [-0.5]), (0, [0]), (0.5, [0.5]),) {
    let px = X1(v)
    ln((px, 620), (px, 620 + 6), stroke: st(ink, 0.75pt))
    txt(px, 620 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((-200, [-200]), (-100, [-100]), (0, [0]), (100, [100]), (200, [200]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((-0.5, -175), (-0.45, -120), (-0.35, -40), (-0.2, 35), (-0.05, 95), (0.1, 130), (0.25, 155), (0.4, 175), (0.5, 185), (0.47, 165), (0.35, 125), (0.2, 70), (0.05, 20), (-0.1, -35), (-0.25, -90), (-0.38, -140), (-0.47, -165), (-0.5, -175))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 2.2pt))
  let c1_2 = ((-0.5, -180), (-0.42, -130), (-0.3, -55), (-0.15, 15), (0, 80), (0.15, 120), (0.3, 150), (0.42, 170), (0.5, 185), (0.44, 150), (0.3, 105), (0.15, 55), (0, -5), (-0.15, -60), (-0.3, -120), (-0.42, -165), (-0.5, -180))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 2.0pt, dash: "dashed"))
  txt(660, 390, [253MA], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(660, 440, [LCF 750°C], size: 12.8pt, fill: ink, anchor: "center")
  txt(480, 680, [应变，%], size: 12.8pt, fill: ink, anchor: "center")
  txt(30, 330, [应力], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 170, 45, 470, 160, (("line", rgb("#111111"), [模型]), ("dash", rgb("#1f4e9c"), [实验])), size: 10.7pt)
})
