// ============================================================
// 图 11.3 1Cr0.5Mo 弹性及塑性应变范围—裂纹萌生循环数
// 原图：figures/fig11.3.png（1358×695 px）
// a 弹性应变范围；b 塑性应变范围。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1400
#let H = 870
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 870 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 250, 4500, 80, 620)
  let Y1(v) = lgmap(v, 0.22, 0.5, 560, 45)
  // 坐标框与刻度
  ln((80, 45), (620, 45), stroke: st(ink, 0.75pt))
  ln((620, 45), (620, 560), stroke: st(ink, 0.75pt))
  ln((80, 560), (620, 560), stroke: st(ink, 0.75pt))
  ln((80, 45), (80, 560), stroke: st(ink, 0.75pt))
  for (v, lab) in ((500, [500]), (1000, [1000]), (2000, [2000]),) {
    let px = X1(v)
    ln((px, 560), (px, 560 + 6), stroke: st(ink, 0.75pt))
    txt(px, 560 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.25, [0.25]), (0.3, [0.3]), (0.35, [0.35]), (0.4, [0.4]), (0.45, [0.45]),) {
    let py = Y1(v)
    ln((80, py), (80 - 6, py), stroke: st(ink, 0.75pt))
    txt(80 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((300, 0.46), (600, 0.43), (1200, 0.38), (2500, 0.33), (4000, 0.3))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c1_2 = ((300, 0.37), (600, 0.35), (1200, 0.33), (2500, 0.31), (4000, 0.3))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c1_3 = ((300, 0.34), (600, 0.32), (1200, 0.3), (2500, 0.285), (4000, 0.28))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  let c1_4 = ((600, 0.25), (1200, 0.24), (2500, 0.235))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  let c1_5 = ((250, 0.36), (500, 0.34), (1000, 0.325))
  pl(c1_5.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt))
  for (qx, qy) in ((300, 0.46), (700, 0.43), (1200, 0.385), (3600, 0.33),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 7.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((300, 0.375), (500, 0.355), (700, 0.35), (1000, 0.335),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.1, col: rgb("#1f4e9c"), fill: none, t: 2.47pt)
  }
  for (qx, qy) in ((300, 0.345), (500, 0.33), (700, 0.325), (1000, 0.315),) {
    marker(X1(qx), Y1(qy), shape: "+", r: 8.2, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((600, 0.25), (750, 0.245), (1000, 0.24), (3000, 0.24),) {
    marker(X1(qx), Y1(qy), shape: "d", r: 7.1, col: rgb("#111111"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((250, 0.365), (340, 0.355), (450, 0.34),) {
    marker(X1(qx), Y1(qy), shape: "s", r: 7.1, col: rgb("#1f4e9c"), fill: none, t: 2.34pt)
  }
  txt(350, 105, [1Cr0.5Mo], size: 7.5pt, fill: ink, anchor: "center")
  txt(350, 140, [535°C], size: 7.5pt, fill: ink, anchor: "center")
  txt(350, 606, [至裂纹萌生的循环数], size: 8.3pt, fill: ink, anchor: "center")
  txt(14, 300, [弹性应变范围，%], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(350, 636, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  let X2(v) = lgmap(v, 250, 4500, 830, 1370)
  let Y2(v) = lgmap(v, 0.4, 2.6, 560, 45)
  // 坐标框与刻度
  ln((830, 45), (1370, 45), stroke: st(ink, 0.75pt))
  ln((1370, 45), (1370, 560), stroke: st(ink, 0.75pt))
  ln((830, 560), (1370, 560), stroke: st(ink, 0.75pt))
  ln((830, 45), (830, 560), stroke: st(ink, 0.75pt))
  for (v, lab) in ((500, [500]), (1000, [1000]), (2000, [2000]),) {
    let px = X2(v)
    ln((px, 560), (px, 560 + 6), stroke: st(ink, 0.75pt))
    txt(px, 560 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((0.5, [0.5]), (1, [1]), (2, [2]),) {
    let py = Y2(v)
    ln((830, py), (830 - 6, py), stroke: st(ink, 0.75pt))
    txt(830 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((300, 2.1), (500, 1.6), (1000, 1.1), (2000, 0.72), (4000, 0.45))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt))
  let c2_2 = ((300, 2.3), (500, 1.8), (1000, 1.25), (2000, 0.85), (4000, 0.52))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.5pt, dash: "dotted"))
  let c2_3 = ((300, 1.7), (500, 1.25), (1000, 0.85), (2000, 0.55))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.5pt, dash: "dashed"))
  let c2_4 = ((300, 1.5), (600, 1), (1200, 0.62), (2500, 0.42))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.4pt, dash: "dashed"))
  let c2_5 = ((300, 1.35), (600, 0.82), (1200, 0.52))
  pl(c2_5.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.4pt))
  for (qx, qy) in ((320, 1.95), (480, 1.5), (900, 0.85), (1700, 0.62), (3400, 0.42),) {
    marker(X2(qx), Y2(qy), shape: "o", r: 7.8, col: rgb("#d62728"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((330, 2.55), (480, 1.9), (700, 1.4), (1700, 0.72),) {
    marker(X2(qx), Y2(qy), shape: "x", r: 7.1, col: rgb("#111111"), fill: none, t: 2.47pt)
  }
  for (qx, qy) in ((330, 1.7), (480, 1.2), (700, 0.95), (1700, 0.6),) {
    marker(X2(qx), Y2(qy), shape: "+", r: 8.2, col: rgb("#b050a0"), fill: none, t: 2.60pt)
  }
  for (qx, qy) in ((340, 1.4), (490, 0.86), (720, 0.65), (950, 0.58), (1700, 0.4),) {
    marker(X2(qx), Y2(qy), shape: "d", r: 7.1, col: rgb("#111111"), fill: none, t: 2.34pt)
  }
  for (qx, qy) in ((360, 0.45),) {
    marker(X2(qx), Y2(qy), shape: "s", r: 7.1, col: rgb("#1f4e9c"), fill: none, t: 2.34pt)
  }
  txt(1200, 300, [1Cr0.5Mo], size: 7.5pt, fill: ink, anchor: "center")
  txt(1200, 335, [535°C], size: 7.5pt, fill: ink, anchor: "center")
  txt(1100, 606, [至裂纹萌生的循环数], size: 8.3pt, fill: ink, anchor: "center")
  txt(758, 300, [塑性应变范围，%], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1100, 636, [b], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  // 图例统一置于各面板下方，避免遮挡数据
  legend(k, 80, 662, 620, 847, (("o", rgb("#d62728"), [CC]), ("x", rgb("#1f4e9c"), [预蠕变 560°C]), ("+", rgb("#b050a0"), [预蠕变 600°C]), ("d", rgb("#111111"), [保载时间 5 min]), ("s", rgb("#1f4e9c"), [保载时间 5 min])), size: 7.5pt)
  legend(k, 830, 662, 1370, 847, (("o", rgb("#d62728"), [CC]), ("x", rgb("#1f4e9c"), [预蠕变 560°C]), ("+", rgb("#b050a0"), [预蠕变 600°C]), ("d", rgb("#111111"), [保载时间 5 min]), ("s", rgb("#1f4e9c"), [保载时间 5 min])), size: 7.5pt)
})
