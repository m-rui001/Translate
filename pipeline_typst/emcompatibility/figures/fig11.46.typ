// 图 11.46 瞬态脉冲、钳位型与撬棒型保护器件的响应波形对比
#import "./_kit.typ": *
#fig(450, 283, 11.0, u => {
  let ox = 62.0
  let oy = 252.0
  arr(u, (ox, oy), (412, oy), t: 1.0pt)
  arr(u, (ox, oy), (ox, 30), t: 1.0pt)
  txt(u, 10, 22, "电压/V", size: 9pt, anchor: "left")
  txt(u, 228, 276, "时间/秒", size: 9pt)
  // 瞬态脉冲（蓝色）
  curve(u, ((ox, oy), (ox + 40, oy - 118), (ox + 62, oy - 160), (ox + 82, oy - 180), (ox + 112, oy - 150), (ox + 152, oy - 112), (ox + 192, oy - 80), (ox + 208, oy - 72), (ox + 236, oy - 40), (ox + 272, oy - 20), (ox + 316, oy - 6), (ox + 350, oy), (ox + 372, oy)), stroke: 1.6pt + rgb("#1f4e9c"))
  // 钳位器件（灰色）
  curve(u, ((ox, oy), (ox + 40, oy - 112), (ox + 66, oy - 120), (ox + 96, oy - 114), (ox + 140, oy - 108), (ox + 200, oy - 98), (ox + 216, oy - 88), (ox + 252, oy - 60), (ox + 292, oy - 34), (ox + 340, oy - 14), (ox + 372, oy)), stroke: 1.4pt + rgb("#8a8a8a"))
  // 撬棒器件（橙色）：上升、拉低、保持低电压至末端
  curve(u, ((ox, oy), (ox + 40, oy - 112), (ox + 48, oy - 118), (ox + 54, oy - 70), (ox + 58, oy - 20), (ox + 64, oy - 14), (ox + 200, oy - 12), (ox + 280, oy - 6), (ox + 340, oy - 2), (ox + 372, oy)), stroke: 1.4pt + orange)
  // 标注
  txt(u, 84, 52, "瞬态脉冲", size: 8pt, fill: rgb("#1f4e9c"), anchor: "left")
  txt(u, 92, 120, "夹紧装置", size: 8pt, fill: rgb("#8a8a8a"), anchor: "left")
  txt(u, 132, 194, "撬棍装置", size: 8pt, fill: orange, anchor: "left")
})
