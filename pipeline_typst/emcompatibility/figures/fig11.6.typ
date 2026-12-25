// 图 11.6 导体内部自感随频率变化（高频按 1/sqrt(f) 下降）
#import "./_kit.typ": *
#fig(402, 264, 10.5, u => {
  let ox = 44.0
  let oy = 232.0
  let x1 = 384.0
  let y1 = 44.0
  rect(u, ox, y1, x1, oy, stroke: 0.5pt + rgb("#9a9a9a"))
  for i in range(1, 9) { ln(u, (ox + i * 42.5, y1), (ox + i * 42.5, oy), stroke: 0.35pt + rgb("#d5d5d5")) }
  for i in range(0, 5) { ln(u, (ox, y1 + i * 37.6), (x1, y1 + i * 37.6), stroke: 0.35pt + rgb("#d5d5d5")) }
  txt(u, 214, 12, "导体的内部自感", size: 8pt)
  txt(u, 14, 142, "$log_10$（电感[H]）", size: 7.5pt, angle: 90deg)
  txt(u, 214, 254, "$log_10$（频率[赫兹]）", size: 7.5pt)
  // 曲线：平台 -> 10dB/dec 下降
  let yflat = 118.0
  ln(u, (ox, yflat), (242, yflat), stroke: 1.2pt + blue)
  ln(u, (246, 122), (372, 210), stroke: 1.2pt + blue)
  txt(u, 62, 110, "$L_\"int,DC\"$", size: 7.5pt)
  txt(u, 124, 110, "$L_\"int,LF\"$", size: 7.5pt)
  txt(u, 254, 112, "趋肤效应发生", size: 7.5pt)
  arr(u, (262, 122), (252, 120), col: ink, t: 0.5pt, scale: 0.3)
  txt(u, 270, 152, "$L_\"int,HF\"$ 以 10dB/十倍频程减小", size: 7pt, angle: 34deg)
  txt(u, 248, 198, "$L_\"int,HF\" prop 1 \\/ sqrt(f)$", size: 7.5pt)
})
