// 图 13.7 时变磁场穿过闭合导电环（短路匝）产生感应电流 Iind
#import "./_kit.typ": *
#fig(254, 183, 9.5, u => {
  let bc = rgb("#1f4e9c")
  // 椭圆导电环
  let pts = range(0, 50).map(i => {
    let t = i / 50.0 * 2 * calc.pi
    (105 + 30 * calc.cos(t), 92 + 62 * calc.sin(t))
  })
  curve(u, pts, close: true, stroke: 1.4pt + ink)
  // 磁场线（蓝色，四条水平穿过环）
  for y in (62, 92, 122, 150) {
    if y <= 92 or y >= 92 {
      arr(u, (18, y), (78, y), col: bc, t: 1.0pt, scale: 0.4)
      if y > 70 and y < 130 {
        arr(u, (132, y), (192, y), col: bc, t: 1.0pt, scale: 0.4)
      } else {
        arr(u, (78, y), (132, y), col: bc, t: 0.8pt, scale: 0.4)
        arr(u, (132, y), (192, y), col: bc, t: 1.0pt, scale: 0.4)
      }
    }
  }
  // H 标注
  txt(u, 28, 112, "$vec(H)$", size: 10pt)
  // 环上感应电流箭头
  arr(u, (132, 118), (132, 100), col: ink, t: 1.2pt, scale: 0.5)
  txt(u, 140, 110, "$I_\"ind\"$", size: 8pt, anchor: "left")
  // 环标注
  txt(u, 174, 26, "环路导体", size: 8pt, anchor: "left")
  txt(u, 174, 40, "（短路匝）", size: 8pt, anchor: "left")
  arr(u, (170, 46), (140, 58), col: ink, t: 0.5pt, scale: 0.35)
})
