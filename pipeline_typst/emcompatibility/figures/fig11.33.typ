// 图 11.33 共模电感的共模/差模阻抗定义与完整等效电路
#import "./_kit.typ": *
#fig(660, 411, 12.5, u => {
  let y1 = 52.0
  let y2 = 104.0
  // ---------- 左上：共模 Z1CM/Z2CM ----------
  arr(u, (118, y1), (160, y1), t: 0.6pt)
  arr(u, (118, y2), (160, y2), t: 0.6pt)
  rect(u, 160, y1 - 17, 224, y2 + 17, fill: white, stroke: 0.9pt + ink)
  txt(u, 192, (y1 + y2) / 2, "$Z_\"1CM\"$", size: 7pt)
  txt(u, 192, y1 - 12, "", size: 6pt)
  arr(u, (224, y1), (264, y1), t: 0.6pt)
  arr(u, (224, y2), (264, y2), t: 0.6pt)
  txt(u, 46, y1 + 8, "常见-", size: 6.5pt)
  txt(u, 46, y1 + 22, "模式电流", size: 6.5pt)
  txt(u, 270, y1 + 8, "常见-", size: 6.5pt, anchor: "left")
  txt(u, 270, y1 + 22, "模式电流", size: 6.5pt, anchor: "left")
  // 等效框内部分隔
  ln(u, (160, (y1 + y2) / 2), (224, (y1 + y2) / 2), stroke: 0.5pt + ink)
  txt(u, 192, y2 + 6, "$Z_\"2CM\"$", size: 7pt)

  // ---------- 右上：差模 Z1DM/Z2DM ----------
  arr(u, (430, y1), (474, y1), t: 0.6pt)
  arr(u, (540, y1), (584, y1), t: 0.6pt)
  arr(u, (540, y2), (496, y2), t: 0.6pt)
  arr(u, (474, y2), (430, y2), t: 0.6pt)
  rect(u, 474, y1 - 17, 540, y2 + 17, fill: white, stroke: 0.9pt + ink)
  ln(u, (474, (y1 + y2) / 2), (540, (y1 + y2) / 2), stroke: 0.5pt + ink)
  txt(u, 507, y1 + 4, "$Z_\"1DM\"$", size: 7pt)
  txt(u, 507, y2 + 4, "$Z_\"2DM\"$", size: 7pt)
  txt(u, 372, y1 + 8, "差动-", size: 6.5pt)
  txt(u, 372, y1 + 22, "模式电流", size: 6.5pt)
  txt(u, 590, y1 + 8, "差动-", size: 6.5pt, anchor: "left")
  txt(u, 590, y1 + 22, "模式电流", size: 6.5pt, anchor: "left")

  // ---------- 左下：共模扼流圈符号 ----------
  let cy = 270.0
  // 框
  dbox(u, 154, 196, 356, 330, col: rgb("#2f6fa8"))
  // 上线与下线
  ln(u, (70, 232), (154, 232), stroke: 0.9pt + ink)
  ln(u, (154, 232), (228, 232), stroke: 0.9pt + ink)
  ln(u, (228, 232), (270, 232), stroke: 0.9pt + ink)
  ln(u, (270, 232), (356, 232), stroke: 0.9pt + ink)
  ln(u, (356, 232), (470, 232), stroke: 0.9pt + ink)
  ln(u, (470, 232), (530, 232), stroke: 0.9pt + ink)
  // 下路
  ln(u, (70, 292), (154, 292), stroke: 0.9pt + ink)
  ln(u, (154, 292), (228, 292), stroke: 0.9pt + ink)
  ln(u, (228, 292), (270, 292), stroke: 0.9pt + ink)
  ln(u, (270, 292), (356, 292), stroke: 0.9pt + ink)
  ln(u, (356, 292), (470, 292), stroke: 0.9pt + ink)
  ln(u, (470, 292), (530, 292), stroke: 0.9pt + ink)
  // 箭头方向
  arr(u, (86, 232), (108, 232), t: 0.6pt)
  arr(u, (86, 292), (108, 292), t: 0.6pt)
  arr(u, (446, 232), (470, 232), t: 0.6pt)
  arr(u, (470, 292), (446, 292), t: 0.6pt)
  // 绕线符号（上 3 个弧，下 3 个弧）
  for i in range(0, 4) {
    let x = 190 + i * 34
    curve(u, ((x, 232), (x + 5, 220), (x + 22, 220), (x + 27, 232)), stroke: 1.4pt + blue)
    curve(u, ((x, 292), (x + 5, 304), (x + 22, 304), (x + 27, 292)), stroke: 1.4pt + blue)
    // 连接块
    ln(u, (x, 232), (x, 226), stroke: 1.2pt + blue)
  }
  // 同名端圆点
  circ(u, 176, 214, 4, fill: blue)
  circ(u, 176, 308, 4, fill: blue)
  txt(u, 240, 208, "共模扼流圈", size: 6.5pt, fill: blue)
  txt(u, 40, 228, "常见-", size: 6.5pt)
  txt(u, 40, 242, "模式电流", size: 6.5pt)
  txt(u, 470, 262, "差动-", size: 6.5pt)
  txt(u, 470, 276, "模式电流", size: 6.5pt)

  // ---------- 右下：两个线圈的等效电路框 ----------
  let rx0 = 440.0
  let rx1 = 650.0
  // Coil 1 框
  dbox(u, rx0, 150, rx1, 274)
  txt(u, rx0 + 12, 142, "线圈1", size: 6.5pt, anchor: "left")
  // 上路
  ln(u, (rx0 - 24, 170), (rx0, 170), stroke: 0.8pt + ink)
  ln(u, (rx0, 170), (rx0 + 28, 170), stroke: 0.8pt + ink)
  rect(u, rx0 + 28, 158, rx0 + 66, 182, fill: white, stroke: 0.8pt + ink)
  txt(u, rx0 + 47, 170, "$R_\"s1\"$", size: 5.5pt)
  ln(u, (rx0 + 66, 170), (rx0 + 96, 170), stroke: 0.8pt + ink)
  rect(u, rx0 + 96, 158, rx0 + 148, 182, fill: rgb("#2f6fa8"), stroke: 0.8pt + ink)
  txt(u, rx0 + 122, 170, "$L_1$", size: 5.5pt, fill: white)
  ln(u, (rx0 + 148, 170), (rx0 + 176, 170), stroke: 0.8pt + ink)
  rect(u, rx0 + 176, 158, rx0 + 210, 182, fill: rgb("#2f6fa8"), stroke: 0.8pt + ink)
  txt(u, rx0 + 193, 170, "$M_12$", size: 5.5pt, fill: white)
  ln(u, (rx0 + 210, 170), (rx1, 170), stroke: 0.8pt + ink)
  ln(u, (rx1, 170), (rx1 + 20, 170), stroke: 0.8pt + ink)
  // Rp1 上支路
  ln(u, (rx0 + 28, 170), (rx0 + 28, 138), stroke: 0.8pt + ink)
  ln(u, (rx0 + 28, 138), (rx0 + 60, 138), stroke: 0.8pt + ink)
  rect(u, rx0 + 60, 126, rx0 + 112, 150, fill: white, stroke: 0.8pt + ink)
  txt(u, rx0 + 86, 138, "$R_\"p1\"$", size: 5.5pt)
  ln(u, (rx0 + 112, 138), (rx0 + 176, 138), stroke: 0.8pt + ink)
  ln(u, (rx0 + 176, 138), (rx0 + 176, 170), stroke: 0.8pt + ink)
  // Cp1 顶支路
  ln(u, (rx0, 170), (rx0, 110), stroke: 0.8pt + ink)
  ln(u, (rx0, 110), (rx0 + 94, 110), stroke: 0.8pt + ink)
  ln(u, (rx0 + 112, 110), (rx1, 110), stroke: 0.8pt + ink)
  ln(u, (rx1, 110), (rx1, 170), stroke: 0.8pt + ink)
  ln(u, (rx0 + 94, 98), (rx0 + 94, 122), stroke: 1.2pt + ink)
  ln(u, (rx0 + 112, 98), (rx0 + 112, 122), stroke: 1.2pt + ink)
  txt(u, rx0 + 103, 88, "$C_\"p1\"$", size: 6pt)
  // Coil 2 框（镜像，下部）
  dbox(u, rx0, 290, rx1, 402)
  txt(u, rx0 + 12, 414, "线圈2", size: 6.5pt, anchor: "left")
  ln(u, (rx0 - 24, 318), (rx0, 318), stroke: 0.8pt + ink)
  rect(u, rx0 + 28, 306, rx0 + 56, 330, fill: white, stroke: 0.8pt + ink)
  txt(u, rx0 + 42, 318, "$R_\"s2\"$", size: 5.5pt)
  ln(u, (rx0 + 56, 318), (rx0 + 96, 318), stroke: 0.8pt + ink)
  rect(u, rx0 + 96, 306, rx0 + 148, 330, fill: rgb("#2f6fa8"), stroke: 0.8pt + ink)
  txt(u, rx0 + 122, 318, "$L_2$", size: 5.5pt, fill: white)
  ln(u, (rx0 + 148, 318), (rx0 + 176, 318), stroke: 0.8pt + ink)
  rect(u, rx0 + 176, 306, rx0 + 210, 330, fill: rgb("#2f6fa8"), stroke: 0.8pt + ink)
  txt(u, rx0 + 193, 318, "$M_21$", size: 5.5pt, fill: white)
  ln(u, (rx0 + 210, 318), (rx1, 318), stroke: 0.8pt + ink)
  ln(u, (rx1, 318), (rx1 + 20, 318), stroke: 0.8pt + ink)
  // Rp2 / Cp2
  ln(u, (rx0 + 28, 318), (rx0 + 28, 350), stroke: 0.8pt + ink)
  ln(u, (rx0 + 28, 350), (rx0 + 60, 350), stroke: 0.8pt + ink)
  rect(u, rx0 + 60, 338, rx0 + 112, 362, fill: white, stroke: 0.8pt + ink)
  txt(u, rx0 + 86, 350, "$R_\"p2\"$", size: 5.5pt)
  ln(u, (rx0 + 112, 350), (rx0 + 176, 350), stroke: 0.8pt + ink)
  ln(u, (rx0 + 176, 350), (rx0 + 176, 318), stroke: 0.8pt + ink)
  ln(u, (rx0, 318), (rx0, 382), stroke: 0.8pt + ink)
  ln(u, (rx0, 382), (rx0 + 94, 382), stroke: 0.8pt + ink)
  ln(u, (rx0 + 112, 382), (rx1, 382), stroke: 0.8pt + ink)
  ln(u, (rx1, 382), (rx1, 318), stroke: 0.8pt + ink)
  ln(u, (rx0 + 94, 370), (rx0 + 94, 394), stroke: 1.2pt + ink)
  ln(u, (rx0 + 112, 370), (rx0 + 112, 394), stroke: 1.2pt + ink)
  txt(u, rx0 + 103, 406, "$C_\"p2\"$", size: 6pt)
  // 匝间耦合 C12
  ln(u, (rx0 + 72, 274), (rx0 + 72, 290), stroke: 0.5pt + ink)
  circ(u, rx0 + 72, 282, 2, fill: ink)
  ln(u, (rx1, 234), (rx1 + 26, 234), stroke: 0.8pt + ink)
  ln(u, (rx1 + 26, 234), (rx1 + 26, 320), stroke: 0.8pt + ink)
  ln(u, (rx0 + 64, 282), (rx0 + 64, 246), stroke: 0.8pt + ink)
  ln(u, (rx0 + 64, 246), (rx1, 246), stroke: 0.8pt + ink)
  ln(u, (rx1, 246), (rx1, 234), stroke: 0.8pt + ink)
  txt(u, rx0 + 16, 270, "$C_\"12\"$", size: 6pt)
  txt(u, rx0 + 16, 336, "$C_\"12\"$", size: 6pt)
  // 虚线耦合
  curve(u, ((rx0 + 204, 196), (rx0 + 224, 210), (rx0 + 210, 236)), stroke: 0.6pt + blue)
  arr(u, (rx0 + 213, 230), (rx0 + 207, 240), col: blue, t: 0.6pt, scale: 0.3)
  curve(u, ((rx0 + 204, 284), (rx0 + 222, 292), (rx0 + 210, 300)), stroke: 0.6pt + blue)
})
