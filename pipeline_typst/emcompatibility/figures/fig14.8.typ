// 图 14.8 单端数据线 + 信号地构成的地环路与地环路电压 Vg
#import "./_kit.typ": *
#fig(686, 142, 12.5, u => {
  let bc = rgb("#1f4e9c")
  // 两个电路框
  rect(u, 20, 34, 108, 108, fill: white, stroke: 1.0pt + ink)
  txt(u, 64, 68, "电路1", size: 7.5pt)
  rect(u, 250, 34, 338, 108, fill: white, stroke: 1.0pt + ink)
  txt(u, 294, 68, "电路2", size: 7.5pt)
  // 数据线
  ln(u, (108, 58), (250, 58), stroke: 0.9pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.35))
  txt(u, 179, 48, "数据线", size: 7.5pt)
  // 信号地
  ln(u, (108, 80), (132, 80), stroke: 0.9pt + ink)
  ln(u, (132, 80), (132, 86), stroke: 0.9pt + ink)
  rect(u, 132, 86, 186, 110, fill: white, stroke: 0.9pt + ink)
  txt(u, 159, 98, "$Z_g$", size: 7.5pt)
  ln(u, (186, 96), (250, 96), stroke: 0.9pt + ink)
  ln(u, (250, 96), (250, 80), stroke: 0.9pt + ink)
  ln(u, (250, 80), (250, 108), stroke: 0.9pt + ink)
  txt(u, 220, 90, "信号", size: 6.5pt)
  txt(u, 220, 102, "地面", size: 6.5pt)
  // 地平面
  ln(u, (10, 122), (360, 122), stroke: 1.0pt + ink)
  ln(u, (10, 127), (360, 127), stroke: 0.8pt + ink)
  for i in range(0, 38) {
    let x = 16 + i * 9.0
    ln(u, (x, 134), (x + 5, 125), stroke: 0.35pt + rgb("#777777"))
  }
  // 接地竖线
  ln(u, (64, 108), (64, 122), stroke: 0.9pt + ink)
  circ(u, 64, 122, 3.5, fill: ink)
  ln(u, (294, 108), (294, 122), stroke: 0.9pt + ink)
  circ(u, 294, 122, 3.5, fill: ink)
  // 接地符号
  ln(u, (64, 134), (64, 138), stroke: 0.8pt + ink)
  ln(u, (55, 138), (73, 138), stroke: 1.0pt + ink)
  ln(u, (58, 142), (70, 142), stroke: 1.0pt + ink)
  ln(u, (62, 146), (66, 146), stroke: 1.0pt + ink)
  ln(u, (294, 134), (294, 138), stroke: 0.8pt + ink)
  ln(u, (285, 138), (303, 138), stroke: 1.0pt + ink)
  ln(u, (288, 142), (300, 142), stroke: 1.0pt + ink)
  ln(u, (292, 146), (296, 146), stroke: 1.0pt + ink)
  // 蓝色噪声源 Vg（地环路上）
  circ(u, 220, 122, 12, fill: white, stroke: 1.0pt + bc)
  curve(u, ((214, 124), (218, 118), (223, 118), (227, 124)), stroke: 0.8pt + bc)
  txt(u, 220, 108, "$V_g$", size: 7pt, fill: bc)
  // 蓝色环路箭头
  arr(u, (150, 122), (176, 122), col: bc, t: 0.9pt, scale: 0.35)
  arr(u, (252, 122), (232, 122), col: bc, t: 0.9pt, scale: 0.35)
})
