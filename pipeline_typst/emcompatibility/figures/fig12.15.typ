// 图 12.15 远场电磁辐射在差分信号回路上感应共模噪声电流 ICM1/ICM2
#import "./_kit.typ": *
#fig(832, 287, 13.0, u => {
  let bc = rgb("#1f4e9c")
  // 左右虚线框
  dbox(u, 8, 46, 132, 174, col: ink, dash: (5pt, 3pt))
  dbox(u, 310, 46, 450, 174, col: ink, dash: (5pt, 3pt))
  txt(u, 70, 36, "差分信号源", size: 6.5pt)
  txt(u, 380, 36, "差分信号负载", size: 6.5pt)
  // 源
  circ(u, 62, 110, 14, stroke: 0.9pt + ink)
  ln(u, (62, 96), (62, 74), stroke: 0.9pt + ink)
  ln(u, (62, 124), (62, 146), stroke: 0.9pt + ink)
  txt(u, 30, 106, "$V_\\text{DM}$", size: 6.5pt, anchor: "left")
  ln(u, (46, 98), (46, 120), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  // 主回路
  ln(u, (62, 74), (350, 74), stroke: 0.9pt + ink)
  ln(u, (350, 74), (385, 74), stroke: 0.9pt + ink)
  ln(u, (62, 146), (350, 146), stroke: 0.9pt + ink)
  ln(u, (350, 146), (385, 146), stroke: 0.9pt + ink)
  // 负载
  rect(u, 350, 74, 366, 146, fill: white, stroke: 0.9pt + ink)
  txt(u, 372, 110, "$Z_L$", size: 6.5pt, anchor: "left")
  // 杂散电容（右侧）
  for (yy, lab) in ((74, "电容+"), (146, "电容-")) {
    ln(u, (385, yy), (410, yy), stroke: 0.9pt + ink)
    ln(u, (410, yy - 8), (410, yy + 8), stroke: 1.2pt + ink)
    ln(u, (416, yy - 8), (416, yy + 8), stroke: 1.2pt + ink)
    ln(u, (416, yy), (434, yy), stroke: 0.9pt + ink)
    ln(u, (434, yy - 4), (434, yy + 4), stroke: 1.0pt + ink)
    txt(u, 444, yy, "流浪者", size: 5.5pt, fill: bc, anchor: "left")
    txt(u, 444, yy + 12, lab, size: 5.5pt, fill: bc, anchor: "left")
  }
  // 远场辐射源（蓝色）
  let rx = 200.0
  txt(u, rx, 168, "来源", size: 6.5pt, fill: bc, weight: "bold")
  txt(u, rx, 180, "电磁的", size: 6.5pt, fill: bc, weight: "bold")
  txt(u, rx, 192, "辐射（远场）", size: 6.5pt, fill: bc, weight: "bold")
  // 天线
  ln(u, (rx, 196), (rx, 222), stroke: 1.2pt + bc)
  ln(u, (rx - 10, 222), (rx + 10, 222), stroke: 1.2pt + bc)
  ln(u, (rx, 222), (rx, 234), stroke: 1.2pt + bc)
  // 地
  ln(u, (rx - 10, 242), (rx + 10, 242), stroke: 1.0pt + bc)
  ln(u, (rx - 6, 247), (rx + 6, 247), stroke: 1.0pt + bc)
  ln(u, (rx - 2, 252), (rx + 2, 252), stroke: 1.0pt + bc)
  // 辐射弧（上下）
  for d in range(1, 5) {
    draw.arc(P(u, rx, 132), start: 35deg, stop: 145deg, radius: (d * 16 + 22) * u, stroke: 1.2pt + bc)
    draw.arc(P(u, rx, 80), start: 215deg, stop: 325deg, radius: (d * 16 + 22) * u, stroke: 1.2pt + bc)
  }
  // 共模电流标注
  txt(u, 284, 58, "常见-", size: 6pt, fill: bc, weight: "bold", anchor: "right")
  txt(u, 284, 70, "模式噪声", size: 6pt, fill: bc, weight: "bold", anchor: "right")
  txt(u, 284, 82, "当前+ $I_\\text{CM1}$", size: 6pt, fill: bc, weight: "bold", anchor: "right")
  txt(u, 284, 152, "常见-", size: 6pt, fill: bc, weight: "bold")
  txt(u, 284, 164, "模式噪声", size: 6pt, fill: bc, weight: "bold")
  txt(u, 284, 176, "当前- $I_\\text{CM2}$", size: 6pt, fill: bc, weight: "bold")
})
