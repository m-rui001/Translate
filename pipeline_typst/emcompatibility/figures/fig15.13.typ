// 图 15.13 共模滤波器（共模扼流圈 + C1/C2 对地电容）插入差分信号链路
#import "./_kit.typ": *
#fig(547, 210, 12.0, u => {
  let bc = rgb("#1f4e9c")
  // 左右实线框
  rect(u, 8, 36, 122, 144, fill: white, stroke: 1.0pt + ink)
  rect(u, 362, 36, 500, 144, fill: white, stroke: 1.0pt + ink)
  txt(u, 64, 26, "差分信号源", size: 6pt)
  txt(u, 431, 26, "差分信号负载", size: 6pt)
  // 差模源
  circ(u, 66, 76, 15, stroke: 0.9pt + ink)
  arr(u, (58, 80), (58, 62), t: 0.7pt, scale: 0.35)
  txt(u, 32, 90, "$V_\"DM\"$", size: 6pt)
  ln(u, (42, 56), (42, 110), stroke: 0.9pt + ink)
  ln(u, (42, 56), (66, 56), stroke: 0.9pt + ink)
  ln(u, (66, 56), (66, 61), stroke: 0.9pt + ink)
  ln(u, (66, 91), (66, 110), stroke: 0.9pt + ink)
  ln(u, (42, 110), (106, 110), stroke: 0.9pt + ink)
  // 源内杂散电容（蓝色）
  ln(u, (50, 56), (50, 62), stroke: 0.8pt + bc)
  ln(u, (45, 62), (55, 62), stroke: 1.0pt + bc)
  ln(u, (45, 66), (55, 66), stroke: 1.0pt + bc)
  ln(u, (50, 66), (50, 110), stroke: 0.8pt + bc)
  // 上路到滤波器
  ln(u, (106, 56), (176, 56), stroke: 0.9pt + ink)
  ln(u, (106, 110), (176, 110), stroke: 0.9pt + ink)
  // 滤波器虚线框
  dbox(u, 176, 30, 346, 156, col: ink)
  txt(u, 261, 22, "共模滤波器", size: 6.5pt)
  // 共模扼流圈（两个绕组 + 磁芯）
  for i in range(0, 4) {
    curve(u, ((206 + i * 16, 48), (210 + i * 16, 40), (217 + i * 16, 40), (222 + i * 16, 48)), stroke: 1.1pt + bc)
    curve(u, ((206 + i * 16, 108), (210 + i * 16, 116), (217 + i * 16, 116), (222 + i * 16, 108)), stroke: 1.1pt + bc)
  }
  ln(u, (176, 48), (206, 48), stroke: 0.9pt + ink)
  ln(u, (270, 48), (316, 48), stroke: 0.9pt + ink)
  ln(u, (176, 108), (206, 108), stroke: 0.9pt + ink)
  ln(u, (270, 108), (316, 108), stroke: 0.9pt + ink)
  // 磁芯双线
  ln(u, (210, 74), (270, 74), stroke: 0.7pt + ink)
  ln(u, (210, 82), (270, 82), stroke: 0.7pt + ink)
  // 同名端圆点
  circ(u, 212, 38, 3, fill: bc)
  circ(u, 212, 118, 3, fill: bc)
  // C1/C2 到地（蓝色）
  ln(u, (190, 56), (190, 110), stroke: 0.9pt + ink)
  ln(u, (190, 120), (190, 144), stroke: 0.9pt + ink)
  ln(u, (182, 120), (198, 120), stroke: 1.1pt + bc)
  ln(u, (182, 125), (198, 125), stroke: 1.1pt + bc)
  ln(u, (190, 125), (190, 144), stroke: 0.9pt + ink)
  txt(u, 198, 116, "$C_1$", size: 6pt, fill: bc, anchor: "left")
  ln(u, (210, 108), (210, 144), stroke: 0.9pt + ink)
  ln(u, (202, 128), (218, 128), stroke: 1.1pt + bc)
  ln(u, (202, 134), (218, 134), stroke: 1.1pt + bc)
  txt(u, 220, 130, "$C_2$", size: 6pt, fill: bc, anchor: "left")
  // 地线（底部蓝色虚线）
  ln(u, (190, 156), (190, 144), stroke: 0.9pt + ink)
  ln(u, (190, 156), (406, 156), stroke: 0.9pt + ink)
  ln(u, (406, 156), (406, 144), stroke: 0.9pt + ink)
  ln(u, (210, 156), (210, 144), stroke: 0.9pt + ink)
  // 地符号
  pl(u, ((180, 156), (200, 156), (190, 170)), close: true, stroke: 0.9pt + ink)
  pl(u, ((396, 156), (416, 156), (406, 170)), close: true, stroke: 0.9pt + ink)
  // 负载内
  ln(u, (316, 48), (362, 48), stroke: 0.9pt + ink)
  ln(u, (316, 108), (362, 108), stroke: 0.9pt + ink)
  rect(u, 380, 62, 396, 102, fill: white, stroke: 0.9pt + ink)
  txt(u, 402, 80, "$Z_L$", size: 6pt, anchor: "left")
  ln(u, (380, 48), (380, 62), stroke: 0.9pt + ink)
  ln(u, (380, 102), (380, 110), stroke: 0.9pt + ink)
  ln(u, (362, 110), (406, 110), stroke: 0.9pt + ink)
  ln(u, (362, 48), (362, 110), stroke: 0.9pt + ink)
  // 高频蓝色电容（源侧与负载侧）
  for (x, y) in ((42, 48), (42, 116), (380, 48), (380, 116)) {
    ln(u, (x - 5, y), (x + 5, y), stroke: 1.1pt + bc)
    ln(u, (x - 5, y + 4), (x + 5, y + 4), stroke: 1.1pt + bc)
  }
  // 共模噪声电流（蓝色箭头）
  arr(u, (344, 48), (376, 48), col: bc, t: 1.0pt, scale: 0.4)
  arr(u, (376, 108), (344, 108), col: bc, t: 1.0pt, scale: 0.4)
  txt(u, 310, 160, "共模", size: 6.5pt, fill: bc, weight: "bold")
  txt(u, 310, 172, "噪声电流", size: 6.5pt, fill: bc, weight: "bold")
  // 左下：共模噪声源
  circ(u, 46, 172, 13, fill: white, stroke: 1.0pt + bc)
  curve(u, ((40, 174), (44, 168), (49, 168), (53, 174)), stroke: 0.8pt + bc)
  txt(u, 22, 166, "$V_\"nCM\"$", size: 6pt, fill: bc)
  arr(u, (46, 186), (46, 158), col: bc, t: 0.8pt, scale: 0.35)
  txt(u, 64, 178, "共模", size: 6pt, fill: bc)
  txt(u, 64, 190, "噪声源", size: 6pt, fill: bc)
  ln(u, (42, 146), (42, 158), stroke: 0.9pt + ink)
  ln(u, (46, 158), (42, 158), stroke: 0.9pt + ink)
  ln(u, (60, 186), (46, 186), stroke: 0.9pt + ink)
  ln(u, (46, 186), (46, 196), stroke: 0.9pt + ink)
  pl(u, ((36, 196), (56, 196), (46, 208)), close: true, stroke: 0.9pt + ink)
  // 底部蓝色虚线
  ln(u, (46, 186), (46, 190), stroke: 1.0pt + bc, dash: (4pt, 3pt))
  ln(u, (46, 190), (406, 190), stroke: 1.0pt + bc, dash: (4pt, 3pt))
  ln(u, (406, 190), (406, 156), stroke: 1.0pt + bc, dash: (4pt, 3pt))
  arr(u, (180, 190), (140, 190), col: bc, t: 0.8pt, scale: 0.35)
})
