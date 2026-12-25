// 图 12.13 差分信号对参考地的不平衡引起的共模噪声回路
#import "./_kit.typ": *
#fig(540, 181, 12.0, u => {
  let bc = rgb("#1f4e9c")
  // 左右实线框 + 地参考
  rect(u, 8, 22, 132, 142, fill: white, stroke: 0.9pt + ink)
  rect(u, 318, 22, 454, 142, fill: white, stroke: 0.9pt + ink)
  txt(u, 70, 34, "差分信号源", size: 6.5pt)
  txt(u, 386, 34, "差分信号负载", size: 6.5pt)
  // 源
  circ(u, 62, 78, 14, stroke: 0.9pt + ink)
  ln(u, (62, 64), (62, 54), stroke: 0.9pt + ink)
  ln(u, (62, 92), (62, 108), stroke: 0.9pt + ink)
  txt(u, 30, 74, "$V_\\text{DM}$", size: 6.5pt, anchor: "left")
  ln(u, (48, 68), (48, 88), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.22))
  // 主回路（蓝色线）
  pl(u, ((62, 54), (350, 54), (350, 108), (62, 108), (62, 92)), stroke: 1.3pt + bc)
  arr(u, (180, 54), (220, 54), col: bc, t: 1.1pt, scale: 0.45)
  arr(u, (62, 108), (100, 108), col: bc, t: 1.1pt, scale: 0.45)
  // 负载 ZL
  rect(u, 350, 54, 366, 108, fill: white, stroke: 0.9pt + ink)
  txt(u, 372, 80, "$Z_L$", size: 6.5pt, anchor: "left")
  // 纵向虚线与地
  ln(u, (62, 54), (62, 22), stroke: 1.2pt + bc, dash: (4pt, 3pt))
  ln(u, (62, 108), (62, 142), stroke: 1.2pt + bc, dash: (4pt, 3pt))
  arr(u, (62, 42), (62, 26), col: bc, t: 1.0pt, scale: 0.4)
  ln(u, (62, 142), (62, 152), stroke: 1.0pt + ink)
  ln(u, (52, 152), (72, 152), stroke: 1.0pt + ink)
  ln(u, (56, 157), (68, 157), stroke: 1.0pt + ink)
  txt(u, 40, 166, "地球参考", size: 6.5pt)
  // 负载处纵向虚线到地
  ln(u, (366, 54), (366, 22), stroke: 1.2pt + bc, dash: (4pt, 3pt))
  ln(u, (366, 108), (366, 142), stroke: 1.2pt + bc, dash: (4pt, 3pt))
  arr(u, (366, 42), (366, 26), col: bc, t: 1.0pt, scale: 0.4)
  ln(u, (366, 142), (366, 152), stroke: 1.0pt + ink)
  ln(u, (356, 152), (376, 152), stroke: 1.0pt + ink)
  ln(u, (360, 157), (372, 157), stroke: 1.0pt + ink)
  txt(u, 386, 166, "地球参考", size: 6.5pt)
  // 地回路（蓝色虚线）
  ln(u, (72, 152), (356, 152), stroke: 1.2pt + bc, dash: (4pt, 3pt))
  arr(u, (180, 152), (140, 152), col: bc, t: 1.0pt, scale: 0.4)
  // 杂散电容
  for x in (310, 318) {
    ln(u, (x, 54), (x, 46), stroke: 0.8pt + ink)
    ln(u, (x, 108), (x, 116), stroke: 0.8pt + ink)
  }
  ln(u, (305, 46), (323, 46), stroke: 1.2pt + ink)
  ln(u, (305, 42), (323, 42), stroke: 1.2pt + ink)
  ln(u, (305, 116), (323, 116), stroke: 1.2pt + ink)
  ln(u, (305, 120), (323, 120), stroke: 1.2pt + ink)
  // 文字
  txt(u, 214, 44, "正向电流信号线", size: 7pt, weight: "bold")
  txt(u, 214, 124, "返回当前信号线", size: 7pt, weight: "bold")
  txt(u, 200, 82, "共模噪声", size: 7.5pt, fill: bc, weight: "bold")
})
