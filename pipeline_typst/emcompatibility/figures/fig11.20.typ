// 图 11.20 实际电感的等效电路：(左) Rs-L 与寄生 Cp；(右) 含并联 Rp 的模型
#import "./_kit.typ": *
#fig(913, 226, 13.0, u => {
  let y = 152.0
  // ---------- 左图 ----------
  ln(u, (24, y), (452, y), stroke: 0.9pt + ink)
  circ(u, 118, y, 5, fill: rgb("#555555"))
  circ(u, 386, y, 5, fill: rgb("#555555"))
  // Rs
  rect(u, 164, y - 15, 246, y + 15, fill: white, stroke: 0.9pt + rgb("#555555"))
  txt(u, 205, y - 1, "$R_s$", size: 10pt)
  // L（蓝框）
  rect(u, 292, y - 15, 368, y + 15, fill: rgb("#2f6fa8"), stroke: 0.9pt + rgb("#1f4e9c"))
  txt(u, 330, y - 1, "$L$", size: 10pt, fill: white)
  // Cp 支路
  ln(u, (118, y), (118, 90), stroke: 0.9pt + ink)
  ln(u, (118, 90), (258, 90), stroke: 0.9pt + ink)
  ln(u, (272, 90), (386, 90), stroke: 0.9pt + ink)
  ln(u, (386, 90), (386, y), stroke: 0.9pt + ink)
  ln(u, (258, 74), (258, 106), stroke: 1.3pt + ink)
  ln(u, (272, 74), (272, 106), stroke: 1.3pt + ink)
  txt(u, 265, 56, "$C_p$", size: 10pt)

  // ---------- 右图 ----------
  let ox = 500.0
  ln(u, (ox, y), (895, y), stroke: 0.9pt + ink)
  circ(u, 588, y, 5, fill: rgb("#555555"))
  circ(u, 840, y, 5, fill: rgb("#555555"))
  rect(u, 622, y - 15, 702, y + 15, fill: white, stroke: 0.9pt + rgb("#555555"))
  txt(u, 662, y - 1, "$R_s$", size: 10pt)
  rect(u, 748, y - 15, 824, y + 15, fill: rgb("#2f6fa8"), stroke: 0.9pt + rgb("#1f4e9c"))
  txt(u, 786, y - 1, "$L$", size: 10pt, fill: white)
  // Cp 上支路
  ln(u, (588, y), (588, 90), stroke: 0.9pt + ink)
  ln(u, (588, 90), (728, 90), stroke: 0.9pt + ink)
  ln(u, (742, 90), (840, 90), stroke: 0.9pt + ink)
  ln(u, (840, 90), (840, y), stroke: 0.9pt + ink)
  ln(u, (728, 74), (728, 106), stroke: 1.3pt + ink)
  ln(u, (742, 74), (742, 106), stroke: 1.3pt + ink)
  txt(u, 735, 56, "$C_p$", size: 10pt)
  // Rp 下支路
  ln(u, (588, y), (588, 198), stroke: 0.9pt + ink)
  ln(u, (588, 198), (640, 198), stroke: 0.9pt + ink)
  rect(u, 640, 183, 722, 213, fill: white, stroke: 0.9pt + rgb("#555555"))
  txt(u, 681, 197, "$R_p$", size: 10pt)
  ln(u, (722, 198), (790, 198), stroke: 0.9pt + ink)
  ln(u, (790, 198), (840, y), stroke: 0.9pt + ink)
})
