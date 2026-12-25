// 图 11.41b ZnO 与 SiC 压敏电阻的伏安（I-V）特性对比
#import "./_kit.typ": *
#fig(286, 237, 9.5, u => {
  let blue = rgb("#1f4e9c")
  let gray = rgb("#8a8a8a")
  // 坐标轴
  let ox = 100.0
  let oy = 158.0
  arr(u, (ox - 72, oy), (262, oy), t: 0.8pt)
  arr(u, (ox, oy + 62), (ox, 22), t: 0.8pt)
  txt(u, 56, 20, "电流/A", size: 7.5pt)
  txt(u, 266, oy - 4, "电压/V", size: 7.5pt, anchor: "right")
  // 曲线：ZnO（蓝，陡直）与 SiC（灰，缓升且双向对称）
  // 正向
  curve(u, ((ox, oy), (ox + 50, oy - 2), (ox + 66, oy - 8), (ox + 74, oy - 24), (ox + 80, oy - 60), (ox + 83, oy - 96), (ox + 86, oy - 122)), stroke: 1.2pt + blue)
  curve(u, ((ox, oy), (ox + 40, oy - 2), (ox + 76, oy - 18), (ox + 110, oy - 52), (ox + 134, oy - 86), (ox + 150, oy - 118)), stroke: 1.2pt + gray)
  // 反向
  curve(u, ((ox, oy), (ox - 30, oy + 2), (ox - 46, oy + 12), (ox - 58, oy + 34), (ox - 78, oy + 62), (ox - 96, oy + 82)), stroke: 1.2pt + gray)
  curve(u, ((ox, oy), (ox - 50, oy + 2), (ox - 64, oy + 10), (ox - 70, oy + 34), (ox - 82, oy + 72), (ox - 92, oy + 104)), stroke: 1.2pt + blue)
  // 阈值虚线
  ln(u, (ox, oy - 16), (ox + 74, oy - 16), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  ln(u, (ox - 46, oy), (ox - 46, oy - 40), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  ln(u, (ox, oy + 16), (ox + 74, oy + 16), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  // 标注
  txt(u, ox - 26, oy - 34, "$-V_\"BR\"$", size: 6.5pt)
  txt(u, ox - 26, oy - 22, "$-V_\"Var\"$", size: 6.5pt)
  txt(u, ox + 66, oy - 34, "$V_\"BR\"$", size: 6.5pt)
  txt(u, ox + 66, oy - 22, "$V_\"Var\"$", size: 6.5pt)
  txt(u, ox + 8, oy - 24, "$I_\"BR\" = 1mA$", size: 6.5pt, anchor: "left")
  txt(u, ox - 6, oy + 24, "$-I_\"BR\" = 1mA$", size: 6.5pt, anchor: "right")
  txt(u, 170, 56, "氧化锌", size: 8pt, fill: blue)
  txt(u, 220, 62, "碳化硅", size: 8pt, fill: gray)
})
