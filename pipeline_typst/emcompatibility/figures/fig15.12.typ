// 图 15.12 差分信号线上的差模滤波器（L 串联 + C 并联）与差模噪声回路
#import "./_kit.typ": *
#fig(551, 160, 12.0, u => {
  let bc = rgb("#1f4e9c")
  // 左右实线框
  rect(u, 16, 30, 124, 134, fill: white, stroke: 1.0pt + ink)
  rect(u, 388, 30, 520, 134, fill: white, stroke: 1.0pt + ink)
  txt(u, 70, 22, "差分信号源", size: 6.5pt)
  txt(u, 454, 22, "差分信号负载", size: 6.5pt)
  // 差模源
  circ(u, 58, 86, 14, stroke: 0.9pt + ink)
  arr(u, (50, 90), (50, 72), t: 0.7pt, scale: 0.35)
  txt(u, 30, 100, "$V_\"DM\"$", size: 6.5pt)
  ln(u, (58, 72), (58, 48), stroke: 0.9pt + ink)
  ln(u, (58, 100), (58, 118), stroke: 0.9pt + ink)
  ln(u, (58, 48), (100, 48), stroke: 0.9pt + ink)
  ln(u, (100, 48), (100, 104), stroke: 0.9pt + ink)
  ln(u, (58, 118), (100, 118), stroke: 0.9pt + ink)
  ln(u, (100, 118), (100, 104), stroke: 0.9pt + ink)
  // 上路走线（到滤波器）
  ln(u, (100, 48), (210, 48), stroke: 0.9pt + ink)
  // 下路走线
  ln(u, (100, 104), (210, 104), stroke: 0.9pt + ink)
  // 差模滤波器虚线框
  dbox(u, 210, 24, 340, 116, col: ink)
  txt(u, 275, 16, "差模滤波器", size: 6.5pt)
  // 电感 L（上）
  rect(u, 232, 40, 280, 56, fill: ink, stroke: 0.5pt + ink)
  txt(u, 256, 34, "$L$", size: 7pt)
  ln(u, (210, 48), (232, 48), stroke: 0.9pt + ink)
  ln(u, (280, 48), (330, 48), stroke: 0.9pt + ink)
  // 电容 C（桥接两线）
  ln(u, (300, 48), (300, 64), stroke: 0.9pt + ink)
  ln(u, (292, 64), (308, 64), stroke: 1.3pt + ink)
  ln(u, (292, 70), (308, 70), stroke: 1.3pt + ink)
  ln(u, (300, 70), (300, 104), stroke: 0.9pt + ink)
  txt(u, 314, 66, "$C$", size: 7pt, anchor: "left")
  // 下路直接
  ln(u, (210, 104), (330, 104), stroke: 0.9pt + ink)
  // 输出到负载
  ln(u, (330, 48), (412, 48), stroke: 0.9pt + ink)
  ln(u, (330, 104), (412, 104), stroke: 0.9pt + ink)
  // 负载 ZL
  rect(u, 412, 48, 428, 104, fill: white, stroke: 0.9pt + ink)
  txt(u, 434, 76, "$Z_L$", size: 7pt, anchor: "left")
  // 差模噪声电流（蓝色箭头）
  arr(u, (152, 48), (196, 48), col: bc, t: 1.0pt, scale: 0.4)
  arr(u, (196, 104), (152, 104), col: bc, t: 1.0pt, scale: 0.4)
  txt(u, 128, 62, "差模", size: 6pt, fill: bc, weight: "bold")
  txt(u, 128, 74, "噪声电流", size: 6pt, fill: bc, weight: "bold")
  // 差模噪声源（蓝色圆圈）
  circ(u, 172, 104, 12, fill: white, stroke: 1.0pt + bc)
  curve(u, ((166, 106), (170, 100), (175, 100), (179, 106)), stroke: 0.8pt + bc)
  txt(u, 172, 88, "$V_\"nDM\"$", size: 6pt, fill: bc)
  txt(u, 152, 126, "差模", size: 6pt, fill: bc, weight: "bold")
  txt(u, 152, 138, "噪声源", size: 6pt, fill: bc, weight: "bold")
  // 接地
  ln(u, (112, 134), (112, 144), stroke: 0.9pt + ink)
  ln(u, (104, 144), (120, 144), stroke: 1.0pt + ink)
  ln(u, (107, 149), (117, 149), stroke: 1.0pt + ink)
  ln(u, (492, 134), (492, 144), stroke: 0.9pt + ink)
  ln(u, (484, 144), (500, 144), stroke: 1.0pt + ink)
  ln(u, (487, 149), (497, 149), stroke: 1.0pt + ink)
})
