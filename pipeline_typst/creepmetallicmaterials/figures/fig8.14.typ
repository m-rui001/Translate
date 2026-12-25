// ============================================================
// 图 8.14 CuOFP 75°C、175 MPa 位错密度与位错应力
// 原图：figures/fig8.14.png（1358×568 px）
// a 位错密度—时间；b 位错应力—应变。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 730
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 730 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 1400, 85, 420)
  let Y1(v) = lmap(v, 0, 2.6, 430, 40)
  // 坐标框与刻度
  ln((85, 40), (420, 40), stroke: st(ink, 0.75pt))
  ln((420, 40), (420, 430), stroke: st(ink, 0.75pt))
  ln((85, 430), (420, 430), stroke: st(ink, 0.75pt))
  ln((85, 40), (85, 430), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (400, [400]), (800, [800]), (1200, [1200]),) {
    let px = X1(v)
    ln((px, 430), (px, 430 + 6), stroke: st(ink, 0.75pt))
    txt(px, 430 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (0.5, [0.5]), (1, [1.0]), (1.5, [1.5]), (2, [2.0]), (2.5, [2.5]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (5, 1.5), (20, 1.6), (200, 1.68), (400, 1.72), (600, 1.75), (800, 1.8), (1000, 1.9), (1150, 2), (1180, 2.25))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dashed"))
  let c1_2 = ((0, 0), (5, 1.5), (20, 1.62), (200, 1.7), (400, 1.76), (600, 1.8), (800, 1.86), (1000, 1.96), (1150, 2.1), (1180, 2.4))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  txt(180, 250, [Cu-OFP], size: 7.1pt, fill: ink, anchor: "center")
  txt(180, 280, [75°C, 175MPa], size: 7.1pt, fill: ink, anchor: "center")
  txt(250, 476, [时间，h], size: 8.3pt, fill: ink, anchor: "center")
  txt(22, 230, [位错密度，1/m²], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(250, 506, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
    let X2(v) = lmap(v, 0, 0.4, 570, 910)
  let Y2(v) = lmap(v, 0, 250, 430, 40)
  // 坐标框与刻度
  ln((570, 40), (910, 40), stroke: st(ink, 0.75pt))
  ln((910, 40), (910, 430), stroke: st(ink, 0.75pt))
  ln((570, 430), (910, 430), stroke: st(ink, 0.75pt))
  ln((570, 40), (570, 430), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let px = X2(v)
    ln((px, 430), (px, 430 + 6), stroke: st(ink, 0.75pt))
    txt(px, 430 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (50, [50]), (100, [100]), (150, [150]), (200, [200]), (250, [250]),) {
    let py = Y2(v)
    ln((570, py), (570 - 6, py), stroke: st(ink, 0.75pt))
    txt(570 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0, 0), (0.05, 70), (0.1, 120), (0.15, 165), (0.2, 188), (0.25, 200), (0.3, 208))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt))
  let c2_2 = ((0, 0), (0.05, 75), (0.1, 120), (0.15, 150), (0.2, 167), (0.3, 180))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dashed"))
  let c2_3 = ((0, 0), (0.05, 80), (0.1, 125), (0.15, 158), (0.2, 172), (0.3, 182))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c2_4 = ((0, 150), (0.04, 154), (0.1, 160), (0.2, 170), (0.3, 195), (0.36, 205), (0.4, 220))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dashed"))
  txt(608, 60, [$times 10^(15)$], size: 6.8pt, fill: ink, anchor: "center")
  txt(740, 476, [应变], size: 8.3pt, fill: ink, anchor: "center")
  txt(510, 230, [位错应力，MPa], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(740, 506, [b], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  // 图例置于面板下方，避免遮挡曲线
  legend(k, 85, 530, 420, 620, (("dash", rgb("#1f4e9c"), [平衡壁]), ("dot", rgb("#1f4e9c"), [非平衡壁]),), size: 6.8pt)
  legend(k, 570, 530, 910, 710, (("line", rgb("#b050a0"), [全部]), ("dash", rgb("#1f4e9c"), [平衡晶界密度]), ("dot", rgb("#1f4e9c"), [非平衡晶界密度]), ("dash", rgb("#d62728"), [外加应力]),), size: 6.8pt)
  })
