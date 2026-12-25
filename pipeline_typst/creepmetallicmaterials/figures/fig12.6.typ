// ============================================================
// 图 12.6 Cu-OFP 提取蠕变曲线
// 原图：figures/fig12.6.png（886×670 px）
// a 75°C 175 MPa；b 75°C 180 MPa。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 720
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 720 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 1200, 110, 860)
  let Y1(v) = lmap(v, 0, 0.4, 620, 35)
  // 坐标框与刻度
  ln((110, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 620), stroke: st(ink, 0.75pt))
  ln((110, 620), (860, 620), stroke: st(ink, 0.75pt))
  ln((110, 35), (110, 620), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (200, [200]), (400, [400]), (600, [600]), (800, [800]), (1000, [1000]), (1200, [1200]),) {
    let px = X1(v)
    ln((px, 620), (px, 620 + 6), stroke: st(ink, 0.75pt))
    txt(px, 620 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let py = Y1(v)
    ln((110, py), (110 - 6, py), stroke: st(ink, 0.75pt))
    txt(110 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 0.02), (1, 0.145), (10, 0.17), (50, 0.195), (200, 0.22), (500, 0.25), (900, 0.275), (1100, 0.3), (1170, 0.33), (1180, 0.4))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 2.0pt))
  let c1_2 = ((0, 0.02), (1, 0.165), (10, 0.17), (50, 0.18), (200, 0.2), (500, 0.23), (900, 0.265), (1100, 0.29), (1170, 0.32), (1170, 0.37))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.9pt, dash: "dashed"))
  txt(250, 110, [Cu-OFP], size: 11.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(250, 160, [75°C, 175MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(490, 680, [时间，h], size: 12.8pt, fill: ink, anchor: "center")
  txt(30, 330, [应变], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 550, 45, 850, 150, (("line", rgb("#1f4e9c"), [模型]), ("dash", rgb("#d62728"), [实验]),), size: 10.7pt)
})
