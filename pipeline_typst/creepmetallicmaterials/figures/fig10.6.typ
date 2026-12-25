// ============================================================
// 图 10.6 Cu 空化半径—应力关系
// 原图：figures/fig10.6.png（886×670 px）
// 观测与形核模型。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 670
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 670 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 80, 115, 95, 860)
  let Y1(v) = lmap(v, 0.03, 0.06, 560, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 560), stroke: st(ink, 0.75pt))
  ln((95, 560), (860, 560), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 560), stroke: st(ink, 0.75pt))
  for (v, lab) in ((80, [80]), (90, [90]), (100, [100]), (110, [110]),) {
    let px = X1(v)
    ln((px, 560), (px, 560 + 6), stroke: st(ink, 0.75pt))
    txt(px, 560 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.03, [0.03]), (0.035, [0.035]), (0.04, [0.04]), (0.045, [0.045]), (0.05, [0.05]), (0.055, [0.055]), (0.06, [0.06]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((80, 0.0565), (90, 0.0505), (100, 0.0455), (110, 0.0415), (115, 0.0395))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dotted"))
  for (qx, qy) in ((83.5, 0.0595), (91, 0.053), (98, 0.046), (105, 0.0452), (109, 0.0367), (111, 0.033),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 9.2, col: rgb("#d62728"), fill: none, t: 3.12pt)
  }
  txt(450, 100, [Cu], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 625, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 300, [空洞半径，$mu$m], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 590, 45, 850, 150, (("o", rgb("#d62728"), [观测]), ("dot", rgb("#1f4e9c"), [形核])), size: 9.4pt)
})
