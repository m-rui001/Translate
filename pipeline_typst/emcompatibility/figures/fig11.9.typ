// 图 11.9 元件高频等效电路：串联 R-Ls 与并联寄生电容 Cp
#import "./_kit.typ": *
#fig(438, 143, 11.0, u => {
  let bc = rgb("#1f4e9c")
  let y = 96.0
  // 主引线
  ln(u, (14, y), (392, y), stroke: 0.9pt + ink)
  // 节点
  circ(u, 74, y, 4.5, fill: rgb("#555555"))
  circ(u, 352, y, 4.5, fill: rgb("#555555"))
  // 并联电容支路
  ln(u, (74, y), (74, 54), stroke: 0.9pt + ink)
  ln(u, (74, 54), (224, 54), stroke: 0.9pt + ink)
  ln(u, (238, 54), (352, 54), stroke: 0.9pt + ink)
  ln(u, (352, 54), (352, y), stroke: 0.9pt + ink)
  // 电容极板
  ln(u, (224, 34), (224, 76), stroke: 1.4pt + ink)
  ln(u, (238, 34), (238, 76), stroke: 1.4pt + ink)
  txt(u, 231, 22, "$C_p$", size: 10pt)
  // 电阻 R（蓝框）
  rect(u, 104, y - 16, 178, y + 16, fill: white, stroke: 1.6pt + bc)
  txt(u, 141, y - 1, "$R$", size: 11pt)
  // 电感 Ls（灰色实心框）
  rect(u, 242, y - 16, 322, y + 16, fill: rgb("#7a7a7a"), stroke: 1.0pt + rgb("#555555"))
  txt(u, 282, y - 1, "$L_s$", size: 11pt, fill: white)
})
