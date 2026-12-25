// 图 12.16 共模噪声源 VCM 驱动两条差分线路上的共模噪声电流 ICM1/ICM2
#import "./_kit.typ": *
#fig(744, 296, 13.0, u => {
  let bc = rgb("#1f4e9c")
  // 左右虚线框
  dbox(u, 12, 32, 144, 232, col: ink, dash: (5pt, 3pt))
  dbox(u, 340, 32, 478, 232, col: ink, dash: (5pt, 3pt))
  txt(u, 78, 22, "差分信号源", size: 6.5pt)
  txt(u, 409, 22, "差分信号负载", size: 6.5pt)
  // 源
  circ(u, 72, 100, 14, stroke: 0.9pt + ink)
  ln(u, (72, 86), (72, 74), stroke: 0.9pt + ink)
  ln(u, (72, 114), (72, 126), stroke: 0.9pt + ink)
  txt(u, 34, 96, "$V_\\text{DM}$", size: 6.5pt, anchor: "left")
  ln(u, (58, 88), (58, 110), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  // 主回路
  ln(u, (72, 74), (350, 74), stroke: 0.9pt + ink)
  ln(u, (350, 74), (520, 74), stroke: 0.9pt + ink)
  ln(u, (72, 126), (350, 126), stroke: 0.9pt + ink)
  ln(u, (350, 126), (520, 126), stroke: 0.9pt + ink)
  // 负载
  rect(u, 380, 74, 396, 126, fill: white, stroke: 0.9pt + ink)
  txt(u, 402, 100, "$Z_L$", size: 6.5pt, anchor: "left")
  // 右侧杂散电容
  for (yy) in (74, 126) {
    ln(u, (520, yy), (538, yy), stroke: 0.9pt + ink)
    ln(u, (538, yy - 8), (538, yy + 8), stroke: 1.2pt + ink)
    ln(u, (544, yy - 8), (544, yy + 8), stroke: 1.2pt + ink)
    ln(u, (544, yy), (560, yy), stroke: 0.9pt + ink)
    ln(u, (560, yy - 4), (560, yy + 4), stroke: 1.0pt + ink)
  }
  txt(u, 570, 68, "流浪者", size: 5.5pt, fill: bc, anchor: "left")
  txt(u, 570, 80, "电容", size: 5.5pt, fill: bc, anchor: "left")
  txt(u, 570, 120, "流浪者", size: 5.5pt, fill: bc, anchor: "left")
  txt(u, 570, 132, "电容", size: 5.5pt, fill: bc, anchor: "left")
  // 蓝色箭头
  arr(u, (160, 74), (206, 74), col: bc, t: 1.0pt, scale: 0.4)
  arr(u, (206, 126), (160, 126), col: bc, t: 1.0pt, scale: 0.4)
  txt(u, 150, 48, "常见-", size: 6pt, fill: bc, weight: "bold")
  txt(u, 150, 60, "模式噪声", size: 6pt, fill: bc, weight: "bold")
  txt(u, 150, 72, "当前+ $I_\\text{CM1}$", size: 6pt, fill: bc, weight: "bold")
  txt(u, 150, 140, "常见-", size: 6pt, fill: bc, weight: "bold")
  txt(u, 150, 152, "模式噪声", size: 6pt, fill: bc, weight: "bold")
  txt(u, 150, 164, "当前+ $I_\\text{CM2}$", size: 6pt, fill: bc, weight: "bold")
  // 下方共模噪声源
  ln(u, (72, 126), (72, 148), stroke: 0.9pt + ink)
  ln(u, (72, 148), (72, 172), stroke: 0.9pt + ink)
  circ(u, 72, 190, 14, stroke: 0.9pt + ink)
  curve(u, ((65, 192), (69, 186), (75, 186), (79, 192)), stroke: 0.8pt + ink)
  ln(u, (72, 204), (72, 226), stroke: 0.9pt + ink)
  ln(u, (62, 226), (82, 226), stroke: 0.9pt + ink)
  ln(u, (66, 231), (78, 231), stroke: 0.9pt + ink)
  ln(u, (70, 236), (74, 236), stroke: 0.9pt + ink)
  arr(u, (72, 148), (72, 172), col: bc, t: 1.0pt, scale: 0.4)
  txt(u, 40, 154, "常见-", size: 5.5pt, fill: bc, weight: "bold", anchor: "right")
  txt(u, 40, 166, "模式噪声", size: 5.5pt, fill: bc, weight: "bold", anchor: "right")
  txt(u, 40, 178, "当前 $I_\\text{CM}$", size: 5.5pt, fill: bc, weight: "bold", anchor: "right")
  txt(u, 110, 194, "常见", size: 5.5pt, fill: bc, weight: "bold", anchor: "left")
  txt(u, 110, 206, "模式噪声", size: 5.5pt, fill: bc, weight: "bold", anchor: "left")
  txt(u, 110, 218, "源 $V_\\text{CM}$", size: 5.5pt, fill: bc, weight: "bold", anchor: "left")
  arr(u, (120, 204), (120, 176), col: bc, t: 0.8pt, scale: 0.35)
})
