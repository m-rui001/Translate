// 图 11.5 导体电阻随频率变化（低频 R_DC，高频随 sqrt(f) 上升）
#import "./_kit.typ": *
#fig(409, 219, 10.5, u => {
  let ox = 46.0
  let oy = 200.0
  let x1 = 395.0
  let y1 = 30.0
  // 图框
  rect(u, ox, y1, x1, oy, stroke: 0.5pt + rgb("#9a9a9a"))
  // 网格（每格 44px）
  for i in range(1, 8) { ln(u, (ox + i * 44, y1), (ox + i * 44, oy), stroke: 0.35pt + rgb("#d5d5d5")) }
  for i in range(0, 6) { ln(u, (ox, y1 + i * 34), (x1, y1 + i * 34), stroke: 0.35pt + rgb("#d5d5d5")) }
  txt(u, 215, 14, "导体的电阻", size: 8pt)
  txt(u, 16, 118, "$log_10$（电阻[$Omega$])", size: 7.5pt, angle: 90deg)
  txt(u, 230, 214, "$log_10$（频率[赫兹]）", size: 7.5pt)
  // 电阻曲线
  let yflat = 146.0
  let yk = 143.0
  let xk = 236.0
  ln(u, (ox, yflat), (xk, yflat), stroke: 1.2pt + blue)
  ln(u, (xk, yk), (390, 62), stroke: 1.2pt + blue)
  // 转折前小段
  txt(u, 125, 136, "$R_\"LF\"$", size: 8pt)
  txt(u, ox - 4, yflat + 2, "$R_\"DC\"$", size: 8pt, anchor: "right")
  txt(u, 260, 118, "趋肤效应发生", size: 7.5pt)
  arr(u, (270, 128), (250, 144), col: ink, t: 0.5pt, scale: 0.35)
  txt(u, 300, 78, "$R_\"HF\" prop sqrt(f)$", size: 8pt)
  txt(u, 316, 118, "$R_\"HF\"$ 以 10dB/十倍频程增大", size: 7pt, angle: -35deg)
})
