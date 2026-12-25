// ============================================================
// 图 2.2 自扩散激活能与蠕变激活能关系
// 原图：figures/fig2.2.png（886×692 px）
// 双对数坐标；红色星号为各金属数据点，黑实线为 1:1 线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 692
#let k = kit(W, H, wcm: 13.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 13.2cm, height: 692 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 20, 1000, 141, 885)
  let Y1(v) = lgmap(v, 20, 1000, 557, 0)
  // 坐标框与刻度
  ln((141, 0), (885, 0), stroke: st(ink, 0.75pt))
  ln((885, 0), (885, 557), stroke: st(ink, 0.75pt))
  ln((141, 557), (885, 557), stroke: st(ink, 0.75pt))
  ln((141, 0), (141, 557), stroke: st(ink, 0.75pt))
  for (v, lab) in ((50, [50]), (100, [100]), (200, [200]), (500, [500]),) {
    let px = X1(v)
    ln((px, 557), (px, 557 + 6), stroke: st(ink, 0.75pt))
    txt(px, 557 + 18, lab, size: 10.5pt)
  }
  for (v, lab) in ((30, [30]), (100, [100]), (200, [200]), (500, [500]),) {
    let py = Y1(v)
    ln((141, py), (141 - 6, py), stroke: st(ink, 0.75pt))
    txt(141 - 10, py, lab, size: 10.5pt, anchor: "east")
  }
  let c1_1 = ((20, 20), (1000, 1000))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1a1a1a"), 1.0pt))
  for (qx, qy) in ((28, 27), (36, 36), (37, 41), (39, 42), (48, 50), (68, 72), (86, 80), (90, 90), (92, 92), (97, 97), (114, 109), (119, 117), (124, 121), (129, 126), (160, 160), (170, 170), (175, 182), (230, 241), (238, 252), (268, 270), (297, 300), (349, 350), (400, 420), (410, 440), (498, 520),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.1, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((28, 27), (36, 36), (37, 41), (39, 42), (48, 50), (68, 72), (86, 80), (90, 90), (92, 92), (97, 97), (114, 109), (119, 117), (124, 121), (129, 126), (160, 160), (170, 170), (175, 182), (230, 241), (238, 252), (268, 270), (297, 300), (349, 350), (400, 420), (410, 440), (498, 520),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 7.1, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  txt(X1(24), Y1(20), [Na], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(33), Y1(22), [K], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(43), Y1(46), [Li], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(63), Y1(55), [In], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(83), Y1(58), [Sn], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(84), Y1(72), [Cd], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(88), Y1(108), [Zn], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(68), Y1(88), [$alpha$-Ti], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(104), Y1(108), [Pb], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(123), Y1(138), [Mg], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(145), Y1(178), [Al], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(167), Y1(172), [Ag], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(178), Y1(198), [Au], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(236), Y1(262), [Cu], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(212), Y1(262), [Ni], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(225), Y1(286), [$alpha$-Fe], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(255), Y1(282), [$beta$-Co], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(272), Y1(302), [$gamma$-Fe], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(330), Y1(372), [Nb], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(360), Y1(392), [Mo], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(410), Y1(392), [Ta], size: 9.2pt, fill: ink, anchor: "center")
  txt(X1(510), Y1(400), [W], size: 9.2pt, fill: ink, anchor: "center")
  txt(760, 530, [1:1], size: 11.0pt, fill: ink, anchor: "center")
  txt(515, 660, [$Q_("creep")$, kJ/mol], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 275, [$Q_("self")$, kJ/mol], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
})
