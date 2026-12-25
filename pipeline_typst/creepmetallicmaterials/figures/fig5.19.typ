// ============================================================
// 图 5.19 Cu 4 MPa 蠕变速率激活能—温度关系
// 原图：figures/fig5.19.png（886×710 px）
// 三个试验时间。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 710
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 710 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 400, 500, 95, 855)
  let Y1(v) = lmap(v, 55, 80, 620, 35)
  // 坐标框与刻度
  ln((95, 35), (855, 35), stroke: st(ink, 0.75pt))
  ln((855, 35), (855, 620), stroke: st(ink, 0.75pt))
  ln((95, 620), (855, 620), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 620), stroke: st(ink, 0.75pt))
  for (v, lab) in ((400, [400]), (410, [410]), (420, [420]), (430, [430]), (440, [440]), (450, [450]), (460, [460]), (470, [470]), (480, [480]), (490, [490]), (500, [500]),) {
    let px = X1(v)
    ln((px, 620), (px, 620 + 6), stroke: st(ink, 0.75pt))
    txt(px, 620 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((55, [55]), (60, [60]), (65, [65]), (70, [70]), (75, [75]), (80, [80]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((405, 57), (420, 58.5), (440, 60), (460, 62), (480, 65), (500, 70))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((405, 58), (420, 59.8), (440, 61.6), (460, 64), (480, 67.5), (500, 73))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_3 = ((405, 58.5), (420, 61), (440, 63.2), (460, 66), (480, 70), (500, 76.5))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  txt(220, 80, [Cu 4 MPa], size: 13.9pt, fill: ink, anchor: "center", weight: "bold")
  txt(470, 675, [温度，°C], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 300, [激活能，kJ], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 690, 340, 850, 490, (("line", rgb("#d62728"), [177 h]), ("dot", rgb("#1f4e9c"), [339 h]), ("dash", rgb("#b050a0"), [500 h])), size: 9.2pt)
})
