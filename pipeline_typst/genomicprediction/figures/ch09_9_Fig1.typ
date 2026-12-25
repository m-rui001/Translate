// 图 9.1：二维（左）与三维（右）中的超平面
#import "../fig_common.typ": *
#let W = 1381
#let H = 597
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题
  ctext(P, 360, 28, "二维", size: 20pt, font: ("Times New Roman",), weight: "bold")
  ctext(P, 1020, 28, "三维", size: 20pt, font: ("Times New Roman",), weight: "bold")
  // ===== 左：二维 =====
  draw.line(P(10, 540), P(520, 540), stroke: (paint: black, thickness: 3pt))
  poly(P, ((500, 525), (525, 540), (500, 555)), fill: black, stroke: none, close: true)
  draw.line(P(18, 545), P(18, 55), stroke: (paint: black, thickness: 3pt))
  poly(P, ((3, 75), (18, 50), (33, 75)), fill: black, stroke: none, close: true)
  // 分界线
  draw.line(P(60, 500), P(455, 165), stroke: (paint: black, thickness: 2.6pt))
  // 圆（左上 6 个）
  for (x, y) in ((145, 320), (205, 220), (270, 235), (85, 285), (150, 345), (75, 385)) {
    draw.circle(P(x, y), radius: 27 * u, fill: rgb("#b8b8b8"), stroke: black)
  }
  // 三角形（右下 6 个）
  for (x, y) in ((385, 310), (330, 380), (405, 365), (210, 455), (295, 480), (365, 430)) {
    poly(P, ((x, y - 22), (x + 22, y + 18), (x - 22, y + 18)), fill: rgb("#c8c8c8"), stroke: black, w: 1pt, close: true)
  }
  // ===== 右：三维 =====
  let ox = 890
  let oy = 470
  draw.line(P(ox, oy), P(1370, oy), stroke: (paint: black, thickness: 3pt))
  poly(P, ((1350, oy - 12), (1375, oy), (1350, oy + 12)), fill: black, stroke: none, close: true)
  draw.line(P(ox, oy), P(ox, 60), stroke: (paint: black, thickness: 3pt))
  poly(P, ((ox - 12, 78), (ox, 55), (ox + 12, 78)), fill: black, stroke: none, close: true)
  draw.line(P(ox, oy), P(640, 530), stroke: (paint: black, thickness: 3pt))
  poly(P, ((656, 516), (636, 532), (660, 542)), fill: black, stroke: none, close: true)
  // 超平面（灰色平行四边形）
  poly(P, ((735, 175), (1010, 120), (1160, 390), (930, 490)), fill: rgb("#8a8a8a"), stroke: rgb("#4a4a4a"), w: 1.4pt, close: true)
  // 平面上的圆（7 个）
  for (x, y) in ((915, 180), (975, 255), (1050, 290), (1120, 330), (1015, 370), (955, 345), (1085, 250)) {
    draw.circle(P(x, y), radius: 26 * u, fill: rgb("#b8b8b8"), stroke: black)
  }
  // 平面外的三角形（8 个）
  for (x, y) in ((735, 290), (820, 300), (770, 355), (900, 410), (835, 425), (880, 470), (840, 490), (1210, 360), (1280, 360)) {
    poly(P, ((x, y - 20), (x + 20, y + 16), (x - 20, y + 16)), fill: rgb("#c8c8c8"), stroke: black, w: 1pt, close: true)
  }
})
