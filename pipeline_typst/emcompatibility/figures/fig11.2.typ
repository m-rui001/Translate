// 图 11.2 电流环的磁场/电场随距离的变化（近场与远场）
#import "./_kit.typ": *
#fig(276, 291, 10.0, u => {
  let blue = rgb("#1f4e9c")
  // 顶部圆环
  let cx = 72.0
  let cy = 68.0
  circ(u, cx, cy, 46, stroke: 1.4pt + blue)
  circ(u, cx, cy, 3.2, fill: blue)
  // 距离箭头 d [m]
  ln(u, (cx + 4, cy), (170, cy), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  arr(u, (152, cy), (170, cy), col: gray, t: 0.6pt, scale: 0.35)
  txt(u, 192, cy, "$d$ [m]", size: 8pt)
  // 竖直虚线到波形起点
  ln(u, (cx, cy + 4), (cx, 128), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  ln(u, (cx + 16, cy + 4), (cx + 16, 128), stroke: 0.6pt + gray, dash: (4pt, 3pt))

  // 磁场 |H| [A/m]
  let hy = 208.0
  arr(u, (46, hy), (200, hy), t: 0.6pt)
  arr(u, (46, hy), (46, 128), t: 0.6pt)
  txt(u, 44, 148, "$|H|$ [A/m]", size: 7pt, anchor: "right")
  // |H|：近场线性上升至拐点，远场 1/d 衰减
  curve(u, ((48, hy), (70, 184), (92, 164), (112, 146), (132, 135), (144, 132), (160, 150), (180, 172), (204, 192)), stroke: 1.2pt + blue)
  txt(u, 214, hy, "$d$ [m]", size: 7pt, anchor: "left")

  // 电场 |E| [V/m]
  let ey = 280.0
  arr(u, (46, ey), (200, ey), t: 0.6pt)
  arr(u, (46, ey), (46, 224), t: 0.6pt)
  txt(u, 44, 242, "$|E|$ [V/m]", size: 7pt, anchor: "right")
  // |E|：近场近似为 0，拐点后陡降
  curve(u, ((48, ey), (110, ey), (132, ey), (144, 228), (160, 246), (180, 264), (204, 274)), stroke: 1.2pt + blue)
  txt(u, 214, ey, "$d$ [m]", size: 7pt, anchor: "left")
})
