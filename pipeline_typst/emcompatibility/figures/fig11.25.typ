// 图 11.25 磁芯损耗三角形（jX_L 与 R_L 构成的阻抗三角形，δm 为磁损耗角）
#import "./_kit.typ": *
#fig(189, 226, 8.0, u => {
  let ox = 72.0
  let oy = 198.0
  // 竖直分量 jX_L
  ln(u, (ox, 198), (ox, 44), stroke: 1.1pt + ink)
  arr(u, (ox, 64), (ox, 40), col: rgb("#555555"), t: 1.0pt, scale: 0.55)
  // 水平分量 R_L
  ln(u, (ox, 198), (142, 198), stroke: 1.1pt + ink)
  arr(u, (122, 198), (146, 198), col: rgb("#555555"), t: 1.0pt, scale: 0.55)
  // 斜边 |Z|
  ln(u, (ox, 198), (142, 44), stroke: 1.1pt + ink)
  arr(u, (132, 58), (146, 40), col: rgb("#555555"), t: 1.0pt, scale: 0.55)
  // 虚线
  ln(u, (142, 44), (142, 198), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  ln(u, (ox, 44), (142, 44), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  // 损耗角 δm
  curve(u, ((ox, 102), (86, 96), (100, 104)), stroke: 0.9pt + blue)
  arr(u, (96, 102), (102, 105), col: blue, t: 0.9pt, scale: 0.35)
  txt(u, 102, 86, "$delta_m$", size: 9pt, fill: blue)
  // 标注
  txt(u, 34, 32, "$jX_L$ [$Omega$]", size: 8pt, anchor: "right")
  txt(u, 148, 40, "$|Z|$ [$Omega$]", size: 8pt, anchor: "left")
  txt(u, 148, 204, "$R_L$ [$Omega$]", size: 8pt, anchor: "left")
})
