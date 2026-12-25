// 图 4.5 永续现金流的可视化（时间轴向右无限延续）
#import "../cf_common.typ": *

#fig(685, 159, {
  let x0 = 118
  let dx = 95
  let blue = rgb("#4472c4")
  // 顶部年份色块（第 6 个为空白延续块）
  for i in range(7) {
    rect(x0 - 18 + i * dx, 2, dx - 2, 36, fill: blue, stroke: none)
  }
  for i in range(5) {
    tc(x0 + i * dx + 30, 20, "Year " + str(i + 1), size: 13, fill: white)
  }
  tc(x0 + 5 * dx + 30, 20, "…", size: 15, fill: white)
  tc(2, 58, "日期", size: 14, anchor: "west")
  tc(2, 98, "现金", size: 14, anchor: "west")
  tc(2, 122, "流量", size: 14, anchor: "west")
  line(x0 - 28, 96, 680, 96, color: black, w: 1.6, arrow: true)
  for i in range(6) {
    let x = x0 + i * dx
    tc(x + 28, 58, str(2022 + i), size: 14)
    line(x + 28, 72, x + 28, 118, color: black, w: 1.4)
    tc(x + 28, 134, if i == 0 { "€-1000" } else { "€30" }, size: 14)
  }
})
