// 图 11.39 压敏电阻的等效电路（Ls、Rvar、Rs、Cp、Rp）
#import "./_kit.typ": *
#fig(361, 161, 10.0, u => {
  let y = 96.0
  let bc = rgb("#1f4e9c")
  // 主引线
  ln(u, (14, y), (344, y), stroke: 0.9pt + ink)
  circ(u, 112, y, 4.2, fill: rgb("#555555"))
  circ(u, 260, y, 4.2, fill: rgb("#555555"))
  // Ls（灰色实心框）
  rect(u, 40, y - 15, 112, y + 15, fill: rgb("#7a7a7a"), stroke: 0.8pt + rgb("#555555"))
  txt(u, 76, y - 1, "$L_s$", size: 10pt, fill: white)
  // Rvar（蓝框 + 折线符号）
  rect(u, 150, y - 15, 222, y + 15, fill: white, stroke: 1.3pt + bc)
  txt(u, 186, y - 1, "$R_\"var\"$", size: 9pt)
  pl(u, ((152, y + 14), (162, y + 14), (168, y + 4), (176, y + 20), (184, y + 14), (220, y + 14)), stroke: 1.0pt + bc)
  // Rs 白框
  rect(u, 288, y - 15, 348, y + 15, fill: white, stroke: 0.9pt + rgb("#555555"))
  txt(u, 318, y - 1, "$R_s$", size: 10pt)
  // Cp 上支路
  ln(u, (112, y), (112, y - 62), stroke: 0.9pt + ink)
  ln(u, (112, y - 62), (172, y - 62), stroke: 0.9pt + ink)
  ln(u, (186, y - 62), (260, y - 62), stroke: 0.9pt + ink)
  ln(u, (260, y - 62), (260, y), stroke: 0.9pt + ink)
  ln(u, (172, y - 76), (172, y - 48), stroke: 1.3pt + ink)
  ln(u, (186, y - 76), (186, y - 48), stroke: 1.3pt + ink)
  txt(u, 179, y - 84, "$C_p$", size: 10pt)
  // Rp 下支路
  ln(u, (112, y), (112, y + 48), stroke: 0.9pt + ink)
  ln(u, (112, y + 48), (138, y + 48), stroke: 0.9pt + ink)
  rect(u, 138, y + 33, 208, y + 63, fill: white, stroke: 0.9pt + rgb("#555555"))
  txt(u, 173, y + 47, "$R_p$", size: 10pt)
  ln(u, (208, y + 48), (260, y + 48), stroke: 0.9pt + ink)
  ln(u, (260, y + 48), (260, y), stroke: 0.9pt + ink)
})
