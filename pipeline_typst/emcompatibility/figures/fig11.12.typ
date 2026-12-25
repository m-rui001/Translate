// 图 11.12 实际电容的等效串联模型（Rs、C、Rp 与 Ls）
#import "./_kit.typ": *
#fig(440, 142, 10.5, u => {
  let y = 96.0
  let bc = rgb("#2f6fa8")
  // 主引线
  ln(u, (14, y), (416, y), stroke: 0.9pt + ink)
  // 节点
  circ(u, 190, y, 4.2, fill: rgb("#555555"))
  circ(u, 320, y, 4.2, fill: rgb("#555555"))
  // Rs 白框
  rect(u, 42, y - 15, 138, y + 15, fill: white, stroke: 0.9pt + rgb("#555555"))
  txt(u, 90, y - 1, "$R_s$", size: 10pt)
  // C
  ln(u, (232, y - 15), (232, y + 15), stroke: 1.8pt + bc)
  ln(u, (243, y - 15), (243, y + 15), stroke: 1.8pt + bc)
  txt(u, 238, y + 34, "$C$", size: 10pt)
  // Ls 灰黑实心框
  rect(u, 352, y - 15, 420, y + 15, fill: rgb("#7a7a7a"), stroke: 0.8pt + rgb("#555555"))
  txt(u, 386, y - 1, "$L_s$", size: 10pt, fill: white)
  // Rp 并联支路
  ln(u, (190, y), (190, y - 44), stroke: 0.9pt + ink)
  ln(u, (190, y - 44), (204, y - 44), stroke: 0.9pt + ink)
  rect(u, 204, y - 62, 292, y - 26, fill: white, stroke: 0.9pt + rgb("#555555"))
  txt(u, 248, y - 45, "$R_p$", size: 10pt)
  ln(u, (292, y - 44), (320, y - 44), stroke: 0.9pt + ink)
  ln(u, (320, y - 44), (320, y), stroke: 0.9pt + ink)
})
