// 图 12.4a 容性耦合的等效电路（V1、C1G、C12、C2G、R 与受扰电压 Vn）
#import "./_kit.typ": *
#fig(301, 147, 9.5, u => {
  let y = 68.0
  // 主横线（源）与受扰回路
  ln(u, (52, y), (112, y), stroke: 0.9pt + ink)
  ln(u, (112, y), (162, y), stroke: 0.9pt + ink)
  ln(u, (178, y), (226, y), stroke: 0.9pt + ink)
  // 源 V1
  circ(u, 52, 98, 14, stroke: 0.9pt + ink)
  curve(u, ((45, 100), (49, 94), (55, 94), (59, 100)), stroke: 0.8pt + ink)
  ln(u, (52, 68), (52, 84), stroke: 0.9pt + ink)
  ln(u, (52, 112), (52, 132), stroke: 0.9pt + ink)
  txt(u, 30, 98, "$V_1$", size: 8pt)
  // 节点
  circ(u, 112, y, 3.6, fill: ink)
  circ(u, 226, y, 3.6, fill: ink)
  // C1G
  ln(u, (112, y), (112, 92), stroke: 0.9pt + ink)
  ln(u, (98, 92), (126, 92), stroke: 1.3pt + ink)
  ln(u, (98, 102), (126, 102), stroke: 1.3pt + ink)
  ln(u, (112, 102), (112, 132), stroke: 0.9pt + ink)
  txt(u, 134, 96, "$C_\"1G\"$", size: 8pt, anchor: "left")
  // C12 与噪声电流 In
  ln(u, (112, y), (144, y), stroke: 0.9pt + ink)
  ln(u, (162, y), (226, y), stroke: 0.9pt + ink)
  ln(u, (162, y), (162, 54), stroke: 1.3pt + ink)
  ln(u, (170, y), (170, 54), stroke: 1.3pt + ink)
  ln(u, (170, y), (226, y), stroke: 0.9pt + ink)
  txt(u, 166, 44, "$C_\"12\"$", size: 8pt)
  arr(u, (120, y), (140, y), t: 0.8pt)
  txt(u, 122, y - 10, "$I_n$", size: 8pt, anchor: "left")
  // C2G
  ln(u, (226, y), (226, 92), stroke: 0.9pt + ink)
  ln(u, (212, 92), (240, 92), stroke: 1.3pt + ink)
  ln(u, (212, 102), (240, 102), stroke: 1.3pt + ink)
  ln(u, (226, 102), (226, 132), stroke: 0.9pt + ink)
  txt(u, 178, 100, "$C_\"2G\"$", size: 8pt, anchor: "right")
  // R 与 Vn
  ln(u, (226, y), (264, y), stroke: 0.9pt + ink)
  ln(u, (264, y), (264, 86), stroke: 0.9pt + ink)
  rect(u, 256, 86, 272, 118, fill: white, stroke: 0.9pt + ink)
  txt(u, 280, 102, "$R$", size: 8pt, anchor: "left")
  ln(u, (264, 118), (264, 134), stroke: 0.9pt + ink)
  // 地符号
  let gnd(x, yy) = {
    ln(u, (x, yy), (x, yy + 4), stroke: 0.8pt + ink)
    ln(u, (x - 10, yy + 4), (x + 10, yy + 4), stroke: 0.9pt + ink)
    ln(u, (x - 6, yy + 9), (x + 6, yy + 9), stroke: 0.9pt + ink)
    ln(u, (x - 2, yy + 13), (x + 2, yy + 13), stroke: 0.9pt + ink)
  }
  gnd(52, 132)
  gnd(112, 132)
  gnd(226, 132)
  gnd(264, 134)
  // Vn 蓝色箭头
  ln(u, (288, 84), (288, 122), stroke: 1.4pt + rgb("#1f6fb2"), mark: (end: "stealth", scale: 0.5, fill: rgb("#1f6fb2")))
  txt(u, 294, 104, "$V_n$", size: 8pt, fill: rgb("#1f6fb2"), anchor: "left")
})
