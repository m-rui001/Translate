// 图 8.1：二维输入空间（左）到三维特征空间（右）的非线性映射示意图
#import "../fig_common.typ": *
#let W = 1381
#let H = 666
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左面板：输入空间 (x1, x2) =====
  let ox = 290
  let oy = 290
  draw.line(P(0, oy), P(565, oy), stroke: (paint: black, thickness: 2.4pt))
  poly(P, ((548, oy - 10), (566, oy), (548, oy + 10)), fill: black, stroke: none, close: true)
  draw.line(P(ox, 600), P(ox, 10), stroke: (paint: black, thickness: 2.4pt))
  poly(P, ((ox - 10, 28), (ox, 10), (ox + 10, 28)), fill: black, stroke: none, close: true)
  draw.content(P(548, oy - 28), text(size: 20pt, "x1"), anchor: "center", padding: 0pt)
  draw.content(P(ox + 28, 26), text(size: 20pt, "x2"), anchor: "center", padding: 0pt)
  // 椭圆决策边界（虚线）
  let pts = ellipse-pts(ox, oy, 180, 120, 0.0)
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.4pt, dash: (4pt, 3pt)), close: true)
  // 圆内 × 点（9 个）
  let inner = ((255, 250), (200, 270), (330, 250), (255, 305), (330, 315), (300, 380), (355, 370), (230, 375), (405, 300))
  for (x, y) in inner {
    ln(P, x - 7, y - 7, x + 7, y + 7, color: black, w: 1.4pt)
    ln(P, x - 7, y + 7, x + 7, y - 7, color: black, w: 1.4pt)
  }
  // 圆外三角形点（15 个）
  let outer = ((85, 75), (195, 45), (370, 40), (485, 40), (290, 200), (405, 200), (80, 125), (35, 195), (480, 200), (390, 110), (80, 345), (125, 405), (455, 365), (545, 400), (190, 480), (120, 495), (185, 510), (345, 455), (415, 480), (475, 515), (385, 545), (300, 550), (210, 470), (150, 400), (330, 185))
  for (x, y) in outer {
    poly(P, ((x, y - 11), (x + 11, y + 9), (x - 11, y + 9)), fill: white, stroke: black, w: 1.4pt, close: true)
  }
  // ===== 右面板：特征空间 (z1, z2, z3) =====
  let ox2 = 870
  let oy2 = 490
  // 坐标轴
  draw.line(P(ox2, oy2), P(1375, oy2), stroke: (paint: black, thickness: 2.4pt))
  poly(P, ((1358, oy2 - 10), (1376, oy2), (1358, oy2 + 10)), fill: black, stroke: none, close: true)
  draw.line(P(ox2, oy2), P(ox2, 8), stroke: (paint: black, thickness: 2.4pt))
  poly(P, ((ox2 - 10, 26), (ox2, 8), (ox2 + 10, 26)), fill: black, stroke: none, close: true)
  draw.line(P(ox2, oy2), P(690, 610), stroke: (paint: black, thickness: 2.4pt))
  poly(P, ((702, 594), (688, 612), (708, 606)), fill: black, stroke: none, close: true)
  draw.content(P(1358, oy2 - 30), text(size: 20pt, "z1"), anchor: "center", padding: 0pt)
  draw.content(P(ox2 + 30, 26), text(size: 20pt, "z2"), anchor: "center", padding: 0pt)
  draw.content(P(710, 635), text(size: 20pt, "z3"), anchor: "center", padding: 0pt)
  // 特征空间中的平面（平行四边形）
  poly(P, ((1000, 490), (1140, 175), (1010, 110), (880, 430)), fill: rgb("#8a8a8a"), stroke: black, w: 1.4pt, close: true)
  // 平面内的 × 点
  let fpts = ((880, 300), (895, 345), (910, 355), (965, 370), (930, 390), (945, 415), (1010, 420), (1110, 415), (1065, 350), (1020, 265), (990, 470))
  for (x, y) in fpts {
    ln(P, x - 7, y - 7, x + 7, y + 7, color: black, w: 1.4pt)
    ln(P, x - 7, y + 7, x + 7, y - 7, color: black, w: 1.4pt)
  }
  // 平面外三角形点
  let tpts = ((735, 320), (820, 330), (785, 395), (880, 455), (840, 495), (965, 150), (1015, 115), (1110, 145), (1180, 115), (1270, 155), (1120, 235), (1180, 260), (1040, 330), (1070, 395), (1130, 430), (905, 455))
  for (x, y) in tpts {
    poly(P, ((x, y - 11), (x + 11, y + 9), (x - 11, y + 9)), fill: white, stroke: black, w: 1.4pt, close: true)
  }
})
