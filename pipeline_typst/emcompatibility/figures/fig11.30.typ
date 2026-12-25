// 图 11.30 铁氧体磁珠的完整等效模型（R_DC、L、Cp 与 R_AC）
#import "./_kit.typ": *
#fig(282, 151, 9.5, u => {
  let y = 104.0
  // 主引线
  ln(u, (14, y), (272, y), stroke: 0.9pt + ink)
  circ(u, 112, y, 4.5, fill: rgb("#555555"))
  circ(u, 216, y, 4.5, fill: rgb("#555555"))
  // R_DC
  rect(u, 48, y - 15, 120, y + 15, fill: white, stroke: 0.9pt + rgb("#555555"))
  txt(u, 84, y - 1, "$R_\"DC\"$", size: 10pt)
  // L
  rect(u, 146, y - 15, 192, y + 15, fill: rgb("#7a7a7a"), stroke: 0.8pt + rgb("#555555"))
  txt(u, 169, y - 1, "$L$", size: 10pt, fill: white)
  // Cp 上支路
  ln(u, (112, y), (112, 42), stroke: 0.9pt + ink)
  ln(u, (112, 42), (146, 42), stroke: 0.9pt + ink)
  ln(u, (160, 42), (216, 42), stroke: 0.9pt + ink)
  ln(u, (216, 42), (216, y), stroke: 0.9pt + ink)
  ln(u, (146, 26), (146, 58), stroke: 1.3pt + ink)
  ln(u, (160, 26), (160, 58), stroke: 1.3pt + ink)
  txt(u, 153, 12, "$C_p$", size: 10pt)
  // R_AC 下支路
  ln(u, (112, y), (112, 130), stroke: 0.9pt + ink)
  ln(u, (112, 130), (140, 130), stroke: 0.9pt + ink)
  rect(u, 140, 115, 192, 145, fill: white, stroke: 1.2pt + blue)
  txt(u, 166, 129, "$R_\"AC\"$", size: 10pt)
  ln(u, (192, 130), (216, 130), stroke: 0.9pt + ink)
  ln(u, (216, 130), (216, y), stroke: 0.9pt + ink)
})
