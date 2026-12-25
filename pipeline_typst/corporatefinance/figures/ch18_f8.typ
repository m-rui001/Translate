// 图 18.8 Unilever 纳入 Kraft Heinz 后的利润率与独立情景及市场隐含值对比
#import "../cf_common.typ": *

#fig(685, 388, {
  // 标题与图例
  tc(342, 18, "EBIT 利润率", size: 14)
  line(38, 48, 78, 48, color: rgb("#4d81bc"), w: 3)
  tc(84, 48, "DCF 独立估值", size: 12, anchor: "west")
  line(224, 48, 264, 48, color: rgb("#c04f4c"), w: 3)
  tc(270, 48, "联合利华并入卡夫亨氏后的 DCF", size: 12, anchor: "west")
  line(456, 48, 496, 48, color: rgb("#9bbb59"), w: 2.4, dash: "dotted")
  tc(502, 48, "DCF 市场隐含估值", size: 12, anchor: "west")

  // 水平网格线与纵轴刻度（0%–30%）
  let gy(pct) = ym(pct, 0, 30, 92, 358)
  for pct in (0, 5, 10, 15, 20, 25, 30) {
    line(74, gy(pct), 680, gy(pct), color: rgb("#d9d9d9"), w: 0.8)
    tc(68, gy(pct), str(pct) + "%", size: 12, anchor: "east")
  }

  // 横轴年份
  let years = ("2016", "2017", "2018", "2019", "2020", "2021", "2022", "2023", "2024", "2025")
  let xs = (86, 151, 218, 284, 350, 415, 478, 543, 610, 668)
  for i in range(years.len()) {
    tc(xs.at(i), 374, years.at(i), size: 12)
  }

  // DCF standalone：蓝实线（15% 左右缓慢升至 16%）
  let blue = ((2016, 15.0), (2018, 15.5), (2020, 15.8), (2025, 16.0))
  dline(blue, 74, 92, 680, 358, 2016, 2025, 0, 30, color: rgb("#4d81bc"), w: 2.4)

  // DCF Unilever in KHC：红虚线（2021 年见顶 24% 后回落至 18%）
  let red = ((2016, 15.0), (2017, 16.5), (2018, 18.0), (2019, 20.0), (2020, 22.0), (2021, 24.0), (2022, 18.0), (2025, 18.0))
  let redpts = red.map(((a, b)) => (xm(a, 2016, 2025, 75, 680), -gy(b)))
  for i in range(redpts.len() - 1) {
    draw.line(redpts.at(i), redpts.at(i + 1), stroke: (paint: rgb("#c04f4c"), thickness: 2.4pt, dash: "dashed"))
  }

  // DCF market implied：绿点线（约 14% 水平）
  dline(((2016, 14.0), (2025, 14.0)), 74, 92, 680, 358, 2016, 2025, 0, 30, color: rgb("#9bbb59"), w: 2.2, dash: "dotted")
})
