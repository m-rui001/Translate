// 图 12.9 传导/共阻抗耦合引起的差模噪声电压 VnDM（含共模线阻抗 Z_com）
#import "./_kit.typ": *
#fig(1136, 324, 14.0, u => {
  let bc = rgb("#1f4e9c")
  // 三个框
  dbox(u, 18, 78, 196, 258, col: ink, dash: (5pt, 3pt))
  dbox(u, 208, 78, 846, 258, col: ink, dash: (5pt, 3pt))
  dbox(u, 866, 78, 1004, 258, col: ink, dash: (5pt, 3pt))
  txt(u, 106, 66, "差分信号源", size: 8pt)
  txt(u, 526, 66, "传导/公共阻抗耦合", size: 8pt)
  txt(u, 935, 66, "差分信号负载", size: 8pt)
  // 源
  circ(u, 120, 160, 20, stroke: 0.9pt + ink)
  ln(u, (120, 140), (120, 124), stroke: 0.9pt + ink)
  ln(u, (120, 180), (120, 212), stroke: 0.9pt + ink)
  txt(u, 42, 160, "$V_\"DM1\"$", size: 8pt, anchor: "left")
  arr(u, (120, 160), (120, 180), t: 0.8pt, scale: 0.4)
  // 主线上路（到负载 ZL1）
  ln(u, (120, 124), (250, 124), stroke: 0.9pt + ink)
  ln(u, (250, 124), (960, 124), stroke: 0.9pt + ink)
  ln(u, (960, 124), (960, 148), stroke: 0.9pt + ink)
  // 负载 ZL1 / ZL2
  rect(u, 952, 148, 968, 196, fill: white, stroke: 0.9pt + ink)
  txt(u, 976, 172, "$Z_\"L1\"$", size: 8pt, anchor: "left")
  rect(u, 900, 204, 916, 250, fill: white, stroke: 0.9pt + ink)
  txt(u, 880, 228, "$Z_\"L2\"$", size: 8pt, anchor: "right")
  // 下路（到 ZL2）
  ln(u, (120, 212), (120, 236), stroke: 0.9pt + ink)
  ln(u, (120, 236), (250, 236), stroke: 0.9pt + ink)
  ln(u, (250, 236), (900, 236), stroke: 0.9pt + ink)
  // 共模线阻抗框
  ln(u, (250, 236), (250, 180), stroke: 0.9pt + ink)
  rect(u, 300, 166, 372, 190, fill: white, stroke: 0.9pt + ink)
  ln(u, (250, 180), (300, 180), stroke: 0.9pt + ink)
  ln(u, (372, 180), (540, 180), stroke: 0.9pt + ink)
  ln(u, (540, 180), (540, 236), stroke: 0.9pt + ink)
  txt(u, 336, 152, "公共线", size: 7.5pt, fill: bc)
  txt(u, 336, 162, "$Z_\"com\"$", size: 7.5pt, fill: bc)
  txt(u, 344, 208, "$Z_\"com\"$", size: 7.5pt, fill: bc)
  // 噪声源 VDM2
  circ(u, 250, 236, 20, stroke: 0.9pt + ink)
  curve(u, ((242, 238), (246, 232), (254, 232), (258, 238)), stroke: 0.8pt + ink)
  txt(u, 280, 228, "$V_\"DM2\"$", size: 8pt, anchor: "left")
  // 蓝色噪声标注箭头
  ln(u, (252, 128), (424, 128), stroke: 1.2pt + bc, mark: (end: "stealth", scale: 0.5, fill: bc))
  txt(u, 336, 104, "差模", size: 7.5pt, fill: bc, weight: "bold")
  txt(u, 336, 116, "噪声电压 $V_\"nDM\"$", size: 7.5pt, fill: bc, weight: "bold")
  // 地
  ln(u, (960, 196), (960, 236), stroke: 0.9pt + ink)
  ln(u, (900, 250), (900, 270), stroke: 0.9pt + ink)
  ln(u, (890, 270), (910, 270), stroke: 0.9pt + ink)
  ln(u, (894, 275), (906, 275), stroke: 0.9pt + ink)
})
