// 图 9.4：两类可分类别时的最大间隔超平面
#import "../fig_common.typ": *
#let W = 1381
#let H = 807
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 面板边框
  rect(P, 15, 8, 745, 600, fill: white, stroke: black, w: 2pt)
  rect(P, 792, 8, 1372, 600, fill: white, stroke: black, w: 2pt)
  draw.content(P(380, 690), text(font: sans-font, size: 24pt, "a)"), anchor: "center", padding: 0pt)
  draw.content(P(1080, 690), text(font: sans-font, size: 24pt, "b)"), anchor: "center", padding: 0pt)
  // ===== 面板 a：圆与三角形，同心圆边界 =====
  let cx = 380
  let cy = 300
  // 间隔边界（圆）
  draw.circle(P(cx, cy), radius: 188 * u, fill: none, stroke: (paint: black, thickness: 2pt, dash: (8pt, 6pt)))
  draw.circle(P(cx, cy), radius: 105 * u, fill: rgb("#c8c8c8"), stroke: black)
  // 圆内圆点
  for (x, y) in ((300, 250), (355, 215), (420, 245), (470, 285), (410, 320), (340, 345), (300, 330), (450, 360), (500, 330), (330, 400), (400, 420), (470, 420)) {
    draw.circle(P(x, y), radius: 20 * u, fill: rgb("#b0b0b0"), stroke: rgb("#555555"))
  }
  // 圆外三角形
  for (x, y) in ((150, 300), (210, 190), (330, 120), (480, 110), (610, 150), (690, 290), (680, 420), (610, 520), (480, 565), (330, 560), (210, 500), (150, 420), (260, 130), (560, 130), (590, 560), (250, 560)) {
    poly(P, ((x, y - 22), (x + 22, y + 18), (x - 22, y + 18)), fill: rgb("#c0c0c0"), stroke: rgb("#666666"), w: 1pt, close: true)
  }
  // ===== 面板 b：绿色/蓝色点，线性超平面 =====
  let xm(v) = 820 + v * 53
  let ym(v) = 590 - v * 55
  // 决策边界与间隔边界
  for (b, dash, col) in ((0.0, none, black), (-1.0, (8pt, 6pt), black), (1.0, (8pt, 6pt), black)) {
    let pts = ((0.2, 0.2 + b), (10.2, 10.2 + b))
    draw.line(P(xm(pts.at(0).at(0) + 0.55), ym(pts.at(0).at(1) - 0.55)), P(xm(pts.at(1).at(0) + 0.55), ym(pts.at(1).at(1) - 0.55)), stroke: (paint: col, thickness: 2pt, dash: if dash == none { (1pt, 0pt) } else { dash }))
  }
  // 蓝色点（左上）
  for (x, y) in ((1.3, 7.6), (2.1, 8.2), (2.7, 6.9), (3.3, 7.8), (3.9, 6.1), (4.6, 7.1), (5.1, 5.4), (5.9, 6.3), (1.7, 5.9), (2.9, 5.1), (4.1, 4.5), (5.3, 4.3), (2.3, 4.0), (3.7, 3.2), (4.8, 2.7), (6.3, 3.5), (1.2, 3.1)) {
    draw.circle(P(xm(x), ym(y)), radius: 11 * u, fill: rgb("#9fc0c8"), stroke: rgb("#4a6a72"))
  }
  // 绿色点（右下）
  for (x, y) in ((7.0, 7.8), (8.2, 8.9), (9.1, 7.2), (7.8, 5.6), (8.8, 4.9), (9.6, 6.1), (8.4, 3.3), (9.3, 2.3), (7.1, 4.1), (8.0, 2.1), (6.6, 5.4), (9.9, 4.4), (8.9, 1.7), (7.3, 1.6)) {
    draw.circle(P(xm(x), ym(y)), radius: 11 * u, fill: rgb("#8ec48e"), stroke: rgb("#3a7a3a"))
  }
  // 间隔双箭头
  for (x1, y1, x2, y2) in ((5.9, 6.5, 7.0, 6.2), (5.5, 5.4, 6.6, 5.1)) {
    draw.line(P(xm(x1), ym(y1)), P(xm(x2), ym(y2)), stroke: (paint: black, thickness: 1.2pt), mark: (start: ">", end: ">", fill: black, scale: 0.5))
  }
})
