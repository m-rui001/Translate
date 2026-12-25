// 图 15.8 LC 带通滤波器的幅频/相频特性与 C-L 串联（L 并联到地）电路
#import "./_kit.typ": *
#fig(423, 185, 11.0, u => {
  let bc = rgb("#1f4e9c")
  // 坐标轴
  let ox = 26.0
  let oy = 150.0
  let x1 = 264.0
  let y1 = 18.0
  arr(u, (ox, oy), (x1, oy), t: 0.9pt)
  arr(u, (ox, oy), (ox, y1), t: 0.9pt)
  arr(u, (x1, oy), (x1, y1), t: 0.9pt)
  txt(u, 24, 12, "$|H(f)|$ [dB]", size: 7pt, anchor: "left")
  txt(u, x1, 12, "$angle H(f)$ [$degree$]", size: 7pt, anchor: "right")
  txt(u, x1, oy + 12, "$f$ [赫兹]", size: 7pt, anchor: "right")
  ln(u, (ox, 52), (x1, 52), stroke: 0.6pt + ink, dash: (4pt, 3pt))
  txt(u, 28, 46, "-3 dB", size: 6pt)
  // 幅频：带通峰
  curve(u, ((ox + 2, oy - 2), (90, 100), (132, 56), (152, 44), (176, 62), (220, 116), (x1 - 4, oy - 8)), stroke: 1.5pt + bc)
  // 相频虚线：+90 -> -90
  curve(u, ((ox + 2, 56), (110, 64), (146, 90), (164, 112), (196, 132), (x1 - 4, 140)), stroke: 1.0pt + bc, dash: (5pt, 3pt))
  // 转折频率
  for (x, lab) in ((132, "$f_(c1)$"), (174, "$f_(c2)$")) {
    ln(u, (x, 44), (x, oy), stroke: 0.5pt + gray, dash: (3pt, 2pt))
    txt(u, x, oy + 12, lab, size: 6pt)
  }
  txt(u, 78, 92, "20 dB/十倍频程", size: 6pt)
  txt(u, 200, 88, "20 dB/十倍频程", size: 6pt)
  // 右侧电路：C 串联 + L 并联到地
  let cx = 300.0
  let y = 68.0
  ln(u, (cx, y), (cx + 16, y), stroke: 0.9pt + ink)
  // 电容
  ln(u, (cx + 16, y - 12), (cx + 16, y + 12), stroke: 1.4pt + ink)
  ln(u, (cx + 24, y - 12), (cx + 24, y + 12), stroke: 1.4pt + ink)
  txt(u, cx + 20, y - 22, "$C$", size: 7pt)
  ln(u, (cx + 24, y), (cx + 46, y), stroke: 0.9pt + ink)
  circ(u, cx + 50, y, 3.5, fill: ink)
  // 电感（黑块）到地
  ln(u, (cx + 50, y), (cx + 50, y + 18), stroke: 0.9pt + ink)
  rect(u, cx + 38, y + 18, cx + 62, y + 32, fill: ink, stroke: 0.5pt + ink)
  txt(u, cx + 70, y + 26, "$L$", size: 7pt, anchor: "left")
  ln(u, (cx + 50, y + 32), (cx + 50, y + 48), stroke: 0.9pt + ink)
  ln(u, (cx + 38, y + 48), (cx + 62, y + 48), stroke: 1.1pt + ink)
  ln(u, (cx + 42, y + 53), (cx + 58, y + 53), stroke: 1.1pt + ink)
  ln(u, (cx + 46, y + 58), (cx + 54, y + 58), stroke: 1.1pt + ink)
  ln(u, (cx + 50, y), (cx + 86, y), stroke: 0.9pt + ink)
})
