// 图 B.2 复数的模 |c| 与相角 φ
#import "./_kit.typ": *
#fig(164, 216, 8.0, u => {
  let bc = rgb("#1f4e9c")
  let ox = 38.0
  let oy = 140.0
  arr(u, (ox - 28, oy), (150, oy), t: 1.0pt)
  arr(u, (ox, oy + 52), (ox, 26), t: 1.0pt)
  txt(u, 148, oy - 10, "重新", size: 8pt, anchor: "right")
  txt(u, ox + 10, 24, "我", size: 8pt, anchor: "left")
  let a = 76.0
  let b = 72.0
  arr(u, (ox, oy), (ox + a, oy - b), col: bc, t: 1.5pt, scale: 0.5)
  ln(u, (ox + a, oy), (ox + a, oy - b), stroke: 0.7pt + gray, dash: (4pt, 3pt))
  ln(u, (ox, oy - b), (ox + a, oy - b), stroke: 0.7pt + gray, dash: (4pt, 3pt))
  txt(u, ox + a, oy + 12, "$a$", size: 7pt)
  txt(u, ox - 8, oy - b, "$b$", size: 7pt, anchor: "right")
  // 模标注
  txt(u, ox + 44, oy - 52, "$|c| = sqrt(a^2 + b^2)$", size: 7.5pt, angle: -43deg)
  // 相角弧
  curve(u, ((ox + 30, oy), (ox + 28, oy - 12), (ox + 22, oy - 22)), stroke: 0.8pt + ink)
  arr(u, (ox + 24, oy - 20), (ox + 20, oy - 24), col: ink, t: 0.7pt, scale: 0.25)
  txt(u, ox + 30, oy - 12, "$phi$", size: 8pt)
  txt(u, ox + a + 4, oy - b - 4, "$c = a + j b$", size: 7.5pt, anchor: "left")
})
