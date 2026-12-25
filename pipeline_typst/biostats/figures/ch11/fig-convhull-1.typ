#import "../_vec_common.typ": *
// 肿瘤/组织切片的空间位置与凸包：黑色点云与凸包多边形
#fig(640, 640, 10 / 640, P => {
  gpanel(P, 110, 40, 610, 610, xg: (150, 240, 330, 420, 510, 590), yg: (75, 170, 270, 360, 460, 560))
  // 凸包顶点（按顺时针）
  let hull = ((180, 150), (240, 100), (340, 70), (430, 80), (500, 150), (540, 220), (560, 290), (545, 380),
    (510, 450), (440, 490), (330, 520), (260, 540), (190, 555), (150, 500), (130, 430), (120, 350), (125, 270), (145, 200))
  let pp = hull.map(((x, y)) => P(x, y))
  draw.line(..pp, closed: true, fill: rgb("#3a3a3a").transparentize(88%), stroke: (paint: black, thickness: 1.5pt))
  for (x, y) in hull { draw.circle(P(x, y), radius: 4pt, fill: black, stroke: none) }
  t(P, 360, 620, [x], size: 10pt, anchor: "center")
  t(P, 30, 310, [y], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((240, [6000]), (360, [9000]), (470, [12000]), (560, [15000])) { t(P, x, 598, s, size: 8pt, anchor: "center") }
  for (y, s) in ((460, [10000]), (360, [15000]), (250, [20000])) { t(P, 100, y, s, size: 8pt, anchor: "end") }
})
