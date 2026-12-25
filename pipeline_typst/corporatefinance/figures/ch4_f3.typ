// 图 4.3 将一系列现金流可视化（时间轴：初始支出与五年期末现金流）
#import "../cf_common.typ": *

#fig(685, 149, {
  let x0 = 118
  let dx = 95
  let blue = rgb("#4472c4")
  // 顶部年份色块
  for i in range(6) {
    rect(x0 - 18 + i * dx, 2, dx - 2, 36, fill: blue, stroke: none)
  }
  for i in range(5) {
    tc(x0 + i * dx + 30, 20, "Year " + str(i + 1), size: 13, fill: white)
  }
  // 左侧行标签
  tc(2, 58, "日期", size: 14, anchor: "west")
  tc(2, 98, "现金", size: 14, anchor: "west")
  tc(2, 122, "流量", size: 14, anchor: "west")
  // 时间轴
  line(x0 - 28, 96, 668, 96, color: black, w: 1.6, arrow: true)
  for i in range(6) {
    let x = x0 + i * dx
    tc(x + 28, 58, str(2022 + i), size: 14)
    line(x + 28, 74, x + 28, 118, color: black, w: 1.4)
    let cf = if i == 0 { "€-1000" } else { "€30" }
    tc(x + 28, 134, cf, size: 14)
  }
})
