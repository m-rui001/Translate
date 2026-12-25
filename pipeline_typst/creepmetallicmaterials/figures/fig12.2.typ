// ============================================================
// 图 12.2 Cu-OFP 蠕变应变—时间曲线
// 原图：figures/fig12.2.png（1349×449 px）
// a 175 MPa；b 180 MPa。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1349
#let H = 449
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 449 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 1200, 80, 440)
  let Y1(v) = lmap(v, 0, 0.4, 390, 40)
  // 坐标框与刻度
  ln((80, 40), (440, 40), stroke: st(ink, 0.75pt))
  ln((440, 40), (440, 390), stroke: st(ink, 0.75pt))
  ln((80, 390), (440, 390), stroke: st(ink, 0.75pt))
  ln((80, 40), (80, 390), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (200, [200]), (400, [400]), (600, [600]), (800, [800]), (1000, [1000]), (1200, [1200]),) {
    let px = X1(v)
    ln((px, 390), (px, 390 + 6), stroke: st(ink, 0.75pt))
    txt(px, 390 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((0, 0), (1, 0.14), (10, 0.17), (50, 0.195), (200, 0.22), (500, 0.25), (900, 0.275), (1100, 0.3), (1170, 0.33), (1180, 0.4))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt))
  let c1_2 = ((0, 0), (1, 0.16), (10, 0.168), (50, 0.18), (200, 0.2), (500, 0.23), (900, 0.265), (1100, 0.29), (1170, 0.32), (1175, 0.4))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dashed"))
  txt(150, 95, [Cu-OFP], size: 6.3pt, fill: ink, anchor: "center")
  txt(150, 120, [75°C 175MPa], size: 6.3pt, fill: ink, anchor: "center")
  txt(260, 441, [时间，h], size: 7.6pt, fill: ink, anchor: "center")
  txt(20, 215, [应变], size: 7.6pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 300, 200, 435, 280, (("line", rgb("#1f4e9c"), [模型]), ("dash", rgb("#d62728"), [实验]),), size: 5.4pt)
  let X2(v) = lmap(v, 0, 30, 720, 1080)
  let Y2(v) = lmap(v, 0, 0.6, 390, 40)
  // 坐标框与刻度
  ln((720, 40), (1080, 40), stroke: st(ink, 0.75pt))
  ln((1080, 40), (1080, 390), stroke: st(ink, 0.75pt))
  ln((720, 390), (1080, 390), stroke: st(ink, 0.75pt))
  ln((720, 40), (720, 390), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (5, [5]), (10, [10]), (15, [15]), (20, [20]), (25, [25]), (30, [30]),) {
    let px = X2(v)
    ln((px, 390), (px, 390 + 6), stroke: st(ink, 0.75pt))
    txt(px, 390 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]), (0.5, [0.5]), (0.6, [0.6]),) {
    let py = Y2(v)
    ln((720, py), (720 - 6, py), stroke: st(ink, 0.75pt))
    txt(720 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((0, 0), (0.1, 0.18), (0.5, 0.185), (2, 0.2), (6, 0.22), (12, 0.245), (20, 0.265), (25, 0.285), (27, 0.31), (27.5, 0.4), (27.6, 0.48))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt))
  let c2_2 = ((0, 0), (0.1, 0.185), (0.5, 0.19), (2, 0.205), (6, 0.225), (12, 0.245), (20, 0.26), (25, 0.28), (27, 0.3), (27.5, 0.4))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dashed"))
  txt(860, 85, [Cu-OFP], size: 6.3pt, fill: ink, anchor: "center")
  txt(860, 110, [75°C 180MPa], size: 6.3pt, fill: ink, anchor: "center")
  txt(900, 441, [时间，h], size: 7.6pt, fill: ink, anchor: "center")
  txt(670, 215, [应变], size: 7.6pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 920, 190, 1075, 270, (("line", rgb("#1f4e9c"), [模型]), ("dash", rgb("#d62728"), [实验]),), size: 5.4pt)
})
