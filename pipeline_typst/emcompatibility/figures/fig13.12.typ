// 图 13.12 同轴金属圆筒法测量屏蔽体转移阻抗（电流 I[A]、长度 l[m]、电压 V）
#import "./_kit.typ": *
#fig(619, 132, 12.5, u => {
  let bc = rgb("#1f4e9c")
  let dk = rgb("#555555")
  // 外导体（同轴金属圆筒）上下边
  rect(u, 62, 28, 598, 44, fill: white, stroke: 1.0pt + ink)
  rect(u, 62, 102, 598, 118, fill: white, stroke: 1.0pt + ink)
  // 左端短路
  ln(u, (62, 44), (62, 102), stroke: 1.0pt + ink)
  // 右端短路
  ln(u, (598, 44), (598, 102), stroke: 1.0pt + ink)
  // 内导体（屏蔽体 under test）
  rect(u, 150, 64, 540, 82, fill: rgb("#d8d8d8"), stroke: 0.8pt + dk)
  // 内导体中心虚线与电流
  ln(u, (150, 73), (540, 73), stroke: 1.2pt + bc, dash: (5pt, 3pt))
  // 左侧信号源
  circ(u, 104, 73, 13, stroke: 0.9pt + ink)
  curve(u, ((97, 75), (101, 69), (108, 69), (112, 75)), stroke: 0.8pt + ink)
  ln(u, (62, 73), (91, 73), stroke: 0.9pt + ink)
  ln(u, (117, 73), (150, 73), stroke: 0.9pt + ink)
  arr(u, (124, 73), (144, 73), t: 0.7pt, scale: 0.35)
  txt(u, 128, 62, "$I$ [A]", size: 7pt)
  // 右侧电压表
  circ(u, 570, 73, 14, stroke: 0.9pt + ink)
  txt(u, 570, 73, "$V$", size: 7pt)
  ln(u, (540, 73), (556, 73), stroke: 0.9pt + ink)
  ln(u, (584, 73), (598, 73), stroke: 0.9pt + ink)
  // 回流箭头（外筒内）
  curve(u, ((540, 58), (546, 52), (554, 52), (560, 58)), stroke: 0.8pt + ink)
  arr(u, (560, 58), (588, 58), t: 0.7pt, scale: 0.3)
  curve(u, ((540, 88), (546, 94), (554, 94), (560, 88)), stroke: 0.8pt + ink)
  arr(u, (560, 88), (588, 88), t: 0.7pt, scale: 0.3)
  // 标注
  txt(u, 244, 20, "测试中的屏蔽", size: 7pt)
  arr(u, (250, 26), (260, 64), col: ink, t: 0.5pt, scale: 0.3)
  txt(u, 470, 20, "同心金属圆筒", size: 7pt)
  arr(u, (470, 26), (430, 28), col: ink, t: 0.5pt, scale: 0.3)
  // 长度 l 标注
  ln(u, (150, 122), (540, 122), stroke: 0.6pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.3))
  ln(u, (150, 112), (150, 130), stroke: 0.5pt + ink)
  ln(u, (540, 112), (540, 130), stroke: 0.5pt + ink)
  txt(u, 345, 130, "$l$ [m]", size: 7pt)
})
