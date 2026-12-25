// 图 11.24 铁氧体磁珠的简化等效电路（R_ml 与 L 串联）
#import "./_kit.typ": *
#fig(321, 88, 9.5, u => {
  let y = 52.0
  ln(u, (14, y), (296, y), stroke: 0.9pt + ink)
  rect(u, 64, y - 17, 148, y + 17, fill: white, stroke: 1.0pt + rgb("#555555"))
  txt(u, 106, y - 1, "$R_\"ml\"$", size: 10pt)
  rect(u, 178, y - 17, 258, y + 17, fill: rgb("#2f6fa8"), stroke: 1.0pt + rgb("#1f4e9c"))
  txt(u, 218, y - 1, "$L$", size: 11pt, fill: white)
})
