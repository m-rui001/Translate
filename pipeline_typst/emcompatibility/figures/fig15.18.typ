// 图 15.18 EFT 单脉冲（5ns 上升、50ns 持续）归一化电压波形
#import "./_kit.typ": *
#fig(300, 214, 10.5, u => {
  let bc = rgb("#1f4e9c")
  let ox = 70.0
  let oy = 176.0
  let x1 = 286.0
  let y1 = 20.0
  arr(u, (ox, oy), (x1, oy), t: 1.2pt)
  arr(u, (ox, oy), (ox, y1), t: 1.2pt)
  txt(u, ox + 20, 14, "归一化电压", size: 7pt, anchor: "left")
  txt(u, x1 - 4, oy + 14, "$t$", size: 8pt, anchor: "right")
  // 参考电平
  ln(u, (ox, 62), (100, 62), stroke: 0.7pt + ink)
  ln(u, (ox, 124), (130, 124), stroke: 0.7pt + ink)
  ln(u, (ox, 158), (80, 158), stroke: 0.7pt + ink)
  // 波形：5ns 上升，50ns 半宽，衰减
  let pts = ((ox + 8, oy), (ox + 18, oy - 18), (ox + 30, oy - 90), (ox + 40, oy - 146), (ox + 44, y1 + 16), (ox + 52, y1 + 18), (ox + 66, y1 + 42), (ox + 84, y1 + 78), (ox + 110, y1 + 108), (ox + 150, y1 + 130), (ox + 200, oy - 12), (x1 - 4, oy - 4))
  curve(u, pts, stroke: 1.5pt + bc)
  // 时间标注
  for (x, y0_, y1_) in ((96, 150, 190), (122, 118, 176), (150, 100, 176), (186, 140, 176)) {
    ln(u, (x, y0_), (x, y1_), stroke: 0.5pt + ink)
  }
  ln(u, (70, 190), (96, 190), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 120, 196, "5纳秒±30%", size: 6pt)
  ln(u, (96, 168), (186, 168), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 140, 160, "50纳秒±30%", size: 6pt)
  ln(u, (150, 118), (150, 176), stroke: 0.5pt + ink)
  ln(u, (186, 140), (186, 176), stroke: 0.5pt + ink)
})
