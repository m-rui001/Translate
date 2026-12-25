// 图 12.10 差分信号对地杂散电容引起的差模噪声电流/电压（C_stray 与噪声源）
#import "./_kit.typ": *
#fig(845, 242, 13.0, u => {
  let bc = rgb("#1f4e9c")
  // 左右虚线框
  dbox(u, 18, 62, 196, 208, col: ink, dash: (5pt, 3pt))
  dbox(u, 660, 62, 800, 216, col: ink, dash: (5pt, 3pt))
  txt(u, 106, 52, "差分信号源", size: 7.5pt)
  txt(u, 730, 52, "差分信号负载", size: 7.5pt)
  // 源
  circ(u, 120, 140, 20, stroke: 0.9pt + ink)
  ln(u, (120, 120), (120, 100), stroke: 0.9pt + ink)
  ln(u, (120, 160), (120, 180), stroke: 0.9pt + ink)
  txt(u, 40, 130, "$V_\"DM\"$", size: 8pt, anchor: "left")
  arr(u, (120, 140), (120, 160), t: 0.8pt, scale: 0.4)
  // 两条主线
  ln(u, (120, 100), (700, 100), stroke: 0.9pt + ink)
  ln(u, (120, 180), (700, 180), stroke: 0.9pt + ink)
  // 蓝色噪声箭头（线上）
  arr(u, (190, 100), (150, 100), col: bc, t: 1.0pt, scale: 0.45)
  arr(u, (150, 180), (190, 180), col: bc, t: 1.0pt, scale: 0.45)
  // 杂散电容与噪声源
  ln(u, (290, 100), (290, 122), stroke: 1.0pt + bc)
  ln(u, (282, 122), (298, 122), stroke: 1.2pt + bc)
  ln(u, (282, 128), (298, 128), stroke: 1.2pt + bc)
  ln(u, (290, 128), (290, 142), stroke: 1.0pt + bc)
  ln(u, (290, 142), (338, 142), stroke: 1.0pt + bc)
  // 噪声源圆圈
  circ(u, 360, 142, 20, stroke: 1.0pt + bc)
  curve(u, ((352, 144), (356, 138), (364, 138), (368, 144)), stroke: 0.9pt + bc)
  txt(u, 360, 168, "噪声源", size: 7pt, fill: bc)
  // 噪声源接地
  ln(u, (380, 142), (414, 142), stroke: 1.0pt + bc)
  ln(u, (414, 130), (414, 154), stroke: 1.0pt + bc)
  ln(u, (424, 134), (424, 150), stroke: 1.0pt + bc)
  // 返回路径箭头（蓝色，下方）
  arr(u, (360, 200), (410, 200), col: bc, t: 1.0pt, scale: 0.45)
  // 标注
  txt(u, 240, 88, "差模", size: 7pt, fill: bc, weight: "bold")
  txt(u, 240, 76, "噪声电流 $I_\"nDM\"$", size: 7pt, fill: bc, weight: "bold")
  txt(u, 218, 148, "联轴器", size: 7pt, fill: bc)
  txt(u, 218, 160, "杂散电容", size: 7pt, fill: bc)
  // 负载
  rect(u, 700, 100, 716, 152, fill: white, stroke: 0.9pt + ink)
  txt(u, 690, 126, "$Z_L$", size: 8pt, anchor: "right")
  ln(u, (700, 100), (700, 100), stroke: 0.9pt + ink)
  ln(u, (700, 152), (700, 180), stroke: 0.9pt + ink)
  ln(u, (700, 180), (700, 200), stroke: 0.9pt + ink)
  ln(u, (690, 200), (710, 200), stroke: 0.9pt + ink)
  ln(u, (694, 205), (706, 205), stroke: 0.9pt + ink)
  ln(u, (698, 210), (702, 210), stroke: 0.9pt + ink)
  // 蓝色 VnDM
  arr(u, (770, 120), (770, 160), col: bc, t: 1.2pt, scale: 0.5)
  txt(u, 778, 124, "差模", size: 7pt, fill: bc, weight: "bold", anchor: "left")
  txt(u, 778, 136, "噪声电压", size: 7pt, fill: bc, weight: "bold", anchor: "left")
  txt(u, 778, 148, "$V_\"nDM\"$", size: 7pt, fill: bc, weight: "bold", anchor: "left")
})
