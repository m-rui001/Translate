// 图 1.2 行星边界（改编自 Stockholm Resilience Centre，Persson et al. 2022 / Steffen et al. 2015）
#import "../cf_common.typ": *

#fig(685, 689, {
  let cx = 342
  let cy = 336
  let R = 104
  // 扇区：起始角、结束角、外半径、颜色
  let wedges = (
    (236, 268, 150, rgb("#f4a261")),   // 气候变化（橙）
    (270, 292, 190, rgb("#e07b39")),   // 淡水变化（绿/蓝水）
    (300, 330, 170, rgb("#d9d9d9")),   // 臭氧层
    (332, 356, 200, rgb("#d9d9d9")),   // 气溶胶
    (0, 30, 215, rgb("#e07b39")),      // 海洋酸化
    (32, 58, 230, rgb("#e76f51")),     // 生物地球化学流 N
    (60, 86, 230, rgb("#e76f51")),     // 生物地球化学流 P
    (90, 140, 240, rgb("#e63946")),    // 新实体
    (150, 185, 235, rgb("#f4a261")),   // 土地系统变化
    (196, 228, 200, rgb("#e63946")),   // 生物圈完整性
  )
  for (a0, a1, r1, col) in wedges {
    let n = 10
    let pts = ()
    for i in range(0, n + 1) {
      let a = (a0 + (a1 - a0) * i / n) * 1deg
      pts.push((cx + R * calc.cos(a), cy + R * calc.sin(a)))
    }
    let a1r = a1 * 1deg
    let a0r = a0 * 1deg
    // 外圆弧
    for i in range(0, n + 1) {
      let a = (a1 + (a0 - a1) * i / n) * 1deg
      pts.push((cx + r1 * calc.cos(a), cy + r1 * calc.sin(a)))
    }
    poly(pts, fill: col, stroke: 0.8, color: white, close: true)
  }
  // 地球本体与安全运行空间
  circ(cx, cy, R, fill: rgb("#3f9b4f"), stroke: 1.6, color: rgb("#1f5f2a"))
  // 地球陆地的简化色块
  ell(cx - 30, cy - 30, 34, 24, fill: rgb("#2e7d32"), stroke: none)
  ell(cx + 34, cy - 18, 26, 32, fill: rgb("#2e7d32"), stroke: none)
  ell(cx - 12, cy + 32, 32, 22, fill: rgb("#2e7d32"), stroke: none)
  ell(cx + 28, cy + 26, 22, 16, fill: rgb("#2e7d32"), stroke: none)
  tc(cx, cy - 62, "安全运行空间", size: 11, fill: white, italic: true)
  // 虚线边界
  let dashpts = ()
  for i in range(72) {
    let a = i * 5deg
    dashpts.push((cx + (R + 4) * calc.cos(a), cy + (R + 4) * calc.sin(a)))
  }
  poly(dashpts, stroke: 1.4, color: rgb("#1f4e5f"), close: true)
  // 风险增加方向箭头
  line(335, 6, 335, 40, color: rgb("#404040"), w: 3.4, arrow: true, mark-size: 0.9)
  draw.content((316, -66), text(size: 11pt, rotate(-90deg, reflow: true)[风险增加]), anchor: "center")
  // 标签
  let labels = (
    ("气候变化", 128, 34, 11),
    ("淡水变化", 566, 42, 11),
    ("淡水利用", 552, 86, 10),
    ("（蓝水）", 552, 100, 10),
    ("绿", 452, 80, 10),
    ("水", 452, 94, 10),
    ("平流层臭氧", 678, 152, 11),
    ("损耗", 678, 168, 11),
    ("大气", 678, 232, 11),
    ("气溶胶", 678, 248, 11),
    ("负荷", 678, 264, 11),
    ("（尚未量化）", 678, 282, 10),
    ("海洋", 470, 448, 11),
    ("酸化", 470, 464, 11),
    ("生物地球化学", 270, 610, 11),
    ("流量", 270, 626, 11),
    ("P", 276, 482, 12),
    ("N", 368, 484, 12),
    ("新实体", 108, 488, 11),
    ("土地系统", 48, 334, 11),
    ("变化", 48, 350, 11),
    ("生物圈", 40, 206, 11),
    ("完整性", 40, 222, 11),
    ("E/MSY", 126, 190, 11),
    ("BII", 84, 266, 11),
    ("（尚未量化）", 100, 280, 10),
  )
  for (s, x, y, sz) in labels {
    tc(x, y, s, size: sz, anchor: if x < 120 { "west" } else if x > 580 { "east" } else { "center" }, fill: rgb("#1f3864"))
  }
})
