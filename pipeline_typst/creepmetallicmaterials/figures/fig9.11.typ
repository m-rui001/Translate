// ============================================================
// 图 9.11 Zn22Al 亚晶与晶粒尺寸—应力关系
// 原图：figures/fig9.11.png（886×705 px）
// 双对数坐标；亚晶尺寸与晶粒尺寸。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 705
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 705 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 50, 220, 95, 860)
  let Y1(v) = lgmap(v, 1.2, 5, 610, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 610), stroke: st(ink, 0.75pt))
  ln((95, 610), (860, 610), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 610), stroke: st(ink, 0.75pt))
  for (v, lab) in ((50, [50]), (70, [70]), (100, [100]), (200, [200]),) {
    let px = X1(v)
    ln((px, 610), (px, 610 + 6), stroke: st(ink, 0.75pt))
    txt(px, 610 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((2, [2]), (3, [3]), (4, [4]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((50, 4.6), (70, 3.6), (100, 2.7), (150, 1.8), (200, 1.25))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((58, 4.15), (58, 1.3))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.6pt, dash: "dotted"))
  txt(500, 110, [Zn22Al], size: 15.0pt, fill: ink, anchor: "center", weight: "bold")
  txt(480, 666, [应力，MPa], size: 12.8pt, fill: ink, anchor: "center")
  txt(30, 320, [晶粒与亚晶尺寸，$mu$m], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 570, 45, 850, 180, (("line", rgb("#d62728"), [亚晶]), ("dot", rgb("#1f4e9c"), [晶粒])), size: 10.3pt)
})
