// 图 13.17 屏蔽电缆与非屏蔽电缆的噪声电压 |Vn| 随 log(ω) 变化对比
#import "./_kit.typ": *
#fig(481, 314, 11.5, u => {
  let ox = 112.0
  let oy = 262.0
  arr(u, (ox, oy), (470, oy), t: 1.0pt)
  arr(u, (ox, oy), (ox, 36), t: 1.0pt)
  txt(u, 44, 26, "噪声电压 $|V_n|$ [V]", size: 8pt, anchor: "left")
  txt(u, 460, oy + 18, "$log(omega)$ [弧度/秒]", size: 8pt, anchor: "right")
  // 非屏蔽电缆（黑色虚线，持续上升）
  ln(u, (ox, oy), (388, 34), stroke: 0.9pt + ink, dash: (6pt, 3pt))
  txt(u, 350, 54, "非屏蔽电缆", size: 8pt)
  arr(u, (356, 66), (344, 96), col: ink, t: 0.5pt, scale: 0.35)
  // 屏蔽电缆（蓝色曲线，趋于平台）
  curve(u, ((ox, oy), (ox + 46, 210), (ox + 86, 172), (ox + 124, 142), (ox + 154, 120), (ox + 192, 104), (ox + 232, 96), (ox + 290, 92), (ox + 348, 92)), stroke: 1.6pt + rgb("#1f6fb2"))
  txt(u, 142, 224, "屏蔽电缆", size: 8pt, fill: rgb("#1f6fb2"))
  // 平台渐近线
  ln(u, (ox, 92), (348, 92), stroke: 0.8pt + ink, dash: (5pt, 3pt))
  txt(u, 18, 118, "$|V_n| = |M_12 l_1 (R_s \\/ L_s)|$", size: 7.5pt, anchor: "left")
  // 虚线竖线转折频率
  ln(u, (238, 92), (238, oy), stroke: 0.7pt + ink, dash: (5pt, 3pt))
  txt(u, 238, oy + 28, "$omega = frac(R_s, L_s)$", size: 8pt)
  // 公式
  txt(u, 244, 60, "$|V_n| = |j omega M_12 l_1|$", size: 7.5pt)
  txt(u, 230, 150, "$|V_n| = |j omega M_12 l_1 (frac(R_s \\/ L_s, R_s \\/ L_s + j omega))|$", size: 7.5pt)
})
