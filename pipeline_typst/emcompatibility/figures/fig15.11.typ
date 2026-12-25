// 图 15.11 差分信号源/负载之间的差模与共模噪声源及电流回路（含共模噪声源 V_nCM）
#import "./_kit.typ": *
#fig(606, 232, 12.5, u => {
  let bc = rgb("#1f4e9c")
  // 左右方框
  dbox(u, 14, 20, 156, 172, col: ink, dash: (5pt, 3pt))
  dbox(u, 306, 20, 456, 172, col: ink, dash: (5pt, 3pt))
  txt(u, 85, 12, "差分信号源", size: 7pt)
  txt(u, 381, 12, "差分信号负载", size: 7pt)
  // 源内部：差模源 VDM
  circ(u, 92, 96, 16, stroke: 0.9pt + ink)
  arr(u, (84, 100), (84, 82), t: 0.7pt, scale: 0.35)
  txt(u, 58, 112, "$V_\"DM\"$", size: 7pt)
  // 源内左右纵线
  ln(u, (40, 68), (40, 132), stroke: 0.9pt + ink)
  ln(u, (140, 68), (140, 132), stroke: 0.9pt + ink)
  ln(u, (40, 68), (74, 68), stroke: 0.9pt + ink)
  ln(u, (110, 68), (140, 68), stroke: 0.9pt + ink)
  ln(u, (40, 132), (74, 132), stroke: 0.9pt + ink)
  ln(u, (110, 132), (140, 132), stroke: 0.9pt + ink)
  // 耦合电容（蓝色）
  for (x, y, vert) in ((44, 56, true), (56, 132, false), (56, 68, false), (140, 56, true)) {
    if vert {
      ln(u, (x, y), (x, y + 6), stroke: 0.8pt + bc)
      ln(u, (x - 5, y + 6), (x + 5, y + 6), stroke: 1.1pt + bc)
      ln(u, (x - 5, y + 11), (x + 5, y + 11), stroke: 1.1pt + bc)
      ln(u, (x, y + 11), (x, y + 16), stroke: 0.8pt + bc)
    } else {
      ln(u, (x, y), (x + 6, y), stroke: 0.8pt + bc)
      ln(u, (x + 6, y - 5), (x + 6, y + 5), stroke: 1.1pt + bc)
      ln(u, (x + 11, y - 5), (x + 11, y + 5), stroke: 1.1pt + bc)
      ln(u, (x + 11, y), (x + 17, y), stroke: 0.8pt + bc)
    }
  }
  // 两对主链路
  ln(u, (74, 68), (110, 68), stroke: 0.9pt + ink)
  ln(u, (74, 132), (110, 132), stroke: 0.9pt + ink)
  txt(u, 92, 78, "", size: 6pt)
  // 输出连结到负载
  ln(u, (140, 68), (350, 68), stroke: 0.9pt + ink)
  ln(u, (140, 132), (350, 132), stroke: 0.9pt + ink)
  // 差模噪声电流（灰色箭头，向源）
  arr(u, (236, 68), (200, 68), col: rgb("#555555"), t: 1.0pt, scale: 0.4)
  arr(u, (200, 132), (236, 132), col: rgb("#555555"), t: 1.0pt, scale: 0.4)
  txt(u, 216, 54, "差模", size: 6.5pt)
  txt(u, 216, 64, "噪声电流", size: 6.5pt)
  // 共模噪声电流（蓝色箭头）
  arr(u, (246, 68), (282, 68), col: bc, t: 1.0pt, scale: 0.4)
  arr(u, (282, 132), (246, 132), col: bc, t: 1.0pt, scale: 0.4)
  txt(u, 294, 94, "共模", size: 6pt, fill: bc)
  txt(u, 294, 106, "噪声电流", size: 6pt, fill: bc)
  // 负载内部
  ln(u, (350, 68), (350, 132), stroke: 0.9pt + ink)
  ln(u, (350, 132), (410, 132), stroke: 0.9pt + ink)
  ln(u, (350, 68), (410, 68), stroke: 0.9pt + ink)
  // ZL
  rect(u, 360, 82, 374, 118, fill: white, stroke: 0.9pt + ink)
  txt(u, 380, 100, "$Z_L$", size: 7pt, anchor: "left")
  ln(u, (410, 68), (410, 132), stroke: 0.9pt + ink)
  ln(u, (410, 132), (410, 168), stroke: 0.9pt + ink)
  // 负载接地
  ln(u, (402, 168), (418, 168), stroke: 1.0pt + ink)
  ln(u, (406, 173), (414, 173), stroke: 1.0pt + ink)
  ln(u, (409, 178), (411, 178), stroke: 1.0pt + ink)
  // 差模噪声源（灰色圆圈）
  circ(u, 238, 132, 11, fill: white, stroke: 0.8pt + rgb("#555555"))
  curve(u, ((232, 134), (236, 128), (241, 128), (245, 134)), stroke: 0.7pt + rgb("#555555"))
  txt(u, 238, 152, "差模", size: 6pt)
  txt(u, 238, 164, "噪声源", size: 6pt)
  txt(u, 226, 110, "$V_\"nDM\"$", size: 6pt, fill: rgb("#555555"))
  arr(u, (264, 132), (254, 132), col: rgb("#555555"), t: 0.8pt, scale: 0.35)
  // 共模噪声源（蓝色圆圈，底部）
  circ(u, 62, 196, 14, fill: white, stroke: 1.1pt + bc)
  curve(u, ((56, 198), (60, 192), (65, 192), (69, 198)), stroke: 0.9pt + bc)
  txt(u, 62, 224, "共模", size: 6pt, fill: bc)
  txt(u, 62, 236, "噪声源", size: 6pt, fill: bc)
  txt(u, 42, 186, "$V_\"nCM\"$", size: 6pt, fill: bc)
  arr(u, (42, 188), (42, 166), col: bc, t: 0.8pt, scale: 0.35)
  // 地线（虚线）
  ln(u, (40, 132), (40, 176), stroke: 0.8pt + ink)
  ln(u, (40, 176), (48, 176), stroke: 0.8pt + ink)
  ln(u, (62, 182), (62, 176), stroke: 0.8pt + ink)
  ln(u, (62, 210), (62, 224), stroke: 0.8pt + ink)
  pl(u, ((48, 224), (76, 224), (62, 238)), close: true, stroke: 0.9pt + ink)
  // 底部蓝色虚线环路
  pl(u, ((62, 210), (62, 214), (200, 214), (200, 210), (360, 210)), stroke: 1.0pt + bc, dash: (4pt, 3pt))
  arr(u, (150, 214), (130, 214), col: bc, t: 0.8pt, scale: 0.35)
  ln(u, (360, 210), (360, 196), stroke: 1.0pt + bc, dash: (4pt, 3pt))
  ln(u, (360, 196), (360, 178), stroke: 0.8pt + ink)
  // 地符号
  ln(u, (350, 196), (370, 196), stroke: 1.0pt + ink)
  ln(u, (354, 201), (366, 201), stroke: 1.0pt + ink)
  ln(u, (357, 206), (363, 206), stroke: 1.0pt + ink)
  txt(u, 90, 208, "共模噪声环路", size: 6pt, fill: bc)
})
