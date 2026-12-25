// 图 B.1 复数在复平面上的表示 c = a + jb（相量图）
#import "./_kit.typ": *
#fig(163, 182, 8.0, u => {
  let bc = rgb("#1f4e9c")
  let ox = 36.0
  let oy = 110.0
  // 坐标轴
  arr(u, (ox - 26, oy), (150, oy), t: 1.0pt)
  arr(u, (ox, oy + 40), (ox, 24), t: 1.0pt)
  txt(u, 148, oy - 10, "重新", size: 8pt, anchor: "right")
  txt(u, ox + 10, 24, "我", size: 8pt, anchor: "left")
  // 向量
  let a = 78.0
  let b = 68.0
  arr(u, (ox, oy), (ox + a, oy - b), col: bc, t: 1.4pt, scale: 0.5)
  // 虚线
  ln(u, (ox + a, oy), (ox + a, oy - b), stroke: 0.7pt + gray, dash: (4pt, 3pt))
  ln(u, (ox, oy - b), (ox + a, oy - b), stroke: 0.7pt + gray, dash: (4pt, 3pt))
  // 刻度
  txt(u, ox + a, oy + 12, "$a$", size: 7pt)
  txt(u, ox - 8, oy - b, "$b$", size: 7pt, anchor: "right")
  // 复数标注
  txt(u, ox + a + 6, oy - b - 4, "$c = a + j b$", size: 8pt, anchor: "left")
})
