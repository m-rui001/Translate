// ============================================================
// 图 11.9 1Cr0.5Mo 535°C 低周疲劳与蠕变滞回线
// 原图：figures/fig11.9.png（1358×660 px）
// a LCF 535°C；b Creep 600°C LCF 535°C。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 660
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 660 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, -1, 1, 85, 400)
  let Y1(v) = lmap(v, -400, 400, 470, 40)
  // 坐标框与刻度
  ln((85, 40), (400, 40), stroke: st(ink, 0.75pt))
  ln((400, 40), (400, 470), stroke: st(ink, 0.75pt))
  ln((85, 470), (400, 470), stroke: st(ink, 0.75pt))
  ln((85, 40), (85, 470), stroke: st(ink, 0.75pt))
  for (v, lab) in ((-1, [-1]), (-0.5, [-0.5]), (0, [0]), (0.5, [0.5]), (1, [1]),) {
    let px = X1(v)
    ln((px, 470), (px, 470 + 6), stroke: st(ink, 0.75pt))
    txt(px, 470 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((-400, [-400]), (-200, [-200]), (0, [0]), (200, [200]), (400, [400]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((-0.95, -330), (-0.8, -280), (-0.5, -140), (-0.2, 20), (0.1, 140), (0.4, 235), (0.7, 290), (0.95, 320), (0.98, 290), (0.8, 235), (0.5, 140), (0.2, 45), (-0.1, -45), (-0.4, -160), (-0.7, -260), (-0.9, -320), (-0.95, -330))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.5pt, dash: "dotted"))
  let c1_2 = ((-0.95, -320), (-0.75, -250), (-0.4, -110), (-0.1, 30), (0.2, 150), (0.5, 240), (0.8, 300), (0.95, 310), (0.95, 290), (0.75, 225), (0.45, 125), (0.15, 30), (-0.15, -65), (-0.45, -175), (-0.75, -270), (-0.95, -320))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dashed"))
  txt(190, 110, [1Cr0.5Mo], size: 6.8pt, fill: ink, anchor: "center")
  txt(190, 140, [LCF 535°C], size: 6.8pt, fill: ink, anchor: "center")
  txt(240, 525, [应变，%], size: 7.9pt, fill: ink, anchor: "center")
  txt(20, 250, [应力，MPa], size: 7.9pt, fill: ink, anchor: "center", angle: -90deg)
  txt(240, 525, [a], size: 7.9pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 270, 360, 400, 450, (("dot", rgb("#111111"), [模型]), ("dash", rgb("#d62728"), [实验])), size: 4.4pt)
  let X2(v) = lmap(v, -1.5, 1.5, 700, 1015)
  let Y2(v) = lmap(v, -300, 300, 470, 40)
  // 坐标框与刻度
  ln((700, 40), (1015, 40), stroke: st(ink, 0.75pt))
  ln((1015, 40), (1015, 470), stroke: st(ink, 0.75pt))
  ln((700, 470), (1015, 470), stroke: st(ink, 0.75pt))
  ln((700, 40), (700, 470), stroke: st(ink, 0.75pt))
  for (v, lab) in ((-1.5, [-1.5]), (-1, [-1]), (-0.5, [-0.5]), (0, [0]), (0.5, [0.5]), (1, [1]), (1.5, [1.5]),) {
    let px = X2(v)
    ln((px, 470), (px, 470 + 6), stroke: st(ink, 0.75pt))
    txt(px, 470 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((-300, [-300]), (-200, [-200]), (-100, [-100]), (0, [0]), (100, [100]), (200, [200]), (300, [300]),) {
    let py = Y2(v)
    ln((700, py), (700 - 6, py), stroke: st(ink, 0.75pt))
    txt(700 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((-1.1, -250), (-0.8, -200), (-0.3, -60), (0.2, 100), (0.7, 210), (1.15, 255), (1.1, 230), (0.8, 160), (0.3, 40), (-0.2, -90), (-0.7, -190), (-1.05, -250), (-1.1, -250))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c2_2 = ((-1.1, -265), (-0.8, -180), (-0.3, -40), (0.2, 115), (0.7, 215), (1.15, 245), (1.1, 210), (0.8, 145), (0.3, 25), (-0.2, -105), (-0.7, -215), (-1.05, -265))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dashed"))
  txt(830, 90, [1Cr0.5Mo], size: 6.8pt, fill: ink, anchor: "center")
  txt(830, 120, [蠕变 600°C], size: 6.8pt, fill: ink, anchor: "center")
  txt(830, 150, [LCF 535°C], size: 6.8pt, fill: ink, anchor: "center")
  txt(860, 525, [应变，%], size: 7.9pt, fill: ink, anchor: "center")
  txt(640, 250, [应力，MPa], size: 7.9pt, fill: ink, anchor: "center", angle: -90deg)
  txt(860, 525, [b], size: 7.9pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 860, 360, 1010, 445, (("dot", rgb("#1f4e9c"), [模型]), ("dash", rgb("#d62728"), [实验])), size: 4.4pt)
})
