// 图 11.27 铁氧体磁珠的频变等效电路（R(f) 与 L(f) 串联）
#import "./_kit.typ": *
#fig(323, 88, 9.5, u => {
  let y = 52.0
  ln(u, (14, y), (300, y), stroke: 0.9pt + ink)
  rect(u, 54, y - 17, 150, y + 17, fill: white, stroke: 1.0pt + rgb("#555555"))
  txt(u, 102, y - 1, "$R(f)$", size: 11pt)
  rect(u, 178, y - 17, 268, y + 17, fill: rgb("#2f6fa8"), stroke: 1.0pt + rgb("#1f4e9c"))
  txt(u, 223, y - 1, "$L(f)$", size: 11pt, fill: white)
})
