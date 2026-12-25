// 图 11.44 TVS 二极管的击穿/钳位伏安特性（含 I_PP、V_BR、V_RWM、V_Clamp）
#import "./_kit.typ": *
#fig(386, 278, 10.5, u => {
  let ox = 150.0
  let oy = 190.0
  // 坐标轴
  arr(u, (ox - 106, oy), (352, oy), t: 0.9pt)
  arr(u, (ox, oy + 68), (ox, 22), t: 0.9pt)
  txt(u, 132, 20, "电流/A", size: 8pt)
  txt(u, 358, oy - 4, "电压/V", size: 8pt, anchor: "right")
  // 正向导通曲线（陡直上升）
  curve(u, ((ox, oy), (ox + 80, oy - 2), (ox + 108, oy - 8), (ox + 134, oy - 30), (ox + 154, oy - 72), (ox + 166, oy - 112)), stroke: 1.4pt + blue)
  // 反向击穿曲线（陡降）
  curve(u, ((ox, oy), (ox - 56, oy + 2), (ox - 78, oy + 8), (ox - 90, oy + 30), (ox - 96, oy + 62), (ox - 100, oy + 92)), stroke: 1.4pt + blue)
  // 阈值虚线
  ln(u, (ox, oy - 108), (ox + 146, oy - 108), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  ln(u, (ox + 146, oy - 108), (ox + 146, oy + 26), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  ln(u, (ox, oy + 108), (ox - 100, oy + 108), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  ln(u, (ox - 100, oy + 108), (ox - 100, oy), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  // 标注
  txt(u, ox - 6, 76, "$I_\"PP\"$", size: 8pt, anchor: "right")
  txt(u, ox - 6, 302, "$-I_\"PP\"$", size: 8pt, anchor: "right")
  txt(u, ox + 152, oy - 112, "$V_\"Clamp\"$", size: 8pt, anchor: "left")
  txt(u, ox + 100, oy - 16, "$V_\"BR\"$", size: 8pt)
  txt(u, ox + 60, oy + 18, "$V_\"RWM\"$", size: 8pt)
  txt(u, ox - 56, oy - 12, "$-V_\"Clamp\"$", size: 8pt)
  txt(u, ox - 76, oy + 16, "$-V_\"RWM\"$", size: 8pt)
  txt(u, ox - 82, oy + 50, "$-V_\"BR\"$", size: 8pt)
})
