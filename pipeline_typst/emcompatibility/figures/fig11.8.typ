// 图 11.8 圆导线与扁平导体的几何尺寸（D、h、W、l）
#import "./_kit.typ": *
#fig(590, 206, 11.5, u => {
  let bc = rgb("#1f4e9c")
  // ---------- 圆导线 ----------
  let cy = 142.0
  let cx = 42.0
  circ(u, cx, cy, 21, fill: white, stroke: 1.2pt + bc)
  // 圆柱轮廓
  pl(u, ((cx, cy - 21), (cx + 140, 42), (cx + 172, 58), (cx + 30, cy - 28)), stroke: 1.2pt + bc)
  ln(u, (cx, cy + 21), (cx + 140, 98), stroke: 1.2pt + bc)
  // 右端弧
  curve(u, ((cx + 140, 42), (cx + 178, 62), (cx + 146, 100)), stroke: 1.2pt + bc)
  // 尺寸 D
  ln(u, (cx - 30, cy - 21), (cx - 30, cy + 21), stroke: 0.6pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.3))
  ln(u, (cx - 34, cy - 21), (cx, cy - 21), stroke: 0.5pt + ink)
  ln(u, (cx - 34, cy + 21), (cx, cy + 21), stroke: 0.5pt + ink)
  txt(u, cx - 4, cy - 30, "$D$", size: 8pt)
  // 长度 l
  arr(u, (cx + 8, cy + 30), (cx + 152, 112), col: ink, t: 0.5pt, scale: 0.28, both: true)
  txt(u, cx + 70, 106, "$l$", size: 8pt)

  // ---------- 扁平导体 ----------
  let bx = 236.0
  let by = 140.0
  pl(u, ((bx, by), (bx + 190, 60), (bx + 300, 62), (bx + 110, by)), fill: white, stroke: 1.2pt + bc, close: true)
  pl(u, ((bx, by), (bx + 110, by), (bx + 308, 74), (bx + 300, 62)), stroke: 1.2pt + bc)
  ln(u, (bx + 110, by), (bx + 110, by + 13), stroke: 1.2pt + bc)
  ln(u, (bx, by), (bx, by + 13), stroke: 1.2pt + bc)
  ln(u, (bx, by + 13), (bx + 110, by + 13), stroke: 1.2pt + bc)
  ln(u, (bx + 110, by + 13), (bx + 308, 74), stroke: 1.2pt + bc)
  // h / W / l
  ln(u, (bx - 16, by), (bx - 16, by + 13), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, bx - 26, by + 5, "$h$", size: 8pt, anchor: "right")
  arr(u, (bx, by + 30), (bx + 110, by + 30), col: ink, t: 0.5pt, scale: 0.3, both: true)
  ln(u, (bx, by + 14), (bx, by + 34), stroke: 0.4pt + ink)
  ln(u, (bx + 110, by + 14), (bx + 110, by + 34), stroke: 0.4pt + ink)
  txt(u, bx + 55, by + 44, "$W$", size: 8pt)
  arr(u, (bx + 310, 64), (bx + 320, 62), col: ink, t: 0.5pt, scale: 0.3, both: true)
  txt(u, bx + 246, 108, "$l$", size: 8pt)
  arr(u, (bx + 120, by + 16), (bx + 302, 80), col: ink, t: 0.5pt, scale: 0.28, both: true)
})
