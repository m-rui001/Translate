// ============================================================
// 图 11.11 PM2000 1200°C 低周疲劳应力—应变回线（快、慢加载）
// 原图：figures/fig11.11.png（1358×620 px）
// a 正常；b slow。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 620
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 620 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, -0.006, 0.006, 85, 400)
  let Y1(v) = lmap(v, -60, 60, 440, 40)
  // 坐标框与刻度
  ln((85, 40), (400, 40), stroke: st(ink, 0.75pt))
  ln((400, 40), (400, 440), stroke: st(ink, 0.75pt))
  ln((85, 440), (400, 440), stroke: st(ink, 0.75pt))
  ln((85, 40), (85, 440), stroke: st(ink, 0.75pt))
  for (v, lab) in ((-0.006, [-6]), (-0.004, [-4]), (-0.002, [-2]), (0, [0]), (0.002, [2]), (0.004, [4]),) {
    let px = X1(v)
    ln((px, 440), (px, 440 + 6), stroke: st(ink, 0.75pt))
    txt(px, 440 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((-60, [-60]), (-40, [-40]), (-20, [-20]), (0, [0]), (20, [20]), (40, [40]), (60, [60]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((-0.005, 50), (-0.004, 51), (-0.002, 50), (0, 48), (0.002, 46), (0.004, 43), (0.005, 40), (0.0054, 15), (0.0055, -40), (-0.0052, -50), (-0.0055, -45), (-0.005, 20), (-0.0048, 45), (-0.0045, 50))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((-0.0046, -48), (-0.0051, -30), (-0.0053, 0), (-0.0052, 30), (-0.0048, 50), (-0.003, 49), (-0.001, 49), (0.0005, 49), (0.0015, 49), (0.0025, 48), (0.0035, 47), (0.0042, 45), (0.0048, 42), (0.0052, 38), (0.0054, 10), (0.0052, -20), (0.0046, -40), (0.0035, -44), (0.0025, -45), (0.0015, -45), (0, -44), (-0.0015, -46), (-0.003, -47), (-0.0042, -48), (-0.005, -35),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 5.8, col: rgb("#111111"), fill: none, t: 1.82pt)
  }
  txt(270, 130, [PM2000 LCF 1200°C], size: 6.3pt, fill: ink, anchor: "center")
  txt(240, 494, [应变], size: 7.1pt, fill: ink, anchor: "center")
  txt(20, 240, [应力], size: 7.1pt, fill: ink, anchor: "center", angle: -90deg)
  txt(240, 500, [a], size: 7.1pt, fill: ink, anchor: "center")
  txt(370, 445, [$times 10^(-3)$], size: 5.8pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 180, 250, 390, 340, (("dash", rgb("#b050a0"), [模型]), ("x", rgb("#111111"), [实验])), size: 5.0pt)
  let X2(v) = lmap(v, -0.006, 0.006, 700, 1015)
  let Y2(v) = lmap(v, -60, 60, 440, 40)
  // 坐标框与刻度
  ln((700, 40), (1015, 40), stroke: st(ink, 0.75pt))
  ln((1015, 40), (1015, 440), stroke: st(ink, 0.75pt))
  ln((700, 440), (1015, 440), stroke: st(ink, 0.75pt))
  ln((700, 40), (700, 440), stroke: st(ink, 0.75pt))
  for (v, lab) in ((-0.006, [-6]), (-0.004, [-4]), (-0.002, [-2]), (0, [0]), (0.002, [2]), (0.004, [4]),) {
    let px = X2(v)
    ln((px, 440), (px, 440 + 6), stroke: st(ink, 0.75pt))
    txt(px, 440 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((-60, [-60]), (-40, [-40]), (-20, [-20]), (0, [0]), (20, [20]), (40, [40]), (60, [60]),) {
    let py = Y2(v)
    ln((700, py), (700 - 6, py), stroke: st(ink, 0.75pt))
    txt(700 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((-0.005, 41), (-0.004, 44), (-0.002, 44), (0, 42), (0.002, 42), (0.004, 42), (0.005, 43), (0.0055, 20), (0.0056, -30), (-0.0052, -46), (-0.0055, -40), (-0.0052, 20), (-0.005, 40), (-0.0046, 42))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((-0.0048, -46), (-0.0052, -35), (-0.0053, -10), (-0.0052, 20), (-0.005, 40), (-0.0045, 42), (-0.0035, 45), (-0.0025, 44), (-0.0015, 42), (-0.0005, 42), (0.0005, 43), (0.0015, 42), (0.0025, 43), (0.0035, 42), (0.0042, 43), (0.0048, 44), (0.0052, 42), (0.0054, 25), (0.0052, -10), (0.0048, -30), (0.004, -40), (0.003, -44), (0.002, -45), (0.001, -45), (0, -44), (-0.001, -44), (-0.002, -45), (-0.003, -45), (-0.004, -46), (-0.0047, -46),) {
    marker(X2(qx), Y2(qy), shape: "x", r: 5.8, col: rgb("#111111"), fill: none, t: 1.82pt)
  }
  txt(890, 130, [PM2000 LCF 1200°C（慢速）], size: 6.3pt, fill: ink, anchor: "center")
  txt(860, 494, [应变], size: 7.1pt, fill: ink, anchor: "center")
  txt(640, 240, [应力], size: 7.1pt, fill: ink, anchor: "center", angle: -90deg)
  txt(860, 500, [b], size: 7.1pt, fill: ink, anchor: "center")
  txt(980, 445, [$times 10^(-3)$], size: 5.8pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 800, 250, 1010, 340, (("dash", rgb("#b050a0"), [模型]), ("x", rgb("#111111"), [实验])), size: 5.0pt)
})
