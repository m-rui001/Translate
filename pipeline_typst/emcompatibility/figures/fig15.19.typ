// 图 15.19 瞬态干扰源经 Z1、Z2 耦合到受保护电路（脉冲电压被分压/削平）
#import "./_kit.typ": *
#fig(379, 178, 11.0, u => {
  let bc = rgb("#1f4e9c")
  let grayc = rgb("#555555")
  // 上导线与下导轨
  ln(u, (24, 96), (366, 96), stroke: 1.0pt + ink)
  ln(u, (24, 152), (366, 152), stroke: 1.0pt + ink)
  // Z1（串联，沿上导线）
  ln(u, (172, 96), (186, 96), stroke: 0.9pt + ink)
  rect(u, 186, 86, 240, 106, fill: white, stroke: 0.9pt + ink)
  txt(u, 213, 74, "$Z_1$", size: 8pt)
  ln(u, (240, 96), (286, 96), stroke: 0.9pt + ink)
  // Z2（并联到导轨）
  circ(u, 286, 96, 3.5, fill: ink)
  ln(u, (286, 96), (286, 108), stroke: 0.9pt + ink)
  rect(u, 278, 108, 294, 132, fill: white, stroke: 0.9pt + ink)
  txt(u, 302, 120, "$Z_2$", size: 8pt, anchor: "left")
  ln(u, (286, 132), (286, 152), stroke: 0.9pt + ink)
  circ(u, 286, 152, 3.5, fill: ink)
  // 左：干扰源脉冲
  curve(u, ((40, 96), (52, 64), (62, 40), (70, 34), (82, 46), (94, 72), (104, 88), (112, 96)), stroke: 1.5pt + bc)
  txt(u, 60, 120, "来源", size: 8pt)
  txt(u, 60, 134, "干扰", size: 8pt)
  // 右：受保护电路残压脉冲
  curve(u, ((300, 96), (310, 78), (318, 68), (326, 68), (334, 78), (345, 92), (356, 96)), stroke: 1.5pt + bc)
  txt(u, 316, 120, "电路待", size: 8pt)
  txt(u, 316, 134, "受保护的", size: 8pt)
  // 接地（导轨左端）
  circ(u, 60, 152, 4, fill: ink)
  ln(u, (60, 156), (60, 164), stroke: 1.0pt + ink)
  ln(u, (44, 164), (76, 164), stroke: 1.2pt + ink)
  ln(u, (50, 169), (70, 169), stroke: 1.2pt + ink)
  ln(u, (56, 174), (64, 174), stroke: 1.2pt + ink)
})
