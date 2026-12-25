// ============================================================
// 图 11.10 1Cr0.5Mo 保温 5 min 滞回线
// 原图：figures/fig11.10.png（1358×640 px）
// a Creep 600°C LCF 535°C 热处理 5 min；b Creep 560°C LCF 535°C 热处理 5 min。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 640
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 640 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, -1, 1, 85, 400)
  let Y1(v) = lmap(v, -400, 300, 460, 40)
  // 坐标框与刻度
  ln((85, 40), (400, 40), stroke: st(ink, 0.75pt))
  ln((400, 40), (400, 460), stroke: st(ink, 0.75pt))
  ln((85, 460), (400, 460), stroke: st(ink, 0.75pt))
  ln((85, 40), (85, 460), stroke: st(ink, 0.75pt))
  for (v, lab) in ((-1, [-1]), (-0.5, [-0.5]), (0, [0]), (0.5, [0.5]), (1, [1]),) {
    let px = X1(v)
    ln((px, 460), (px, 460 + 6), stroke: st(ink, 0.75pt))
    txt(px, 460 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((-400, [-400]), (-300, [-300]), (-200, [-200]), (-100, [-100]), (0, [0]), (100, [100]), (200, [200]), (300, [300]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((-0.92, -310), (-0.75, -250), (-0.4, -100), (-0.1, 35), (0.2, 140), (0.5, 220), (0.8, 268), (0.95, 280), (0.95, 260), (0.75, 200), (0.45, 110), (0.15, 15), (-0.15, -80), (-0.45, -175), (-0.75, -255), (-0.92, -310))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_2 = ((-0.92, -320), (-0.75, -260), (-0.4, -120), (-0.1, 30), (0.2, 150), (0.5, 230), (0.8, 275), (0.95, 285), (0.95, 255), (0.75, 190), (0.45, 95), (0.15, -5), (-0.15, -110), (-0.45, -215), (-0.75, -295), (-0.92, -320))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dashed"))
  txt(185, 95, [1Cr0.5Mo], size: 6.8pt, fill: ink, anchor: "center")
  txt(185, 125, [LCF 535°C], size: 6.8pt, fill: ink, anchor: "center")
  txt(185, 155, [热处理 5 min], size: 6.8pt, fill: ink, anchor: "center")
  txt(240, 515, [应变，%], size: 7.9pt, fill: ink, anchor: "center")
  txt(20, 245, [应力，MPa], size: 7.9pt, fill: ink, anchor: "center", angle: -90deg)
  txt(240, 520, [a], size: 7.9pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 260, 350, 400, 445, (("dot", rgb("#1f4e9c"), [模型]), ("dash", rgb("#d62728"), [实验])), size: 4.4pt)
  let X2(v) = lmap(v, -1.5, 1.5, 700, 1015)
  let Y2(v) = lmap(v, -300, 300, 460, 40)
  // 坐标框与刻度
  ln((700, 40), (1015, 40), stroke: st(ink, 0.75pt))
  ln((1015, 40), (1015, 460), stroke: st(ink, 0.75pt))
  ln((700, 460), (1015, 460), stroke: st(ink, 0.75pt))
  ln((700, 40), (700, 460), stroke: st(ink, 0.75pt))
  for (v, lab) in ((-1.5, [-1.5]), (-1, [-1]), (-0.5, [-0.5]), (0, [0]), (0.5, [0.5]), (1, [1]), (1.5, [1.5]),) {
    let px = X2(v)
    ln((px, 460), (px, 460 + 6), stroke: st(ink, 0.75pt))
    txt(px, 460 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((-300, [-300]), (-200, [-200]), (-100, [-100]), (0, [0]), (100, [100]), (200, [200]), (300, [300]),) {
    let py = Y2(v)
    ln((700, py), (700 - 6, py), stroke: st(ink, 0.75pt))
    txt(700 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((-1.1, -250), (-0.8, -195), (-0.3, -50), (0.2, 110), (0.7, 210), (1.15, 250), (1.1, 225), (0.8, 155), (0.3, 35), (-0.2, -100), (-0.7, -195), (-1.05, -250))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c2_2 = ((-1.1, -255), (-0.8, -195), (-0.3, -55), (0.2, 105), (0.7, 205), (1.15, 245), (1.1, 220), (0.8, 150), (0.3, 25), (-0.2, -110), (-0.7, -205), (-1.05, -255))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.5pt, dash: "dashed"))
  txt(830, 90, [1Cr0.5Mo], size: 6.8pt, fill: ink, anchor: "center")
  txt(830, 120, [蠕变 560°C], size: 6.8pt, fill: ink, anchor: "center")
  txt(830, 150, [LCF 535°C], size: 6.8pt, fill: ink, anchor: "center")
  txt(830, 180, [热处理 5 min], size: 6.8pt, fill: ink, anchor: "center")
  txt(860, 515, [应变，%], size: 7.9pt, fill: ink, anchor: "center")
  txt(640, 245, [应力，MPa], size: 7.9pt, fill: ink, anchor: "center", angle: -90deg)
  txt(860, 520, [b], size: 7.9pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 860, 350, 1010, 445, (("dot", rgb("#1f4e9c"), [模型]), ("dash", rgb("#d62728"), [实验])), size: 4.4pt)
})
