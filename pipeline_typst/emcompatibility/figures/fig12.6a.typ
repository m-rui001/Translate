// 图 12.6a 感性耦合：(上) 互感耦合等效电路；(下) 噪声电压随 log(ω) 线性上升
#import "./_kit.typ": *
#fig(254, 400, 9.5, u => {
  // ---------- 上：等效电路 ----------
  let y = 96.0
  // 初级回路
  ln(u, (52, 60), (52, 86), stroke: 0.8pt + ink)
  circ(u, 52, 98, 10, stroke: 0.8pt + ink)
  curve(u, ((45, 100), (49, 94), (55, 94), (59, 100)), stroke: 0.7pt + ink)
  txt(u, 62, 100, "$V_1$", size: 6pt, anchor: "left")
  ln(u, (52, 108), (52, 126), stroke: 0.8pt + ink)
  ln(u, (52, 126), (82, 126), stroke: 0.8pt + ink)
  circ(u, 52, 126, 2.8, fill: ink)
  ln(u, (52, 126), (52, 140), stroke: 0.8pt + ink)
  ln(u, (42, 140), (62, 140), stroke: 0.9pt + ink)
  ln(u, (46, 145), (58, 145), stroke: 0.9pt + ink)
  // R1
  rect(u, 82, 118, 128, 134, fill: white, stroke: 0.8pt + ink)
  txt(u, 105, 126, "$R_1$", size: 6pt)
  ln(u, (128, 126), (150, 126), stroke: 0.8pt + ink)
  // 初级电感 L1（黑框）
  ln(u, (52, 60), (150, 60), stroke: 0.8pt + ink)
  ln(u, (150, 60), (150, 114), stroke: 0.8pt + ink)
  rect(u, 142, 78, 160, 114, fill: ink, stroke: 0.6pt + ink)
  arr(u, (78, 60), (100, 60), t: 0.6pt)
  txt(u, 88, 50, "$I_1$", size: 6pt)
  // 互感 M12 虚线
  ln(u, (160, 82), (178, 82), stroke: 0.5pt + gray, dash: (3pt, 2pt))
  ln(u, (160, 110), (178, 110), stroke: 0.5pt + gray, dash: (3pt, 2pt))
  txt(u, 168, 72, "$-M_12$", size: 5.5pt)
  // 次级回路
  rect(u, 178, 78, 196, 114, fill: ink, stroke: 0.6pt + ink)
  ln(u, (178, 78), (226, 78), stroke: 0.8pt + ink)
  ln(u, (178, 114), (226, 114), stroke: 0.8pt + ink)
  ln(u, (226, 78), (226, 108), stroke: 0.8pt + ink)
  // R2 上方
  rect(u, 188, 54, 234, 70, fill: white, stroke: 0.8pt + ink)
  txt(u, 211, 62, "$R_2$", size: 6pt)
  ln(u, (226, 78), (226, 70), stroke: 0.8pt + ink)
  ln(u, (188, 62), (188, 78), stroke: 0.8pt + ink)
  // R 下方
  rect(u, 188, 122, 234, 138, fill: white, stroke: 0.8pt + ink)
  txt(u, 211, 130, "$R$", size: 6pt)
  ln(u, (178, 114), (178, 130), stroke: 0.8pt + ink)
  ln(u, (178, 130), (188, 130), stroke: 0.8pt + ink)
  // 地
  let gnd(x, yy) = {
    ln(u, (x, yy), (x, yy + 4), stroke: 0.8pt + ink)
    ln(u, (x - 9, yy + 4), (x + 9, yy + 4), stroke: 0.9pt + ink)
    ln(u, (x - 5, yy + 9), (x + 5, yy + 9), stroke: 0.9pt + ink)
  }
  gnd(226, 114)
  gnd(240, 138)
  ln(u, (234, 130), (240, 130), stroke: 0.8pt + ink)
  ln(u, (240, 130), (240, 134), stroke: 0.8pt + ink)
  // Vn 蓝色箭头
  ln(u, (238, 82), (238, 106), stroke: 1.2pt + rgb("#1f6fb2"), mark: (end: "stealth", scale: 0.4, fill: rgb("#1f6fb2")))
  txt(u, 240, 94, "$V_n$", size: 6pt, fill: rgb("#1f6fb2"), anchor: "left")

  // ---------- 下：曲线图 ----------
  let ox = 62.0
  let oy = 370.0
  arr(u, (ox, oy), (242, oy), t: 0.8pt)
  arr(u, (ox, oy), (ox, 218), t: 0.8pt)
  txt(u, 10, 210, "噪声电压", size: 6.5pt, anchor: "left")
  txt(u, 10, 222, "$|V_n|$ [V]", size: 6.5pt, anchor: "left")
  txt(u, 232, oy + 18, "$log(omega)$ [弧度/秒]", size: 6.5pt, anchor: "right")
  // 线性上升直线
  ln(u, (ox, oy), (220, 236), stroke: 1.4pt + rgb("#1f6fb2"))
  txt(u, 158, 224, "$V_n = j omega M_12 I_1$", size: 6.2pt, anchor: "left")
  // 内嵌小电路
  rect(u, 100, 292, 226, 356, fill: white, stroke: 0.4pt + rgb("#aaaaaa"))
  // 简化电路：V1、R1、L1、L2、R2、R、Vn
  ln(u, (120, 302), (150, 302), stroke: 0.7pt + ink)
  ln(u, (120, 302), (120, 334), stroke: 0.7pt + ink)
  circ(u, 120, 342, 6, stroke: 0.6pt + ink)
  ln(u, (120, 348), (120, 352), stroke: 0.7pt + ink)
  ln(u, (112, 352), (128, 352), stroke: 0.7pt + ink)
  rect(u, 130, 310, 152, 320, fill: white, stroke: 0.7pt + ink)
  rect(u, 160, 300, 168, 322, fill: ink, stroke: 0.5pt + ink)
  rect(u, 174, 300, 182, 322, fill: ink, stroke: 0.5pt + ink)
  ln(u, (168, 310), (174, 310), stroke: 0.4pt + gray, dash: (2pt, 1pt))
  rect(u, 190, 310, 212, 320, fill: white, stroke: 0.7pt + ink)
  rect(u, 192, 330, 212, 340, fill: white, stroke: 0.7pt + ink)
  ln(u, (182, 300), (222, 300), stroke: 0.7pt + ink)
  ln(u, (182, 322), (190, 322), stroke: 0.7pt + ink)
  ln(u, (222, 300), (222, 332), stroke: 0.7pt + ink)
  ln(u, (222, 332), (212, 332), stroke: 0.7pt + ink)
  ln(u, (182, 340), (192, 340), stroke: 0.7pt + ink)
  ln(u, (202, 340), (202, 350), stroke: 0.7pt + ink)
  ln(u, (193, 350), (211, 350), stroke: 0.8pt + ink)
  ln(u, (152, 302), (160, 302), stroke: 0.7pt + ink)
  ln(u, (112, 302), (120, 302), stroke: 0.7pt + ink)
  txt(u, 122, 294, "$V_1$", size: 4.5pt)
  txt(u, 134, 304, "$R_1$", size: 4.5pt)
  txt(u, 214, 316, "$V_n$", size: 4.5pt)
  txt(u, 194, 324, "$R$", size: 4.5pt)
  txt(u, 194, 346, "", size: 4.5pt)
})
