// ============================================================
// 图 2.1 0.5Cr0.5Mo0.25V 钢蠕变速率与应力关系
// 原图：figures/fig2.1.png（886×684 px）
// 双对数坐标；蓝色空心圆为实验数据，红色虚线为幂律失效拟合。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 684
#let k = kit(W, H, wcm: 13.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 13.2cm, height: 684 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 20, 250, 146, 885)
  let Y1(v) = lgmap(v, 1e-11, 0.0001, 574, 0)
  // 坐标框与刻度
  ln((146, 0), (885, 0), stroke: st(ink, 0.75pt))
  ln((885, 0), (885, 574), stroke: st(ink, 0.75pt))
  ln((146, 574), (885, 574), stroke: st(ink, 0.75pt))
  ln((146, 0), (146, 574), stroke: st(ink, 0.75pt))
  for (v, lab) in ((50, [50]), (100, [100]), (200, [200]),) {
    let px = X1(v)
    ln((px, 574), (px, 574 + 6), stroke: st(ink, 0.75pt))
    txt(px, 574 + 18, lab, size: 10.5pt)
  }
  for (v, lab) in ((1e-10, [$10^(-10)$]), (1e-08, [$10^(-8)$]), (1e-06, [$10^(-6)$]),) {
    let py = Y1(v)
    ln((146, py), (146 - 6, py), stroke: st(ink, 0.75pt))
    txt(146 - 10, py, lab, size: 10.5pt, anchor: "east")
  }
  let c1_1 = ((22, 2e-11), (30, 3.2e-11), (40, 5e-11), (50, 8e-11), (60, 1.5e-10), (70, 3e-10), (80, 6e-10), (90, 1.2e-09), (100, 2.5e-09), (110, 5.5e-09), (120, 1.2e-08), (130, 2.6e-08), (140, 5.5e-08), (150, 1.2e-07), (170, 4.5e-07), (190, 1.8e-06), (210, 7e-06), (230, 2.8e-05), (245, 7.5e-05))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt, dash: "dashed"))
  for (qx, qy) in ((27, 8e-12), (29.6, 1.9e-11), (33, 9e-12), (64, 2e-11), (73, 3.5e-11), (102, 8.5e-11), (129, 2.1e-10), (145, 8.9e-10), (167.5, 6.8e-09), (187, 2.9e-08), (199, 7.6e-08), (208, 6.9e-07), (213, 2.1e-06), (228, 1.4e-05), (240, 6.8e-05),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.5, col: rgb("#1f4e9c"), fill: none, t: 1.95pt)
  }
  txt(380, 150, [0.5Cr0.5Mo0.25V], size: 12.3pt, fill: ink, anchor: "center")
  txt(560, 42, [幂律失效区], size: 10.6pt, fill: ink, anchor: "center")
  txt(560, 105, [$n=12$], size: 10.6pt, fill: ink, anchor: "center")
  txt(445, 350, [$n=4$], size: 10.6pt, fill: ink, anchor: "center")
  txt(200, 485, [$n=1$], size: 10.6pt, fill: ink, anchor: "center")
  txt(515, 662, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 290, [蠕变速率，1/s], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
})
