// 图 G.1 铁磁材料 B-H 磁滞回线（剩磁、矫顽力 H_c、初始磁化斜率 μ_ri μ0、饱和斜率 μ_rm μ0）
#import "./_kit.typ": *
#fig(356, 362, 10.5, u => {
  let bc = rgb("#1f4e9c")
  let dk = rgb("#222222")
  let ox = 178.0
  let oy = 178.0
  // 坐标轴
  arr(u, (ox - 130, oy), (ox + 132, oy), t: 1.0pt)
  arr(u, (ox, oy + 136), (ox, oy - 162), t: 1.0pt)
  txt(u, ox + 14, oy - 166, "$B$ [T]", size: 8pt)
  txt(u, ox + 124, oy - 14, "$H$ [A/m]", size: 8pt)
  // 初始磁化曲线：从原点到右上饱和点
  let init = range(0, 24).map(i => {
    let t = i / 23.0
    (ox + t * 70, oy - 118 * (1 - calc.exp(-3.2 * t)) / (1 - calc.exp(-3.2)))
  })
  curve(u, init, stroke: 1.2pt + dk)
  // B = μ0 H 直线
  ln(u, (ox - 110, oy + 22), (ox + 110, oy - 22), stroke: 0.8pt + gray, dash: (4pt, 3pt))
  txt(u, ox + 120, oy + 20, "$B = mu_0 H$", size: 7pt)
  // 第二条斜率 μ_rm μ0（从原点到饱和点附近）
  ln(u, (ox, oy), (ox + 150, oy - 136), stroke: 0.9pt + bc, dash: (4pt, 2pt))
  txt(u, ox + 120, oy - 168, "坡度$=mu_rm mu_0$", size: 7pt, fill: bc)
  // 初始斜率 μ_ri μ0
  ln(u, (ox, oy), (ox + 118, oy - 48), stroke: 0.9pt + bc, dash: (4pt, 2pt))
  txt(u, ox + 98, oy - 62, "坡度$=mu_ri mu_0$", size: 7pt, fill: bc)
  // 磁滞回线（闭合曲线：左侧上升支、右侧下降支、饱和端）
  let left = ((ox - 96, 342), (ox - 88, 300), (ox - 74, 240), (ox - 48, 170), (ox - 24, 110), (ox - 8, 62), (ox + 12, 32), (ox + 46, 14), (ox + 84, 10))
  let right = ((ox + 132, 44), (ox + 108, 54), (ox + 80, 70), (ox + 52, 100), (ox + 28, 156), (ox + 12, 222), (ox - 4, 290), (ox - 36, 340), (ox - 84, 348))
  curve(u, left, stroke: 1.1pt + dk, dash: (5pt, 3pt))
  curve(u, right, stroke: 1.1pt + dk, dash: (5pt, 3pt))
  // 饱和端连接（虚线小段）
  ln(u, (ox + 84, 10), (ox + 132, 44), stroke: 0.7pt + dk, dash: (3pt, 2pt))
  // 原点蓝点、工作点蓝点
  circ(u, ox, oy, 4.0, fill: bc)
  circ(u, ox + 52, oy - 88, 3.6, fill: bc)
  // 矫顽力 H_c 标注与箭头
  txt(u, ox - 52, oy + 118, "$H_c$", size: 7.5pt)
  arr(u, (ox - 46, oy + 88), (ox - 32, oy + 48), col: ink, t: 0.5pt, scale: 0.28)
  txt(u, ox + 48, oy + 118, "$H_c$", size: 7.5pt)
  arr(u, (ox + 40, oy + 90), (ox + 26, oy + 58), col: ink, t: 0.5pt, scale: 0.28)
  // 回线方向小箭头
  arr(u, (ox - 34, oy + 102), (ox - 26, oy + 76), col: gray, t: 0.6pt, scale: 0.25)
  arr(u, (ox - 34, oy - 102), (ox - 26, oy - 76), col: gray, t: 0.6pt, scale: 0.25)
  arr(u, (ox + 18, oy + 96), (ox + 28, oy + 68), col: gray, t: 0.6pt, scale: 0.25)
  arr(u, (ox + 18, oy - 96), (ox + 28, oy - 68), col: gray, t: 0.6pt, scale: 0.25)
})
