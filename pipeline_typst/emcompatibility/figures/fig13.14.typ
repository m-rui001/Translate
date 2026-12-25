// 图 13.14 带屏蔽层的两条电路间的容性耦合（C1S、C2S、C12、C1G、C2G）
#import "./_kit.typ": *
#fig(452, 262, 11.0, u => {
  let bc = rgb("#1f4e9c")
  // 左侧噪声源电路（斜线 1）
  ln(u, (52, 186), (320, 54), stroke: 2.0pt + ink)
  // 右侧受扰电路（斜线 2）
  ln(u, (240, 190), (440, 96), stroke: 2.0pt + ink)
  // 屏蔽层（上方斜线）与虚线椭圆
  ln(u, (58, 150), (410, 36), stroke: 2.0pt + ink)
  pl(u, ((278, 86), (360, 50), (432, 78), (350, 130)), stroke: 1.0pt + ink, dash: (5pt, 3pt), close: true)
  // 文字（随斜线旋转）
  txt(u, 190, 112, "电路 1 = 噪声源", size: 8pt, angle: -26deg)
  txt(u, 360, 96, "电路 2 = 受害者", size: 8pt, angle: -26deg)
  txt(u, 412, 42, "盾", size: 8pt)
  // V1 源
  circ(u, 60, 186, 15, stroke: 0.9pt + ink)
  curve(u, ((53, 188), (57, 182), (63, 182), (67, 188)), stroke: 0.8pt + ink)
  txt(u, 36, 176, "$V_1$", size: 8pt)
  ln(u, (60, 201), (60, 216), stroke: 0.9pt + ink)
  ln(u, (50, 216), (70, 216), stroke: 0.9pt + ink)
  ln(u, (54, 221), (66, 221), stroke: 0.9pt + ink)
  ln(u, (58, 226), (62, 226), stroke: 0.9pt + ink)
  // 节点（电路1）
  circ(u, 114, 158, 4, fill: ink)
  circ(u, 214, 110, 4, fill: ink)
  // C1G
  ln(u, (114, 158), (114, 182), stroke: 0.9pt + ink)
  ln(u, (104, 182), (124, 182), stroke: 1.3pt + ink)
  ln(u, (104, 190), (124, 190), stroke: 1.3pt + ink)
  ln(u, (114, 190), (114, 206), stroke: 0.9pt + ink)
  ln(u, (104, 206), (124, 206), stroke: 0.9pt + ink)
  ln(u, (108, 212), (120, 212), stroke: 0.9pt + ink)
  txt(u, 134, 178, "$C_\"1G\"$", size: 8pt, anchor: "left")
  // C1S（到屏蔽层）
  ln(u, (150, 140), (150, 118), stroke: 0.9pt + ink)
  ln(u, (150, 118), (188, 118), stroke: 0.9pt + ink)
  ln(u, (196, 118), (196, 118), stroke: 1.3pt + ink)
  ln(u, (188, 108), (188, 128), stroke: 1.3pt + ink)
  ln(u, (196, 108), (196, 128), stroke: 1.3pt + ink)
  ln(u, (196, 118), (240, 118), stroke: 0.9pt + ink)
  ln(u, (240, 118), (240, 100), stroke: 0.9pt + ink)
  circ(u, 240, 100, 4, fill: ink)
  txt(u, 168, 102, "$C_\"1S\"$", size: 8pt)
  // C12
  ln(u, (190, 126), (190, 146), stroke: 0.9pt + ink)
  ln(u, (183, 146), (197, 146), stroke: 1.3pt + ink)
  ln(u, (183, 154), (197, 154), stroke: 1.3pt + ink)
  ln(u, (190, 154), (190, 162), stroke: 0.9pt + ink)
  txt(u, 174, 168, "$C_\"12\"$", size: 8pt, anchor: "right")
  // 屏蔽层接地
  ln(u, (412, 118), (412, 148), stroke: 0.9pt + ink)
  ln(u, (402, 148), (422, 148), stroke: 0.9pt + ink)
  ln(u, (406, 153), (418, 153), stroke: 0.9pt + ink)
  // C2S（屏蔽到电路2）
  ln(u, (330, 118), (330, 140), stroke: 0.9pt + ink)
  ln(u, (322, 140), (338, 140), stroke: 1.3pt + ink)
  ln(u, (322, 148), (338, 148), stroke: 1.3pt + ink)
  ln(u, (330, 148), (330, 168), stroke: 0.9pt + ink)
  txt(u, 344, 158, "$C_\"2S\"$", size: 8pt, anchor: "left")
  circ(u, 330, 178, 4, fill: ink)
  txt(u, 330, 196, "", size: 6pt)
  // 电路2 节点
  circ(u, 292, 190, 4, fill: ink)
  // Z2 与 C2G
  ln(u, (292, 194), (292, 212), stroke: 0.9pt + ink)
  rect(u, 283, 212, 301, 246, fill: white, stroke: 0.9pt + ink)
  txt(u, 306, 228, "$Z_2$", size: 8pt, anchor: "left")
  ln(u, (292, 246), (292, 258), stroke: 0.9pt + ink)
  ln(u, (282, 258), (302, 258), stroke: 0.9pt + ink)
  ln(u, (286, 263), (298, 263), stroke: 0.9pt + ink)
  // C2G
  ln(u, (366, 178), (366, 212), stroke: 0.9pt + ink)
  ln(u, (358, 212), (374, 212), stroke: 1.3pt + ink)
  ln(u, (358, 220), (374, 220), stroke: 1.3pt + ink)
  ln(u, (366, 220), (366, 236), stroke: 0.9pt + ink)
  ln(u, (356, 236), (376, 236), stroke: 0.9pt + ink)
  ln(u, (360, 241), (372, 241), stroke: 0.9pt + ink)
  txt(u, 380, 210, "$C_\"2G\"$", size: 8pt, anchor: "left")
  // Vn 蓝色箭头
  ln(u, (264, 176), (264, 216), stroke: 1.4pt + bc, mark: (end: "stealth", scale: 0.5, fill: bc))
  txt(u, 246, 202, "$V_n$", size: 8pt, fill: bc, anchor: "left")
})
