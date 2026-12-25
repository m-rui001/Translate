// 图 9.8：通过映射 φ 将复杂非线性问题变换为线性问题
#import "../fig_common.typ": *
#let W = 1381
#let H = 620
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  rect(P, 10, 8, 620, 615, fill: white, stroke: black, w: 2.4pt)
  rect(P, 760, 8, 1372, 615, fill: white, stroke: black, w: 2.4pt)
  // 映射箭头
  draw.line(P(630, 310), P(755, 310), stroke: (paint: black, thickness: 2pt))
  poly(P, ((735, 296), (760, 310), (735, 324)), fill: black, stroke: none, close: true)
  draw.content(P(692, 262), text(size: 24pt, "ϕ"), anchor: "center", padding: 0pt)
  // ===== 左面板：非线性边界 =====
  // 红色粗曲线（S 形）
  let curve(t) = (200 + 150 * t + 70 * calc.sin(t * 5.4), 140 + 360 * t - 150 * calc.sin(t * 4.2))
  let pts = range(41).map(i => curve(i / 40))
  poly(P, pts, color: rgb("#e03a2a"), w: 7pt, stroke: rgb("#e03a2a"))
  // 虚线间隔边界（沿曲线偏移）
  let p1 = range(41).map(i => { let q = curve(i / 40); (q.at(0) - 42 + 18 * calc.sin(i / 5), q.at(1)) })
  let p2 = range(41).map(i => { let q = curve(i / 40); (q.at(0) + 42 + 18 * calc.sin(i / 5), q.at(1)) })
  poly(P, p1, color: black, w: 2pt, stroke: black)
  poly(P, p2, color: black, w: 2pt, stroke: black)
  // 散点：圆（左/下）与三角（右/上）
  let circles = ((28, 70), (55, 140), (35, 190), (65, 270), (30, 320), (75, 380), (120, 420), (100, 460), (150, 490), (180, 440), (210, 470), (250, 395), (300, 420), (350, 470), (400, 510), (440, 550), (300, 300), (360, 330), (470, 570), (485, 470), (440, 420), (340, 360), (270, 350), (210, 290), (130, 330), (80, 240), (140, 190), (170, 120))
  let tris = ((480, 60), (540, 45), (590, 150), (600, 350), (520, 450), (500, 380), (470, 300), (380, 200), (280, 90), (350, 120), (430, 150), (520, 250), (600, 250), (350, 500), (420, 520), (180, 560), (240, 580), (310, 590), (150, 600), (250, 520))
  for (x, y) in circles { draw.circle(P(x, y), radius: 14 * u, fill: rgb("#c8c8c8"), stroke: rgb("#555555"), w: 0.8pt) }
  for (x, y) in tris { poly(P, ((x, y - 15), (x + 15, y + 12), (x - 15, y + 12)), fill: rgb("#d8d8d8"), stroke: rgb("#555555"), w: 0.8pt, close: true) }
  // ===== 右面板：线性边界 =====
  draw.line(P(905, 20), P(1305, 615), stroke: (paint: rgb("#e03a2a"), thickness: 8pt))
  draw.line(P(860, 20), P(1260, 615), stroke: (paint: black, thickness: 2pt, dash: (8pt, 6pt)))
  draw.line(P(950, 20), P(1350, 615), stroke: (paint: black, thickness: 2pt, dash: (8pt, 6pt)))
  let rc = ((790, 80), (830, 60), (860, 130), (845, 220), (880, 280), (790, 180), (840, 300), (920, 360), (950, 440), (980, 330), (880, 470), (915, 510), (860, 540), (900, 580), (960, 520), (1040, 560), (1100, 500), (1150, 470), (1010, 420), (1090, 400), (1180, 440), (1120, 360), (1050, 330), (940, 250), (980, 240), (870, 170))
  let rt = ((1170, 80), (1260, 70), (1340, 120), (1280, 180), (1210, 160), (1300, 260), (1250, 330), (1310, 440), (1270, 500), (1320, 560), (1160, 590), (1230, 430), (1150, 250), (1360, 260), (1100, 170), (1060, 110), (1190, 300), (1250, 410))
  for (x, y) in rc { draw.circle(P(x, y), radius: 13 * u, fill: rgb("#c8c8c8"), stroke: rgb("#555555"), w: 0.8pt) }
  for (x, y) in rt { poly(P, ((x, y - 14), (x + 14, y + 11), (x - 14, y + 11)), fill: rgb("#d8d8d8"), stroke: rgb("#555555"), w: 0.8pt, close: true) }
})
