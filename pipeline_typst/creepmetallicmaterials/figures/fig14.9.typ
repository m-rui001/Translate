// ============================================================
// 图 14.9 Super304H 预测—观察断裂时间与重析出相曲线
// 原图：figures/fig14.9.png（1358×622 px）
// a PAT 2.1；b PAT 1.2。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1358
#let H = 622
#let k = kit(W, H, wcm: 14.2)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 14.2cm, height: 622 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 30, 200000, 85, 630)
  let Y1(v) = lgmap(v, 30, 200000, 520, 40)
  // 坐标框与刻度
  ln((85, 40), (630, 40), stroke: st(ink, 0.75pt))
  ln((630, 40), (630, 520), stroke: st(ink, 0.75pt))
  ln((85, 520), (630, 520), stroke: st(ink, 0.75pt))
  ln((85, 40), (85, 520), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [$10^2$]), (10000, [$10^4$]),) {
    let px = X1(v)
    ln((px, 520), (px, 520 + 6), stroke: st(ink, 0.75pt))
    txt(px, 520 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]),) {
    let py = Y1(v)
    ln((85, py), (85 - 6, py), stroke: st(ink, 0.75pt))
    txt(85 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c1_1 = ((30, 30), (200000, 200000))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.6pt))
  let c1_2 = ((30, 120), (60000, 200000))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.4pt))
  for (qx, qy) in ((50, 80), (80, 90), (120, 100), (150, 110), (200, 130), (250, 150), (300, 140), (400, 180), (500, 220), (600, 200), (700, 250), (800, 280), (900, 260), (1000, 300), (1200, 350), (1500, 400), (1800, 500), (2200, 600), (2500, 550), (3000, 700), (3500, 800), (4000, 750), (5000, 900), (6000, 1000), (7000, 1200), (8000, 1100), (9000, 1400), (10000, 1600), (12000, 1800), (15000, 2200), (18000, 2600), (22000, 3000), (25000, 2800), (30000, 3500), (35000, 4000), (40000, 4500), (50000, 5500), (60000, 6500), (70000, 7500), (80000, 8500), (100000, 10000), (120000, 13000), (140000, 15000), (160000, 18000), (180000, 20000), (200000, 25000), (100000, 18000), (120000, 20000), (150000, 22000), (160000, 24000), (140000, 16000), (120000, 14000), (100000, 11000), (90000, 9000), (80000, 8000), (70000, 6500), (60000, 5500), (50000, 4500), (40000, 3500), (30000, 2800), (25000, 2300), (20000, 1900), (15000, 1500), (12000, 1200), (10000, 1000), (8000, 850), (6000, 700), (5000, 600), (4000, 500), (3000, 420), (2500, 350), (2000, 300), (1500, 230), (1200, 190), (1000, 160), (800, 130), (600, 110), (500, 95), (400, 85), (300, 75), (250, 65), (200, 55),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 5.8, col: rgb("#d62728"), fill: none, t: 1.82pt)
  }
  txt(300, 95, [Super304H], size: 8.6pt, fill: ink, anchor: "center")
  txt(520, 465, [PAT 2.1], size: 8.6pt, fill: ink, anchor: "center")
  txt(360, 576, [Obs. 断裂时间，h], size: 8.3pt, fill: ink, anchor: "center")
  txt(25, 280, [Pred. 断裂时间，h], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(360, 595, [a], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 420, 330, 700, 445, (("o", rgb("#d62728"), [断裂时间]), ("line", rgb("#111111"), [2σ]), ("line", rgb("#d62728"), [2.5σ]), ("dashdot", rgb("#1f4e9c"), [回归]),), size: 5.8pt)
  let X2(v) = lgmap(v, 30, 1.2e+06, 800, 1300)
  let Y2(v) = lgmap(v, 28, 400, 520, 40)
  // 坐标框与刻度
  ln((800, 40), (1300, 40), stroke: st(ink, 0.75pt))
  ln((1300, 40), (1300, 520), stroke: st(ink, 0.75pt))
  ln((800, 520), (1300, 520), stroke: st(ink, 0.75pt))
  ln((800, 40), (800, 520), stroke: st(ink, 0.75pt))
  for (v, lab) in ((100, [$10^2$]), (1000, [$10^3$]), (10000, [$10^4$]), (100000, [$10^5$]), (1000000, [$10^6$]),) {
    let px = X2(v)
    ln((px, 520), (px, 520 + 6), stroke: st(ink, 0.75pt))
    txt(px, 520 + 18, lab, size: 7.4pt)
  }
  for (v, lab) in ((30, [30]), (50, [50]), (100, [100]), (200, [200]),) {
    let py = Y2(v)
    ln((800, py), (800 - 6, py), stroke: st(ink, 0.75pt))
    txt(800 - 10, py, lab, size: 7.4pt, anchor: "east")
  }
  let c2_1 = ((30, 300), (100, 280), (1000, 245), (10000, 195), (100000, 140), (400000, 95), (800000, 70))
  pl(c2_1.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.9pt))
  let c2_2 = ((30, 260), (100, 240), (1000, 205), (10000, 160), (100000, 110), (400000, 72), (1000000, 50))
  pl(c2_2.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt, dash: "dotted"))
  let c2_3 = ((30, 220), (100, 200), (1000, 170), (10000, 130), (100000, 88), (400000, 56), (1200000, 38))
  pl(c2_3.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dashed"))
  let c2_4 = ((30, 185), (100, 168), (1000, 140), (10000, 105), (100000, 70), (400000, 44), (800000, 30))
  pl(c2_4.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.7pt, dash: "dashed"))
  let c2_5 = ((30, 155), (100, 140), (1000, 115), (10000, 85), (100000, 55), (400000, 33))
  pl(c2_5.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.7pt))
  let c2_6 = ((30, 130), (100, 118), (1000, 95), (10000, 68), (100000, 42))
  pl(c2_6.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#b050a0"), 1.7pt, dash: "dotted"))
  let c2_7 = ((30, 115), (100, 104), (1000, 82), (10000, 57), (100000, 34))
  pl(c2_7.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#111111"), 1.7pt, dash: "dashed"))
  let c2_8 = ((30, 95), (100, 85), (1000, 65), (10000, 42))
  pl(c2_8.map(q => (X2(q.at(0)), Y2(q.at(1)))), stroke: st(rgb("#d62728"), 1.7pt, dash: "dashed"))
  txt(1050, 90, [Super304H], size: 8.6pt, fill: ink, anchor: "center")
  txt(1010, 440, [PAT 1.2], size: 8.6pt, fill: ink, anchor: "center")
  txt(1060, 576, [断裂时间，h], size: 8.3pt, fill: ink, anchor: "center")
  txt(715, 280, [蠕变应力，MPa], size: 8.3pt, fill: ink, anchor: "center", angle: -90deg)
  txt(1060, 595, [b], size: 8.3pt, fill: ink, anchor: "center")
  // 图例
  legend(k, 825, 250, 1115, 470, (("line", rgb("#d62728"), [600°C]), ("dot", rgb("#1f4e9c"), [625°C]), ("dash", rgb("#b050a0"), [650°C]), ("dash", rgb("#111111"), [675°C]), ("line", rgb("#1f4e9c"), [700°C]), ("dot", rgb("#b050a0"), [725°C]), ("dash", rgb("#111111"), [750°C]), ("dash", rgb("#d62728"), [775°C]),), size: 5.8pt)
})
