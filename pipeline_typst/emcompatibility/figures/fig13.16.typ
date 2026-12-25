// 图 13.16 屏蔽层上的感应电压与电流：差模噪声 Vn = V12 - VS2
#import "./_kit.typ": *
#fig(643, 318, 12.0, u => {
  let bc = rgb("#1f4e9c")
  // 屏蔽层（上方虚线椭圆区域 + 顶部编号 M1S）
  pl(u, ((190, 66), (360, 44), (560, 62), (390, 98)), stroke: 1.0pt + ink, dash: (5pt, 3pt), close: true)
  txt(u, 376, 34, "$M_\"1S\"$", size: 8pt)
  // 电路 1（斜线）
  ln(u, (158, 190), (382, 78), stroke: 2.0pt + ink)
  // 电路 2（斜线）
  ln(u, (250, 186), (540, 92), stroke: 2.0pt + ink)
  txt(u, 230, 168, "电路 1 = 噪声源", size: 8pt, angle: -27deg)
  txt(u, 440, 146, "电路 2 = 受害者", size: 8pt, angle: -27deg)
  txt(u, 520, 54, "盾", size: 8pt)
  // 椭圆回路（M12, l1, ls）
  pl(u, ((152, 200), (220, 196), (350, 140), (360, 96), (320, 72), (220, 110), (152, 200)), stroke: 1.0pt + ink, close: true)
  txt(u, 300, 150, "$M_\"12\"$", size: 8pt)
  txt(u, 245, 156, "$l_1$", size: 8pt)
  // 屏蔽椭圆
  pl(u, ((426, 204), (490, 196), (596, 148), (600, 110), (570, 100), (496, 146), (426, 204)), stroke: 1.0pt + ink, close: true)
  txt(u, 526, 168, "$l_S$", size: 8pt)
  // 电容/接地竖线元件（简化电阻框）
  for (x, y) in ((190, 188), (206, 156), (440, 152), (456, 120), (286, 200), (300, 214), (580, 120), (590, 150)) {
    ln(u, (x, y), (x, y + 20), stroke: 0.7pt + ink)
    rect(u, x - 5, y + 20, x + 5, y + 38, fill: white, stroke: 0.7pt + ink)
  }
  // V1 源（左下）
  circ(u, 152, 224, 13, stroke: 0.9pt + ink)
  curve(u, ((145, 226), (149, 220), (155, 220), (159, 226)), stroke: 0.8pt + ink)
  txt(u, 122, 216, "$V_1$", size: 8pt)
  ln(u, (152, 237), (152, 254), stroke: 0.8pt + ink)
  ln(u, (142, 254), (162, 254), stroke: 0.9pt + ink)
  ln(u, (146, 259), (158, 259), stroke: 0.9pt + ink)
  // 噪声源 Vs12 / Vs2 / V12（蓝色小圆）
  let src(x, y, lab) = {
    circ(u, x, y, 11, stroke: 1.0pt + bc)
    txt(u, x, y, lab, size: 5pt, fill: bc)
    ln(u, (x, y + 11), (x, y + 20), stroke: 0.8pt + ink)
  }
  src(400, 190, "$V_\"S12\"$")
  src(414, 208, "$V_\"S2\"$")
  src(426, 188, "$V_\"12\"$")
  // 电路2 源 Rs/Ls
  circ(u, 474, 162, 10, stroke: 0.8pt + ink)
  curve(u, ((468, 164), (472, 158), (477, 158), (481, 164)), stroke: 0.7pt + ink)
  rect(u, 494, 152, 516, 170, fill: white, stroke: 0.8pt + ink)
  txt(u, 505, 161, "$R_s$", size: 6pt)
  rect(u, 520, 150, 548, 166, fill: ink, stroke: 0.6pt + ink)
  txt(u, 534, 158, "$L_s$", size: 6pt, fill: white)
  // 公式
  txt(u, 380, 286, "$V_n = V_12 - V_\"S2\"$", size: 8pt, fill: bc)
  txt(u, 380, 304, "$V_n = j omega M_12 l_1 - j omega M_\"S2\" l_S$", size: 8pt, fill: bc)
  txt(u, 430, 178, "$V_\"1S\"$", size: 6pt)
})
