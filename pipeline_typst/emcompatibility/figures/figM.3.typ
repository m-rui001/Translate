// 图 M.3 两 CMOS 集成电路（驱动与接收）之间的数字信号线：外接串联电阻 R_ext、输入电容 C_in 与输入电阻 R_in
// 原图：figures/figM.3.png（665×228）
#import "./_kit.typ": *
#fig(665, 228, 12.5, u => {
  let bc = rgb("#2f6fb5")
  let dk = rgb("#111111")
  // 左侧驱动芯片框
  draw.rect(P(u, 0, 1), P(u, 198, 209), fill: white, stroke: (paint: dk, thickness: 1.4pt))
  txt(u, 99, 22, "互补金属氧化物半导体集成电路", size: 11pt)
  txt(u, 99, 48, "司机", size: 11pt)
  // 驱动器三角形（尖端在 x=192, y=90）
  pl(u, ((141, 61), (141, 120), (192, 90)), close: true, fill: white, stroke: 1.4pt + dk)
  // 驱动器下引线与地
  ln(u, (168, 104), (168, 198), stroke: 1.4pt + dk)
  ln(u, (168, 198), (231, 198), stroke: 1.4pt + dk)
  ln(u, (231, 198), (231, 207), stroke: 1.4pt + dk)
  ln(u, (212, 209), (252, 209), stroke: 2.2pt + dk)
  ln(u, (219, 217), (247, 217), stroke: 2.2pt + dk)
  ln(u, (228, 224), (238, 224), stroke: 2.2pt + dk)

  // 驱动输出到 R_ext（水平信号线 y=90）
  ln(u, (192, 90), (212, 90), stroke: 1.4pt + dk)
  rect(u, 212, 80, 269, 101, fill: white, stroke: 1.4pt + dk)
  txt(u, 240, 62, $R_("分机")$, size: 12pt)

  // 中间信号线（蓝色部分表示未加端接的回流路径）
  ln(u, (269, 90), (579, 90), stroke: 1.4pt + dk)
  curve(u, ((306, 92), (314, 88), (330, 92), (344, 98), (356, 104), (366, 114), (370, 126), (368, 138)), stroke: 1.6pt + bc)

  // 右侧接收芯片框
  draw.rect(P(u, 465, 1), P(u, 664, 209), fill: white, stroke: (paint: dk, thickness: 1.4pt))
  txt(u, 565, 22, "互补金属氧化物半导体集成电路", size: 11pt)
  txt(u, 565, 48, "接收器", size: 11pt)

  // 接收输入节点：电容支路（x=500）与电阻支路（x=579）
  circ(u, 500, 90, 4.5, fill: dk)
  // 并联 C_in
  ln(u, (500, 90), (500, 138), stroke: 1.4pt + dk)
  ln(u, (480, 139), (521, 139), stroke: 2.0pt + dk)
  ln(u, (480, 152), (521, 152), stroke: 2.0pt + dk)
  ln(u, (500, 152), (500, 198), stroke: 1.4pt + dk)
  txt(u, 534, 145, $C_("在")$, size: 12pt)
  // 并联 R_in
  ln(u, (579, 90), (579, 112), stroke: 1.4pt + dk)
  rect(u, 569, 112, 589, 173, fill: white, stroke: 1.4pt + dk)
  ln(u, (579, 173), (579, 198), stroke: 1.4pt + dk)
  txt(u, 603, 145, $R_("在")$, size: 12pt)

  // 底部地线（接收端）
  ln(u, (432, 198), (580, 198), stroke: 1.4pt + dk)
  ln(u, (432, 198), (432, 206), stroke: 1.4pt + dk)
  ln(u, (413, 208), (453, 208), stroke: 2.2pt + dk)
  ln(u, (419, 215), (447, 215), stroke: 2.2pt + dk)
  ln(u, (425, 223), (440, 223), stroke: 2.2pt + dk)
})
