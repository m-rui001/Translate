// 图 C.1 三维向量 A 在直角坐标系中的分量 Ax、Ay、Az 及单位矢量 ax、ay、az
#import "./_kit.typ": *
#fig(252, 268, 8.5, u => {
  let bc = rgb("#1f4e9c")
  let ox = 92.0
  let oy = 160.0
  // 坐标轴：z 竖直向上，x 左下，y 右下
  arr(u, (ox, oy), (ox, oy - 96), t: 1.0pt)
  arr(u, (ox, oy), (ox - 60, oy + 34), t: 1.0pt)
  arr(u, (ox, oy), (ox + 86, oy + 34), t: 1.0pt)
  txt(u, ox - 8, oy - 94, "$z$", size: 8pt)
  txt(u, ox - 62, oy + 44, "$x$", size: 8pt)
  txt(u, ox + 92, oy + 34, "$y$", size: 8pt)
  // 单位矢量小箭头
  arr(u, (ox, oy), (ox, oy - 24), t: 0.9pt, scale: 0.28)
  txt(u, ox - 16, oy - 20, "$arrow(a)_z$", size: 7pt)
  arr(u, (ox, oy), (ox - 22, oy + 12), t: 0.9pt, scale: 0.28)
  txt(u, ox - 30, oy + 14, "$arrow(a)_x$", size: 7pt)
  arr(u, (ox, oy), (ox + 28, oy + 11), t: 0.9pt, scale: 0.28)
  txt(u, ox + 30, oy - 8, "$arrow(a)_y$", size: 7pt)
  // 向量 A 的端点 P = (Ax, Ay, Az)
  let P = (ox + 24, oy - 74)
  let Q = (ox + 36, oy + 4) // 投影到 xy 平面
  // Ax 分量沿 x 轴
  let Axp = (ox - 34, oy + 19)
  arr(u, (ox, oy), Axp, t: 1.1pt)
  arr(u, (ox, oy), (Q), t: 0.0pt)
  txt(u, Axp.at(0) - 12, Axp.at(1) - 16, "$arrow(A)_x$", size: 7.5pt)
  // Ay 分量
  let Ayp = (ox + 40, oy + 16)
  arr(u, (ox, oy), Ayp, t: 1.1pt)
  txt(u, Ayp.at(0) + 4, Ayp.at(1) + 14, "$arrow(A)_y$", size: 7.5pt)
  // Az 分量
  let Azp = (ox, oy - 52)
  arr(u, (ox, oy), Azp, t: 1.1pt)
  txt(u, ox + 8, oy - 64, "$arrow(A)_z$", size: 7.5pt)
  // 投影虚线（Ax 到 Ay 所在平面点，然后到 P）
  ln(u, Axp, (Axp.at(0) + 52, Axp.at(1) + 26), stroke: 0.8pt + ink, dash: (4pt, 3pt))
  ln(u, (Axp.at(0) + 52, Axp.at(1) + 26), Ayp, stroke: 0.8pt + ink, dash: (4pt, 3pt))
  ln(u, (Axp.at(0) + 52, Axp.at(1) + 26), P, stroke: 0.8pt + ink, dash: (4pt, 3pt))
  // 向量 A
  arr(u, (ox, oy), P, col: bc, t: 1.4pt, scale: 0.42)
  txt(u, P.at(0) + 4, P.at(1) - 6, "$arrow(A)$", size: 8pt, fill: bc)
})
