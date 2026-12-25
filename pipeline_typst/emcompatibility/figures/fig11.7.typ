// 图 11.7 导体内部阻抗 Z_int = R + jωL_int 的实部与虚部
#import "./_kit.typ": *
#fig(481, 317, 11.0, u => {
  let ox = 40.0
  let oy = 294.0
  let x1 = 468.0
  let y1 = 42.0
  rect(u, ox, y1, x1, oy, stroke: 0.5pt + rgb("#9a9a9a"))
  for i in range(1, 10) { ln(u, (ox + i * 42.8, y1), (ox + i * 42.8, oy), stroke: 0.35pt + rgb("#d5d5d5")) }
  for i in range(0, 7) { ln(u, (ox, y1 + i * 36), (x1, y1 + i * 36), stroke: 0.35pt + rgb("#d5d5d5")) }
  txt(u, 250, 12, "导体的内阻抗", size: 8pt)
  txt(u, 250, 28, "$Z_\"int\" = R + j omega L_\"int\"$", size: 8pt)
  txt(u, 12, 168, "$log_10$（阻抗[$Omega$])", size: 7.5pt, angle: 90deg)
  txt(u, 254, 309, "$log_10$（频率[赫兹]）", size: 7.5pt)
  // R 实部（蓝色）：平台后转 10dB/dec
  ln(u, (ox, 152), (276, 152), stroke: 1.2pt + blue)
  ln(u, (276, 150), (440, 80), stroke: 1.2pt + blue)
  txt(u, 98, 144, "$R_\"DC\"$", size: 8pt)
  // ωL 虚部（橙色）：整个频段 10dB/dec 直线
  ln(u, (ox, 216), (440, 80), stroke: 1.2pt + orange)
  txt(u, 88, 204, "$omega L_\"int\"$", size: 8pt, angle: -28deg)
  txt(u, 300, 100, "以 10dB/十倍频程增大", size: 7pt, angle: -24deg)
  txt(u, 294, 166, "趋肤效应发生", size: 7pt)
  arr(u, (300, 162), (282, 152), col: ink, t: 0.5pt, scale: 0.3)
  // 图例
  ln(u, (372, 252), (400, 252), stroke: 1.1pt + blue)
  txt(u, 404, 252, "Re{$Z_\"int\"$} [欧姆]", size: 7pt, anchor: "left")
  ln(u, (372, 272), (400, 272), stroke: 1.1pt + orange)
  txt(u, 404, 272, "Im{$Z_\"int\"$} [欧姆]", size: 7pt, anchor: "left")
})
