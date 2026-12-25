// 图 4.5 大气（a）与海水（b）中的声速剖面
#set page(width: 14.384cm, height: 6.623cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1095
#let H = 482
#let u = 14 / W
#let P(x, y) = ((x + 15) * u, -(y + 18) * u)
#let ink = luma(30)
#let gl = luma(170)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== (a) 大气声速 vs 高度 =====
  draw.content(P(70, 30), anchor: "west", text(size: 11pt, fill: ink)[a)])
  let ax0 = 130
  let ax1 = 560
  let ay0 = 66
  let ay1 = 450
  draw.line(P(ax0, ay0), P(ax0, ay1), stroke: 1.0pt + ink)
  draw.line(P(ax0, ay1), P(ax1, ay1), stroke: 1.0pt + ink)
  // 网格
  for i in range(1, 7) {
    let x = ax0 + i / 6 * (ax1 - ax0)
    draw.line(P(x, ay0), P(x, ay1), stroke: 0.35pt + gl)
  }
  for i in range(1, 6) {
    let y = ay1 - i / 6 * (ay1 - ay0)
    draw.line(P(ax0, y), P(ax1, y), stroke: 0.35pt + gl)
  }
  // x 轴刻度与标签（顶部）
  for (i, s) in ((0, "280"), (1, "300"), (2, "320"), (3, "340")) {
    let x = ax0 + i / 3 * (ax1 - ax0)
    draw.line(P(x, ay0), P(x, ay0 + 6), stroke: 0.8pt + ink)
    draw.content(P(x, ay0 - 12), anchor: "center", text(size: 8.6pt, fill: ink)[#s])
  }
  draw.content(P(ax1 + 26, ay0 - 12), anchor: "west", text(size: 8.6pt, fill: ink)[m/s])
  // y 轴刻度（0..12000，每 2000）
  for (i, s) in ((0, "0"), (1, "2000"), (2, "4000"), (3, "6000"), (4, "8000"), (5, "10000"), (6, "12000")) {
    let y = ay1 - i / 6 * (ay1 - ay0)
    draw.line(P(ax0 - 6, y), P(ax0, y), stroke: 0.8pt + ink)
    draw.content(P(ax0 - 12, y), anchor: "east", text(size: 8.6pt, fill: ink)[#s])
  }
  draw.content(P(30, (ay0 + ay1) / 2), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[高度（m）]))
  // 曲线：声速随高度降低（约 295 m/s 地面，11000 m 处 293 m/s，再往上恒定）
  let cx(f) = ax0 + (f - 280) / 60 * (ax1 - ax0)
  let pts = ((295, 450), (295, 420), (293.5, 412), (290, 380), (290, 355), (285, 310), (285, 260), (280, 220), (280, 190), (270, 150), (267, 60), (267, 42))
  draw.line(..pts.map(((v, y)) => P(cx(v), y)), stroke: 1.8pt + ink)

  // ===== (b) 海水声速 vs 深度 =====
  draw.content(P(600, 30), anchor: "west", text(size: 11pt, fill: ink)[b)])
  let bx0 = 660
  let bx1 = 1060
  let by0 = 66
  let by1 = 450
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 1.0pt + ink)
  draw.line(P(bx0, by1), P(bx1, by1), stroke: 1.0pt + ink)
  // 网格
  for i in range(1, 4) {
    let x = bx0 + i / 4 * (bx1 - bx0)
    draw.line(P(x, by0), P(x, by1), stroke: 0.35pt + gl)
  }
  for i in range(1, 8) {
    let y = by1 - i / 8 * (by1 - by0)
    draw.line(P(bx0, y), P(bx1, y), stroke: 0.35pt + gl)
  }
  // x 轴刻度（顶部 1420..1520，每 20）
  for (i, s) in ((0, "1420"), (1, "1440"), (2, "1460"), (3, "1480"), (4, "1500"), (5, "1520")) {
    let x = bx0 + i / 5 * (bx1 - bx0)
    draw.line(P(x, by0), P(x, by0 + 6), stroke: 0.8pt + ink)
    draw.content(P(x, by0 - 12), anchor: "center", text(size: 8.6pt, fill: ink)[#s])
  }
  draw.content(P(bx1 + 26, by0 - 12), anchor: "west", text(size: 8.6pt, fill: ink)[m/s])
  // y 轴刻度（0..4000，每 500）
  for (i, s) in ((0, "0"), (1, "500"), (2, "1000"), (3, "1500"), (4, "2000"), (5, "2500"), (6, "3000"), (7, "3500"), (8, "4000")) {
    let y = by1 - i / 8 * (by1 - by0)
    draw.line(P(bx0 - 6, y), P(bx0, y), stroke: 0.8pt + ink)
    draw.content(P(bx0 - 12, y), anchor: "east", text(size: 8.6pt, fill: ink)[#s])
  }
  draw.content(P(596, (by0 + by1) / 2), anchor: "center", text(size: 11pt, fill: ink, rotate(-90deg, reflow: true)[水深（m）]))
  let fx(v) = bx0 + (v - 1420) / 100 * (bx1 - bx0)
  let dy(d) = by1 - d / 4000 * (by1 - by0)
  // 赤道剖面（实线）：表层 1508 快速下降，约 600 m 处 ~1483，之后近似线性增到 4000 m 处 1500
  let eq = ((1508, 0), (1502, 30), (1490, 120), (1484, 600), (1481, 900), (1479, 1300), (1480, 1500), (1485, 2000), (1491, 2500), (1495, 3000), (1502, 3500), (1509, 4000))
  draw.line(..eq.map(((v, d)) => P(fx(v), dy(d))), stroke: 2.0pt + ink)
  // 极地剖面（虚线）：表层 1440，随深度增加，约 1500 m 与赤道剖面汇合
  let pol = ((1440, 0), (1452, 150), (1462, 400), (1468, 600), (1472, 900), (1476, 1200), (1480, 1500), (1481, 1650))
  let ppts = pol.map(((v, d)) => P(fx(v), dy(d)))
  draw.line(..ppts, stroke: (paint: ink, thickness: 1.6pt, dash: (5pt, 4pt)))
  // 标注与箭头
  draw.content(P(930, 140), anchor: "west", text(size: 8.8pt, fill: ink)[赤道])
  draw.content(P(930, 162), anchor: "west", text(size: 8.8pt, fill: ink)[剖面])
  draw.line(P(923, 155), P(fx(1485), dy(180)), stroke: 0.8pt + ink)
  draw.line(..(P(fx(1485), dy(180)), P(fx(1485) - 10, dy(180) - 6), P(fx(1485) - 10, dy(180) + 6)), close: true, fill: ink, stroke: none)
  draw.content(P(760, 230), anchor: "west", text(size: 8.8pt, fill: ink)[极区剖面])
  draw.line(P(758, 264), P(fx(1470), dy(850)), stroke: 0.8pt + ink)
  draw.line(..(P(fx(1470), dy(850)), P(fx(1470) + 10, dy(850) - 4), P(fx(1470) + 8, dy(850) + 6)), close: true, fill: ink, stroke: none)
})
