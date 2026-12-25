// 图 12.14 差分信号走线对地杂散电容引起的共模噪声电流 ICM1/ICM2
#import "./_kit.typ": *
#fig(668, 160, 12.5, u => {
  let bc = rgb("#1f4e9c")
  // 左右虚线框
  dbox(u, 12, 32, 130, 152, col: ink, dash: (5pt, 3pt))
  dbox(u, 310, 22, 422, 142, col: ink, dash: (5pt, 3pt))
  txt(u, 70, 22, "差分信号源", size: 6pt)
  txt(u, 366, 12, "差分信号负载", size: 6pt)
  // 源
  circ(u, 58, 86, 14, stroke: 0.9pt + ink)
  ln(u, (58, 72), (58, 50), stroke: 0.9pt + ink)
  ln(u, (58, 100), (58, 128), stroke: 0.9pt + ink)
  txt(u, 20, 84, "$V_\\text{DM}$", size: 6pt, anchor: "left")
  ln(u, (46, 76), (46, 96), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  // 主回路
  ln(u, (58, 50), (320, 50), stroke: 0.9pt + ink)
  ln(u, (320, 50), (610, 50), stroke: 0.9pt + ink)
  ln(u, (58, 128), (320, 128), stroke: 0.9pt + ink)
  ln(u, (320, 128), (610, 128), stroke: 0.9pt + ink)
  // 负载
  rect(u, 380, 50, 396, 128, fill: white, stroke: 0.9pt + ink)
  txt(u, 402, 88, "$Z_L$", size: 6pt, anchor: "left")
  // 杂散电容对
  for (yy) in (50, 128) {
    ln(u, (250, yy), (258, yy), stroke: 0.9pt + ink)
    ln(u, (258, yy - 8), (258, yy + 8), stroke: 1.2pt + ink)
    ln(u, (264, yy - 8), (264, yy + 8), stroke: 1.2pt + ink)
    ln(u, (264, yy), (272, yy), stroke: 0.9pt + ink)
  }
  txt(u, 208, 42, "联轴器", size: 6pt, fill: bc, anchor: "left")
  txt(u, 208, 32, "杂散电容", size: 6pt, fill: bc, anchor: "left")
  txt(u, 208, 148, "联轴器", size: 6pt, fill: bc, anchor: "left")
  txt(u, 208, 138, "杂散电容", size: 6pt, fill: bc, anchor: "left")
  // 噪声源
  circ(u, 290, 88, 12, stroke: 1.0pt + bc)
  curve(u, ((284, 90), (288, 85), (293, 85), (297, 90)), stroke: 0.8pt + bc)
  ln(u, (278, 88), (264, 88), stroke: 1.0pt + bc)
  ln(u, (302, 88), (314, 88), stroke: 1.0pt + bc)
  ln(u, (314, 80), (314, 96), stroke: 1.2pt + bc)
  ln(u, (320, 80), (320, 96), stroke: 1.2pt + bc)
  ln(u, (320, 88), (336, 88), stroke: 1.0pt + bc)
  ln(u, (336, 84), (336, 92), stroke: 1.0pt + bc)
  txt(u, 290, 70, "噪声源", size: 6pt, fill: bc)
  // 电流箭头与文字
  arr(u, (450, 50), (500, 50), col: bc, t: 1.0pt, scale: 0.4)
  arr(u, (500, 128), (450, 128), col: bc, t: 1.0pt, scale: 0.4)
  txt(u, 460, 40, "$I_\"CM1\"$", size: 6pt, fill: bc)
  txt(u, 460, 142, "$I_\"CM2\"$", size: 6pt, fill: bc)
  txt(u, 414, 68, "常见-", size: 6pt, fill: bc, weight: "bold")
  txt(u, 414, 80, "模式噪声", size: 6pt, fill: bc, weight: "bold")
  txt(u, 414, 92, "电流 $I_\"CM\"$", size: 6pt, fill: bc, weight: "bold")
  // 右侧杂散电容
  for (yy, lab) in ((50, "流浪者"), (128, "流浪者")) {
    ln(u, (610, yy), (626, yy), stroke: 0.9pt + ink)
    ln(u, (626, yy - 8), (626, yy + 8), stroke: 1.2pt + ink)
    ln(u, (632, yy - 8), (632, yy + 8), stroke: 1.2pt + ink)
    ln(u, (632, yy), (646, yy), stroke: 0.9pt + ink)
    ln(u, (646, yy - 4), (646, yy + 4), stroke: 1.0pt + ink)
  }
  txt(u, 600, 22, "流浪者", size: 6pt, fill: bc, anchor: "left")
  txt(u, 600, 12, "电容+", size: 6pt, fill: bc, anchor: "left")
  txt(u, 600, 150, "流浪者", size: 6pt, fill: bc, anchor: "left")
  txt(u, 600, 140, "电容-", size: 6pt, fill: bc, anchor: "left")
})
