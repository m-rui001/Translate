// 图 12.3 共模噪声电流的形成：两台电路共用接地阻抗 Z_com
#import "./_kit.typ": *
#fig(645, 283, 12.0, u => {
  // 上：两电路框
  rect(u, 8, 134, 76, 152, fill: white, stroke: 0.8pt + ink)
  txt(u, 42, 143, "电路1", size: 6.5pt)
  rect(u, 88, 134, 156, 152, fill: white, stroke: 0.8pt + ink)
  txt(u, 122, 143, "电路2", size: 6.5pt)
  // 接地线
  ln(u, (42, 152), (42, 176), stroke: 0.8pt + ink)
  ln(u, (122, 152), (122, 176), stroke: 0.8pt + ink)
  ln(u, (42, 176), (122, 176), stroke: 0.8pt + ink)
  ln(u, (82, 176), (82, 200), stroke: 0.8pt + ink)
  // Z_com
  rect(u, 74, 200, 90, 250, fill: white, stroke: 0.8pt + ink)
  txt(u, 94, 225, "$Z_\"com\"$", size: 6.5pt, anchor: "left")
  // 地
  ln(u, (82, 250), (82, 262), stroke: 0.8pt + ink)
  ln(u, (68, 262), (96, 262), stroke: 0.9pt + ink)
  ln(u, (72, 268), (92, 268), stroke: 0.9pt + ink)
  ln(u, (77, 274), (87, 274), stroke: 0.9pt + ink)
  // 电流标注与箭头
  arr(u, (42, 160), (42, 172), t: 0.6pt)
  txt(u, 36, 168, "$I_1$", size: 6.5pt, anchor: "right")
  arr(u, (122, 172), (122, 160), t: 0.6pt)
  txt(u, 128, 166, "$I_2$", size: 6.5pt, anchor: "left")
  arr(u, (82, 180), (82, 194), t: 0.6pt)
  txt(u, 90, 188, "$I = I_1 + I_2$", size: 6.5pt, anchor: "left")
  // 右图：电源—线路—两电路
  // Power Supply 虚线框
  dbox(u, 152, 40, 262, 168, col: rgb("#555555"), dash: (3pt, 2pt))
  txt(u, 207, 52, "电源", size: 6.5pt)
  // 电源符号
  circ(u, 176, 88, 9, stroke: 0.8pt + ink)
  ln(u, (176, 88), (176, 106), stroke: 0.8pt + ink)
  ln(u, (166, 106), (186, 106), stroke: 0.8pt + ink)
  ln(u, (176, 126), (176, 140), stroke: 0.8pt + ink)
  // 上线
  ln(u, (185, 132), (262, 132), stroke: 0.8pt + ink)
  ln(u, (262, 132), (316, 132), stroke: 0.8pt + ink)
  ln(u, (316, 132), (350, 132), stroke: 0.8pt + ink)
  // 下线
  ln(u, (176, 148), (262, 148), stroke: 0.8pt + ink)
  ln(u, (262, 148), (316, 148), stroke: 0.8pt + ink)
  ln(u, (316, 148), (350, 148), stroke: 0.8pt + ink)
  // Zline-supply / Zline-GND
  rect(u, 308, 122, 346, 142, fill: white, stroke: 0.8pt + ink)
  rect(u, 308, 138, 346, 158, fill: white, stroke: 0.8pt + ink)
  txt(u, 327, 132, "$Z_\"line-supply\"$", size: 5pt)
  txt(u, 327, 148, "$Z_\"line-GND\"$", size: 5pt)
  txt(u, 270, 88, "$I = I_1 + I_2$", size: 6pt)
  arr(u, (300, 96), (318, 118), t: 0.5pt, scale: 0.3)
  txt(u, 250, 118, "$Z_\"line-supply\"$", size: 5pt, anchor: "right")
  txt(u, 250, 162, "$Z_\"line-GND\"$", size: 5pt, anchor: "right")
  // 节点
  circ(u, 350, 132, 3.2, fill: ink)
  circ(u, 350, 148, 3.2, fill: ink)
  // Circuit 1 虚线框
  dbox(u, 350, 46, 490, 174, col: rgb("#555555"), dash: (3pt, 2pt))
  txt(u, 420, 58, "电路1", size: 6.5pt)
  // 上支路 & Z_L1
  ln(u, (350, 132), (410, 132), stroke: 0.8pt + ink)
  ln(u, (410, 132), (410, 104), stroke: 0.8pt + ink)
  ln(u, (410, 104), (438, 104), stroke: 0.8pt + ink)
  rect(u, 438, 92, 470, 116, fill: white, stroke: 0.8pt + ink)
  txt(u, 454, 104, "$Z_\"L1\"$", size: 6pt)
  ln(u, (470, 104), (470, 140), stroke: 0.8pt + ink)
  ln(u, (470, 140), (350, 140), stroke: 0.8pt + ink)
  // 下支路 & 节点
  circ(u, 392, 148, 3.2, fill: ink)
  ln(u, (392, 148), (392, 210), stroke: 0.8pt + ink)
  ln(u, (392, 210), (392, 250), stroke: 0.8pt + ink)
  // Circuit 2 虚线框
  dbox(u, 350, 190, 490, 270, col: rgb("#555555"), dash: (3pt, 2pt))
  txt(u, 420, 200, "电路2", size: 6.5pt)
  rect(u, 418, 228, 450, 252, fill: white, stroke: 0.8pt + ink)
  txt(u, 434, 240, "$Z_\"L2\"$", size: 6pt)
  ln(u, (392, 224), (418, 224), stroke: 0.8pt + ink)
  ln(u, (450, 224), (470, 224), stroke: 0.8pt + ink)
  ln(u, (470, 224), (470, 262), stroke: 0.8pt + ink)
  ln(u, (470, 262), (360, 262), stroke: 0.8pt + ink)
  // 电流箭头
  arr(u, (220, 132), (242, 132), t: 0.6pt)
  txt(u, 218, 120, "$I = I_1 + I_2$", size: 6pt)
  arr(u, (242, 148), (220, 148), t: 0.6pt)
  txt(u, 218, 162, "$I = I_1 + I_2$", size: 6pt)
  arr(u, (372, 132), (354, 132), t: 0.6pt)
  txt(u, 372, 120, "$I_1$", size: 6pt)
  arr(u, (354, 148), (372, 148), t: 0.6pt)
  txt(u, 372, 162, "$I_2$", size: 6pt)
  txt(u, 396, 140, "$V_1$", size: 6pt, anchor: "left")
  // 底部公式
  txt(u, 310, 246, "$Z_\"com\" = Z_\"line-GND\" + Z_\"line-supply\"$", size: 7pt)
})
