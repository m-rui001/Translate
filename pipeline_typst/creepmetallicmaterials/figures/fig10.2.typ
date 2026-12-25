// ============================================================
// 图 10.2 18Cr12NiNb(347H) 的 ECCC 10000 h 断裂应力与最小空化应力—温度关系
// 原图：figures/fig10.2.png（886×690 px）
// 半对数纵轴。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 690
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 690 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 525, 725, 95, 860)
  let Y1(v) = lgmap(v, 30, 320, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((550, [550]), (600, [600]), (650, [650]), (700, [700]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((30, [30]), (40, [40]), (50, [50]), (60, [60]), (70, [70]), (80, [80]), (100, [100]), (200, [200]), (300, [300]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((530, 270), (560, 230), (600, 180), (650, 130), (700, 90), (725, 65))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt, dash: "dashed"))
  let c1_2 = ((525, 48), (560, 46), (600, 44), (650, 42), (700, 40), (725, 39))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.8pt))
  txt(560, 130, [18Cr12NiNb（347H）], size: 12.8pt, fill: ink, anchor: "center", weight: "bold")
  txt(450, 655, [温度，°C], size: 11.8pt, fill: ink, anchor: "center")
  txt(30, 320, [应力，MPa], size: 11.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 130, 35, 640, 150, (("dash", rgb("#d62728"), [ECCC 10 000 h 断裂应力]), ("line", rgb("#111111"), [最小空化应力])), size: 9.2pt)
})
