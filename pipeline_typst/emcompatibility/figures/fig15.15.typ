// 图 15.15 交流电源输入 EMC 滤波器（保险丝 F、WE-TI HV、WE-VD、Cx、RD、Cy、WE-CMB 等）
#import "./_kit.typ": *
#fig(515, 211, 12.5, u => {
  let bc = rgb("#1f4e9c")
  // L/N 输入
  txt(u, 14, 48, "$L$", size: 7pt)
  ln(u, (26, 54), (52, 54), stroke: 0.9pt + ink)
  txt(u, 14, 170, "$N$", size: 7pt)
  ln(u, (26, 166), (52, 166), stroke: 0.9pt + ink)
  // 保险丝 F（黑块）
  rect(u, 52, 44, 76, 64, fill: ink, stroke: 0.5pt + ink)
  txt(u, 78, 80, "F", size: 7pt)
  ln(u, (76, 54), (94, 54), stroke: 0.9pt + ink)
  // 顶部电感 WE-TI HV（L 线）
  for i in range(0, 4) { curve(u, ((96 + i * 10, 54), (100 + i * 10, 44), (104 + i * 10, 44), (106 + i * 10, 54)), stroke: 1.1pt + ink) }
  ln(u, (94, 54), (104, 54), stroke: 0.9pt + ink)
  ln(u, (140, 54), (158, 54), stroke: 0.9pt + ink)
  txt(u, 118, 36, "WE-TI高压", size: 7pt)
  // 底部电感 WE-TI HV（N 线）
  for i in range(0, 4) { curve(u, ((96 + i * 10, 166), (100 + i * 10, 176), (104 + i * 10, 176), (106 + i * 10, 166)), stroke: 1.1pt + ink) }
  ln(u, (94, 166), (104, 166), stroke: 0.9pt + ink)
  ln(u, (140, 166), (158, 166), stroke: 0.9pt + ink)
  txt(u, 118, 190, "WE-TI高压", size: 7pt)
  // WE-VD 压敏电阻（L-N 之间）
  ln(u, (70, 64), (70, 86), stroke: 0.9pt + ink)
  rect(u, 62, 86, 78, 130, fill: white, stroke: 0.9pt + ink)
  pl(u, ((64, 126), (76, 90)), stroke: 0.9pt + ink)
  ln(u, (70, 130), (70, 166), stroke: 0.9pt + ink)
  txt(u, 56, 104, "WE-VD", size: 7pt, anchor: "right")
  // Cx
  ln(u, (158, 54), (158, 86), stroke: 0.9pt + ink)
  ln(u, (158, 86), (190, 86), stroke: 0.9pt + ink)
  ln(u, (190, 86), (190, 166), stroke: 0.9pt + ink)
  ln(u, (182, 110), (198, 110), stroke: 1.3pt + ink)
  ln(u, (182, 116), (198, 116), stroke: 1.3pt + ink)
  txt(u, 204, 112, "$C_x$", size: 7pt, anchor: "left")
  // RD
  ln(u, (204, 86), (218, 86), stroke: 0.9pt + ink)
  ln(u, (218, 86), (218, 120), stroke: 0.9pt + ink)
  rect(u, 212, 120, 224, 160, fill: white, stroke: 0.9pt + ink)
  txt(u, 228, 140, "$R_D$", size: 7pt, anchor: "left")
  ln(u, (218, 160), (218, 166), stroke: 0.9pt + ink)
  // Cy 与 PE
  ln(u, (250, 54), (250, 86), stroke: 0.9pt + ink)
  ln(u, (242, 86), (258, 86), stroke: 1.3pt + ink)
  ln(u, (242, 92), (258, 92), stroke: 1.3pt + ink)
  ln(u, (250, 92), (250, 120), stroke: 0.9pt + ink)
  txt(u, 262, 84, "$C_Y$", size: 7pt, anchor: "left")
  ln(u, (250, 120), (250, 166), stroke: 0.9pt + ink)
  ln(u, (250, 120), (250, 140), stroke: 0.9pt + ink)
  ln(u, (242, 140), (258, 140), stroke: 1.3pt + ink)
  ln(u, (242, 146), (258, 146), stroke: 1.3pt + ink)
  ln(u, (250, 146), (250, 166), stroke: 0.9pt + ink)
  txt(u, 262, 138, "$C_Y$", size: 7pt, anchor: "left")
  // PE
  ln(u, (250, 166), (250, 184), stroke: 0.9pt + ink)
  ln(u, (240, 184), (260, 184), stroke: 1.0pt + ink)
  ln(u, (244, 189), (256, 189), stroke: 1.0pt + ink)
  ln(u, (248, 194), (252, 194), stroke: 1.0pt + ink)
  txt(u, 250, 206, "PE", size: 7pt)
  // 节点
  for p in ((70, 54), (70, 166), (158, 54), (182, 86), (190, 166), (204, 86), (218, 166), (250, 54), (250, 166)) {
    circ(u, p.at(0), p.at(1), 3.2, fill: ink)
  }
  // WE-CMB 共模扼流圈
  ln(u, (250, 54), (298, 54), stroke: 0.9pt + ink)
  ln(u, (250, 166), (298, 166), stroke: 0.9pt + ink)
  for i in range(0, 4) {
    curve(u, ((306 + i * 11, 68), (310 + i * 11, 78), (316 + i * 11, 78), (319 + i * 11, 68)), stroke: 1.1pt + ink)
    curve(u, ((306 + i * 11, 152), (310 + i * 11, 142), (316 + i * 11, 142), (319 + i * 11, 152)), stroke: 1.1pt + ink)
  }
  ln(u, (298, 54), (306, 54), stroke: 0.9pt + ink)
  ln(u, (306, 54), (306, 68), stroke: 0.9pt + ink)
  ln(u, (352, 68), (352, 54), stroke: 0.9pt + ink)
  ln(u, (352, 54), (376, 54), stroke: 0.9pt + ink)
  ln(u, (298, 166), (306, 166), stroke: 0.9pt + ink)
  ln(u, (306, 166), (306, 152), stroke: 0.9pt + ink)
  ln(u, (352, 152), (352, 166), stroke: 0.9pt + ink)
  ln(u, (352, 166), (376, 166), stroke: 0.9pt + ink)
  txt(u, 328, 104, "WE-CMB", size: 7pt)
  // 输出 Cx
  ln(u, (376, 54), (414, 54), stroke: 0.9pt + ink)
  ln(u, (376, 166), (414, 166), stroke: 0.9pt + ink)
  ln(u, (394, 54), (394, 96), stroke: 0.9pt + ink)
  ln(u, (386, 96), (402, 96), stroke: 1.3pt + ink)
  ln(u, (386, 102), (402, 102), stroke: 1.3pt + ink)
  ln(u, (394, 102), (394, 166), stroke: 0.9pt + ink)
  txt(u, 408, 98, "$C_x$", size: 7pt, anchor: "left")
  // 输出端
  circ(u, 414, 54, 5, stroke: 0.9pt + ink)
  circ(u, 414, 166, 5, stroke: 0.9pt + ink)
  // 蓝色输出标注
  txt(u, 440, 98, "$tilde V_\"SMPS\"$", size: 8pt, fill: bc)
  arr(u, (440, 82), (440, 66), col: bc, t: 0.8pt, scale: 0.35)
  arr(u, (440, 114), (440, 130), col: bc, t: 0.8pt, scale: 0.35)
})
