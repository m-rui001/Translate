// 图 12.17 不平衡界面等效模型：差模源、天线模源 VAM 与左右网络阻抗
#import "./_kit.typ": *
#fig(597, 300, 13.0, u => {
  let bc = rgb("#1f4e9c")
  // 左右虚线框
  dbox(u, 8, 36, 124, 136, col: ink, dash: (5pt, 3pt))
  dbox(u, 220, 36, 566, 136, col: ink, dash: (5pt, 3pt))
  txt(u, 66, 26, "差分信号源", size: 6.5pt)
  txt(u, 393, 26, "差分信号负载", size: 6.5pt)
  // 源
  circ(u, 44, 78, 13, stroke: 0.9pt + ink)
  ln(u, (44, 65), (44, 54), stroke: 0.9pt + ink)
  ln(u, (44, 91), (44, 112), stroke: 0.9pt + ink)
  txt(u, 14, 74, "$V_\\text{source}$", size: 5.5pt, anchor: "left")
  ln(u, (32, 68), (32, 86), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.2))
  // 主线
  ln(u, (44, 54), (90, 54), stroke: 0.9pt + ink)
  ln(u, (90, 54), (360, 54), stroke: 0.9pt + ink)
  ln(u, (360, 54), (480, 54), stroke: 0.9pt + ink)
  ln(u, (480, 54), (480, 112), stroke: 0.9pt + ink)
  ln(u, (44, 112), (90, 112), stroke: 0.9pt + ink)
  ln(u, (90, 112), (360, 112), stroke: 0.9pt + ink)
  ln(u, (360, 112), (480, 112), stroke: 0.9pt + ink)
  txt(u, 108, 44, "指挥1", size: 5.5pt)
  txt(u, 108, 124, "指挥2", size: 5.5pt)
  // 负载
  rect(u, 480, 54, 496, 112, fill: white, stroke: 0.9pt + ink)
  txt(u, 502, 80, "$Z_\\text{load}$", size: 6pt, anchor: "left")
  // 电流箭头与标注
  arr(u, (150, 54), (180, 54), t: 0.7pt)
  txt(u, 150, 42, "$I_\\text{DM}$", size: 6pt)
  ln(u, (226, 54), (226, 112), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  txt(u, 232, 72, "$V_\\text{DM}$", size: 6pt, anchor: "left")
  ln(u, (258, 54), (258, 112), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  txt(u, 264, 72, "$V_1$", size: 6pt, anchor: "left")
  // 不平衡界面虚线框
  dbox(u, 180, 36, 300, 266, col: ink, dash: (5pt, 3pt))
  txt(u, 240, 46, "不平衡接口", size: 6pt)
  // 节点
  for x in (180, 300, 360, 460) {
    circ(u, x, 54, 2.6, fill: ink)
    circ(u, x, 112, 2.6, fill: ink)
  }
  // 左侧两阻抗 Z1L/Z2L
  let zbox(x, y0, y1, lab) = {
    rect(u, x, y0, x + 14, y1, fill: white, stroke: 0.8pt + ink)
    txt(u, x + 20, (y0 + y1) / 2, lab, size: 5.5pt, anchor: "left")
  }
  ln(u, (180, 112), (180, 156), stroke: 0.8pt + ink)
  zbox(174, 156, 198, "$Z_\\text{1L}$")
  ln(u, (180, 198), (180, 216), stroke: 0.8pt + ink)
  ln(u, (170, 216), (190, 216), stroke: 0.8pt + ink)
  ln(u, (174, 221), (186, 221), stroke: 0.8pt + ink)
  ln(u, (226, 112), (226, 156), stroke: 0.8pt + ink)
  zbox(220, 156, 198, "$Z_\\text{2L}$")
  ln(u, (226, 198), (226, 216), stroke: 0.8pt + ink)
  ln(u, (216, 216), (236, 216), stroke: 0.8pt + ink)
  ln(u, (220, 221), (232, 221), stroke: 0.8pt + ink)
  // 右侧 Z1R/Z2R
  ln(u, (360, 112), (360, 156), stroke: 0.8pt + ink)
  zbox(354, 156, 198, "$Z_\\text{1R}$")
  ln(u, (360, 198), (360, 216), stroke: 0.8pt + ink)
  ln(u, (350, 216), (370, 216), stroke: 0.8pt + ink)
  ln(u, (354, 221), (366, 221), stroke: 0.8pt + ink)
  ln(u, (460, 112), (460, 156), stroke: 0.8pt + ink)
  zbox(454, 156, 198, "$Z_\\text{2R}$")
  ln(u, (460, 198), (460, 216), stroke: 0.8pt + ink)
  ln(u, (450, 216), (470, 216), stroke: 0.8pt + ink)
  ln(u, (454, 221), (466, 221), stroke: 0.8pt + ink)
  // 天线模源 VAM
  circ(u, 258, 232, 13, stroke: 1.1pt + bc)
  txt(u, 258, 232, "$V_\\text{AM}$", size: 5.5pt, fill: bc)
  ln(u, (258, 219), (258, 200), stroke: 0.8pt + ink)
  ln(u, (258, 245), (258, 266), stroke: 0.8pt + ink)
  arr(u, (230, 252), (250, 252), col: bc, t: 0.9pt, scale: 0.35)
  txt(u, 200, 256, "天线-", size: 5.5pt, fill: bc, weight: "bold", anchor: "left")
  txt(u, 200, 266, "模式", size: 5.5pt, fill: bc, weight: "bold", anchor: "left")
  txt(u, 200, 276, "源 $V_\\text{AM}$", size: 5.5pt, fill: bc, weight: "bold", anchor: "left")
  arr(u, (286, 244), (324, 228), col: bc, t: 0.9pt, scale: 0.35)
  txt(u, 320, 248, "天线-", size: 5.5pt, fill: bc, weight: "bold", anchor: "left")
  txt(u, 320, 258, "模式", size: 5.5pt, fill: bc, weight: "bold", anchor: "left")
  txt(u, 320, 268, "当前 $I_\\text{AM}$", size: 5.5pt, fill: bc, weight: "bold", anchor: "left")
  // 底部两个括号框
  rect(u, 62, 238, 196, 258, fill: white, stroke: 0.6pt + ink)
  txt(u, 129, 248, "$Z_\\text{1L}, Z_\\text{2L}, h_L$", size: 6pt)
  rect(u, 326, 238, 500, 258, fill: white, stroke: 0.6pt + ink)
  txt(u, 413, 248, "$Z_\\text{1R}, Z_\\text{2R}, h_R$", size: 6pt)
  // 大括号（用折线近似）
  pl(u, ((62, 232), (62, 224), (196, 224)), stroke: 0.6pt + ink)
  ln(u, (129, 224), (129, 218), stroke: 0.6pt + ink)
  pl(u, ((326, 224), (500, 224), (500, 232)), stroke: 0.6pt + ink)
  ln(u, (413, 224), (413, 218), stroke: 0.6pt + ink)
})
