// ============================================================
// 图 14.12 外推误差—外推时间关系
// 原图：figures/fig14.12.png（886×699 px）
// 双对数横轴。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 699
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 699 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 20, 400, 100, 860)
  let Y1(v) = lmap(v, 0, 250, 590, 35)
  // 坐标框与刻度
  ln((100, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 590), stroke: st(ink, 0.75pt))
  ln((100, 590), (860, 590), stroke: st(ink, 0.75pt))
  ln((100, 35), (100, 590), stroke: st(ink, 0.75pt))
  for (v, lab) in ((20, [20]), (50, [50]), (100, [100]), (200, [200]),) {
    let px = X1(v)
    ln((px, 590), (px, 590 + 6), stroke: st(ink, 0.75pt))
    txt(px, 590 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0, [0]), (50, [50]), (100, [100]), (150, [150]), (200, [200]), (250, [250]),) {
    let py = Y1(v)
    ln((100, py), (100 - 6, py), stroke: st(ink, 0.75pt))
    txt(100 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((20, 27), (30, 35), (50, 50), (80, 75), (120, 105), (170, 140), (240, 190), (320, 230), (360, 240))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 2.0pt, dash: "dashed"))
  let c1_2 = ((20, 14), (30, 16), (50, 20), (80, 25), (120, 32), (170, 41), (240, 54), (320, 68), (360, 72))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.9pt, dash: "dotted"))
  txt(480, 647, [外推时间，kh], size: 13.4pt, fill: ink, anchor: "center")
  txt(32, 310, [外推误差，%], size: 13.4pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 420, 45, 850, 140, (("dash", rgb("#d62728"), [无约束]), ("dot", rgb("#1f4e9c"), [约束]),), size: 13.9pt)
})
