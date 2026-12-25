// 图 11.23 磁芯的复磁导率 μ'、μ'' 与阻抗 |Z| 随频率变化
#import "./_kit.typ": *
#fig(593, 239, 12.0, u => {
  // ---------- 左：μ [H/m] ----------
  let ox = 46.0
  let oy = 205.0
  arr(u, (ox, oy), (300, oy), t: 0.7pt)
  arr(u, (ox, oy), (ox, 26), t: 0.7pt)
  txt(u, 34, 22, "$mu$ [H/m]", size: 8pt, anchor: "right")
  txt(u, 304, oy + 4, "$f$ [赫兹]", size: 8pt, anchor: "left")
  // μ' 曲线：平坦后小幅峰，再截止
  curve(u, ((ox, 90), (120, 88), (170, 86), (188, 76), (200, 82), (214, 120), (232, 182), (246, 198)), stroke: 1.2pt + blue)
  // μ'' 曲线：低频小、上升至峰值后下降
  curve(u, ((ox, oy), (80, 190), (130, 166), (170, 130), (196, 82), (214, 62), (236, 78), (262, 104), (282, 126), (294, 132)), stroke: 1.2pt + blue)
  txt(u, 150, 72, "$mu'$", size: 8pt, fill: blue)
  txt(u, 300, 130, "$mu''$", size: 8pt, fill: blue)
  // fres 标注
  ln(u, (214, 62), (214, 205), stroke: 0.5pt + gray, dash: (3pt, 2pt))
  txt(u, 222, 168, "$f_\"res\"$", size: 8pt)

  // ---------- 右：|Z| [Ω] ----------
  let bx = 356.0
  let by = 205.0
  arr(u, (bx, by), (588, by), t: 0.7pt)
  arr(u, (bx, by), (bx, 26), t: 0.7pt)
  txt(u, 342, 22, "$|Z|$ [$Omega$]", size: 8pt, anchor: "right")
  txt(u, 588, by + 4, "$f$ [赫兹]", size: 8pt, anchor: "left")
  // 阻抗曲线：先线性上升，谐振达峰后下降
  curve(u, ((bx, by), (bx + 40, 162), (bx + 78, 110), (bx + 108, 72), (bx + 132, 54), (bx + 158, 58), (bx + 184, 82), (bx + 210, 118), (bx + 232, 142)), stroke: 1.3pt + blue)
  // 峰顶虚线
  ln(u, (bx + 132, 54), (bx + 132, by), stroke: 0.5pt + gray, dash: (3pt, 2pt))
  txt(u, bx + 132, by + 20, "$f_\"res\"$", size: 8pt)
})
