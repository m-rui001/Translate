// 图 15.9 LC 带阻/陷波滤波器（并联 LC 谐振接地）的幅频与相频特性及电路
#import "./_kit.typ": *
#fig(441, 182, 11.0, u => {
  let bc = rgb("#1f4e9c")
  // 坐标轴
  let ox = 28.0
  let oy = 152.0
  let x1 = 266.0
  let y1 = 26.0
  arr(u, (ox, oy), (x1, oy), t: 0.9pt)
  arr(u, (ox, oy), (ox, y1), t: 0.9pt)
  arr(u, (x1, oy), (x1, y1), t: 0.9pt)
  txt(u, 24, 18, "$|H(f)|$ [dB]", size: 7pt, anchor: "left")
  txt(u, x1, 18, "$angle H(f)$ [$degree$]", size: 7pt, anchor: "right")
  txt(u, x1, oy + 12, "$f$ [赫兹]", size: 7pt, anchor: "right")
  ln(u, (ox, 60), (x1, 60), stroke: 0.6pt + ink, dash: (4pt, 3pt))
  txt(u, 28, 54, "-3 dB", size: 6pt)
  // 幅频：平坦 -> 在 f_c 处深陷波 -> 恢复
  curve(u, ((ox + 2, 42), (130, 44), (186, 48), (204, 100), (212, 146), (220, 96), (238, 46), (x1 - 4, 42)), stroke: 1.6pt + bc)
  // 相频虚线：0 -> -90 -> +90 -> 0
  curve(u, ((ox + 2, 102), (150, 104), (190, 120), (208, 146), (216, 72), (232, 64), (x1 - 4, 64)), stroke: 1.0pt + bc, dash: (5pt, 3pt))
  // 转折虚线
  for x in (194, 226) {
    ln(u, (x, 44), (x, oy), stroke: 0.5pt + gray, dash: (3pt, 2pt))
  }
  ln(u, (212, 60), (212, oy), stroke: 0.5pt + gray, dash: (3pt, 2pt))
  for (y, lab) in ((64, "90"), (84, "45"), (102, "0"), (128, "-45"), (146, "-90")) {
    txt(u, x1 + 4, y, lab, size: 5.5pt, anchor: "left")
  }
  txt(u, 166, oy + 12, "$f_(c1)$", size: 6pt)
  txt(u, 212, oy + 12, "$f_r$", size: 6pt)
  txt(u, 250, oy + 12, "$f_(c2)$", size: 6pt)
  // 右侧电路
  let cx = 316.0
  let y = 52.0
  ln(u, (cx, y), (cx + 30, y), stroke: 0.9pt + ink)
  circ(u, cx + 34, y, 3.5, fill: ink)
  // 电感（上方）
  ln(u, (cx + 34, y), (cx + 34, y - 20), stroke: 0.9pt + ink)
  rect(u, cx + 10, y - 36, cx + 58, y - 20, fill: ink, stroke: 0.5pt + ink)
  txt(u, cx + 34, y - 44, "$L$", size: 7pt)
  ln(u, (cx + 58, y - 28), (cx + 58, y), stroke: 0.9pt + ink)
  circ(u, cx + 58, y, 3.5, fill: ink)
  // 电容（下方）
  ln(u, (cx + 34, y), (cx + 34, y + 16), stroke: 0.9pt + ink)
  ln(u, (cx + 26, y + 16), (cx + 42, y + 16), stroke: 1.3pt + ink)
  ln(u, (cx + 26, y + 22), (cx + 42, y + 22), stroke: 1.3pt + ink)
  txt(u, cx + 50, y + 24, "$C$", size: 7pt, anchor: "left")
  ln(u, (cx + 34, y + 22), (cx + 58, y + 22), stroke: 0.9pt + ink)
  ln(u, (cx + 58, y + 22), (cx + 58, y), stroke: 0.9pt + ink)
  // 到地
  ln(u, (cx + 34, y + 16), (cx + 34, y + 46), stroke: 0.9pt + ink)
  ln(u, (cx + 16, y + 46), (cx + 52, y + 46), stroke: 1.2pt + ink)
  ln(u, (cx + 22, y + 52), (cx + 46, y + 52), stroke: 1.2pt + ink)
  ln(u, (cx + 28, y + 58), (cx + 40, y + 58), stroke: 1.2pt + ink)
  ln(u, (cx + 58, y), (cx + 92, y), stroke: 0.9pt + ink)
})
