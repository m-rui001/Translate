// 图 12.6b 感性耦合的物理模型：(上) 两电路导线间互感 M12；(下) 回路面积 A 与磁通 B
#import "./_kit.typ": *
#fig(263, 389, 10.0, u => {
  // ---------- 上：两导线与互感 ----------
  let ink2 = rgb("#333333")
  // Circuit 1 导线（粗黑斜线）
  pl(u, ((46, 144), (126, 88)), stroke: 6.0pt + ink2)
  // Circuit 1 源 V1
  circ(u, 46, 166, 10, stroke: 0.8pt + ink)
  curve(u, ((39, 168), (43, 162), (49, 162), (53, 168)), stroke: 0.7pt + ink)
  txt(u, 30, 168, "$V_1$", size: 7pt)
  ln(u, (46, 176), (46, 206), stroke: 0.8pt + ink)
  ln(u, (36, 206), (56, 206), stroke: 0.9pt + ink)
  ln(u, (40, 211), (52, 211), stroke: 0.9pt + ink)
  ln(u, (44, 216), (48, 216), stroke: 0.9pt + ink)
  ln(u, (46, 144), (46, 156), stroke: 0.8pt + ink)
  arr(u, (74, 120), (92, 108), t: 0.8pt)
  txt(u, 82, 116, "$I_1$", size: 7pt)
  // R1
  rect(u, 128, 42, 142, 74, fill: white, stroke: 0.8pt + ink)
  txt(u, 150, 54, "$R_1$", size: 7pt, anchor: "left")
  ln(u, (135, 74), (135, 98), stroke: 0.8pt + ink)
  // Circuit 2 导线（粗黑斜线）
  pl(u, ((72, 236), (190, 186)), stroke: 6.0pt + ink2)
  // R2
  rect(u, 168, 150, 182, 182, fill: white, stroke: 0.8pt + ink)
  txt(u, 190, 162, "$R_2$", size: 7pt, anchor: "left")
  ln(u, (175, 150), (175, 160), stroke: 0.8pt + ink)
  ln(u, (175, 184), (175, 196), stroke: 0.8pt + ink)
  // R 下方
  rect(u, 80, 260, 94, 296, fill: white, stroke: 0.8pt + ink)
  txt(u, 100, 278, "$R$", size: 7pt, anchor: "left")
  ln(u, (87, 260), (87, 232), stroke: 0.8pt + ink)
  ln(u, (87, 296), (87, 320), stroke: 0.8pt + ink)
  ln(u, (76, 320), (98, 320), stroke: 0.9pt + ink)
  ln(u, (80, 326), (94, 326), stroke: 0.9pt + ink)
  ln(u, (84, 332), (90, 332), stroke: 0.9pt + ink)
  // 互感虚线
  ln(u, (124, 110), (150, 152), stroke: 0.7pt + ink2, dash: (4pt, 3pt))
  txt(u, 150, 118, "$M_12$", size: 7pt)
  // 受扰源 Vn（蓝圈）
  circ(u, 126, 210, 11, stroke: 1.2pt + rgb("#1f6fb2"))
  curve(u, ((119, 212), (123, 206), (129, 206), (133, 212)), stroke: 1.0pt + rgb("#1f6fb2"))
  txt(u, 140, 210, "$V_n = j omega M_12 I_1$", size: 7pt, fill: rgb("#1f6fb2"), anchor: "left")
  txt(u, 140, 224, "$V_n = j omega B A cos(theta)$", size: 7pt, fill: rgb("#1f6fb2"), anchor: "left")
  // 文字
  txt(u, 158, 34, "电路 1 = 噪声源", size: 7.5pt)
  txt(u, 204, 104, "电路 2 = 受害者", size: 7.5pt, anchor: "left")

  // ---------- 下：回路面积 A ----------
  // 矩形填充斜线区域
  rect(u, 60, 314, 208, 372, fill: rgb("#f0f0f0"), stroke: 1.0pt + ink)
  for i in range(0, 34) {
    let x = 62 + i * 4.4
    ln(u, (x, 314), (x - 8, 372), stroke: 0.3pt + rgb("#999999"))
  }
  txt(u, 136, 344, "A区", size: 8pt)
  txt(u, 136, 304, "$V_n = j omega B A cos(theta)$", size: 7.5pt)
  // 上方感应源
  circ(u, 160, 308, 9, fill: white, stroke: 0.8pt + ink)
  curve(u, ((154, 310), (158, 304), (163, 304), (167, 310)), stroke: 0.7pt + ink)
  ln(u, (160, 299), (160, 292), stroke: 0.8pt + ink)
  // 左侧 R
  rect(u, 42, 328, 58, 358, fill: white, stroke: 0.8pt + ink)
  txt(u, 48, 343, "$R$", size: 7pt, anchor: "left")
  ln(u, (50, 328), (50, 314), stroke: 0.8pt + ink)
  ln(u, (50, 314), (60, 314), stroke: 0.8pt + ink)
  ln(u, (50, 358), (50, 380), stroke: 0.8pt + ink)
  ln(u, (40, 380), (60, 380), stroke: 0.9pt + ink)
  ln(u, (44, 385), (56, 385), stroke: 0.9pt + ink)
  ln(u, (48, 390), (52, 390), stroke: 0.9pt + ink)
  // 右侧 R2
  rect(u, 210, 328, 226, 358, fill: white, stroke: 0.8pt + ink)
  txt(u, 232, 343, "$R_2$", size: 7pt, anchor: "left")
  ln(u, (218, 328), (218, 314), stroke: 0.8pt + ink)
  ln(u, (208, 314), (218, 314), stroke: 0.8pt + ink)
  ln(u, (218, 358), (218, 372), stroke: 0.8pt + ink)
  ln(u, (208, 372), (218, 372), stroke: 0.8pt + ink)
})
