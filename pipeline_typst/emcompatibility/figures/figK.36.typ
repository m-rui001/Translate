// 图 K.36 IEC 61000-4-6 传导 RF 抗扰度测试装置
// CeTZ 手绘：AE1/CDN/EUT/CDN/AE2 链、参考接地板（斜线填充）、绝缘支撑与端接/衰减器/发生器连接。
#import "./_kit.typ": *

#fig(860, 313, 16, u => {
  let dgrey = rgb("#6f6f6f")
  let blueb = rgb("#1f5fa8")
  let lt = rgb("#dddddd")
  let box(x0, y0, x1, y1, fill: dgrey, stroke: none) = rect(u, x0, y0, x1, y1, fill: fill, stroke: stroke)
  let lbl(x, y, body, size: 8.4pt, fill: white) = txt(u, x, y, body, size: size, fill: fill)
  let conn(a, b) = ln(u, a, b, stroke: 1.4pt + rgb("#444444"))

  // ---------- 顶部设备链 ----------
  box(25, 5, 145, 77)
  lbl(85, 26, [辅助], size: 8.4pt); lbl(85, 41, [设备1], size: 8.4pt); lbl(85, 56, [(AE)], size: 8.4pt)
  box(237, 15, 285, 100)
  lbl(261, 42, [CDN], size: 8.4pt)
  box(360, 5, 480, 72, fill: blueb)
  lbl(420, 20, [设备], size: 8.4pt); lbl(420, 35, [测试中], size: 8.4pt); lbl(420, 50, [（受试设备）], size: 8.4pt)
  box(558, 15, 607, 100)
  lbl(582, 42, [CDN], size: 8.4pt)
  box(688, 5, 808, 77)
  lbl(748, 26, [辅助], size: 8.4pt); lbl(748, 41, [设备2], size: 8.4pt); lbl(748, 56, [(AE)], size: 8.4pt)
  // 设备间水平连线
  conn((145, 37), (237, 37)); conn((285, 37), (360, 37))
  conn((480, 37), (558, 37)); conn((607, 37), (688, 37))

  // ---------- 绝缘支撑 ----------
  box(50, 77, 140, 105, fill: lt)
  box(380, 72, 460, 105, fill: lt)
  box(708, 77, 798, 105, fill: lt)
  circ(u, 420, 88, 3.4, fill: black)

  // ---------- 参考接地板 ----------
  rect(u, 2, 105, 857, 114, fill: rgb("#f0f0f0"), stroke: 1pt + rgb("#333333"))
  for i in range(70) {
    let x0 = 4 + i * 12
    ln(u, (x0, 114), (x0 + 8, 105), stroke: 0.6pt + rgb("#333333"))
  }
  txt(u, 100, 126, [参考地（地球）], size: 7.4pt)
  // AE 屏蔽电缆拖地弧线
  curve(u, ((25, 70), (18, 82), (14, 96), (8, 105)), stroke: 1pt + rgb("#333333"))
  curve(u, ((808, 70), (815, 82), (820, 96), (828, 105)), stroke: 1pt + rgb("#333333"))

  // ---------- 端接 T ----------
  conn((256, 100), (256, 148))
  box(208, 148, 305, 186)
  lbl(256, 160, [终止], size: 8pt); lbl(256, 174, [(T)], size: 8pt)

  // ---------- 6 dB 衰减器 T2 ----------
  conn((583, 100), (583, 153))
  box(535, 153, 626, 212)
  lbl(580, 164, [6分贝], size: 8pt); lbl(580, 178, [衰减器], size: 8pt); lbl(580, 194, [(T2)], size: 8pt)

  // ---------- RF 测试发生器 ----------
  box(305, 221, 438, 310)
  lbl(371, 251, [射频测试], size: 8.4pt); lbl(371, 266, [发电机], size: 8.4pt)
  // 发生器输出：先向右再向上接 T2
  draw.line(P(u, 438, 255), P(u, 583, 255), stroke: 1.4pt + rgb("#444444"))
  draw.line(P(u, 583, 255), P(u, 583, 212), stroke: 1.4pt + rgb("#444444"))

  // 绝缘支撑注释框
  rect(u, 338, 137, 456, 165, fill: white, stroke: 0.8pt + rgb("#444444"))
  txt(u, 397, 145, [0.1m厚], size: 7pt)
  txt(u, 397, 157, [绝缘支撑], size: 7pt)
  draw.line(P(u, 414, 135), P(u, 420, 90), stroke: 0.8pt + rgb("#333333"))
})
