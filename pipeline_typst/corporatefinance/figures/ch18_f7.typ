// 图 18.7 Unilever 纳入 Kraft Heinz 后的销售增长与独立情景及市场隐含值对比
#import "../cf_common.typ": *

#fig(685, 386, {
  let x0 = 70
  let x1 = 678
  let ytop = 92
  let ybot = 336
  tc(355, 18, "销售增长", size: 16)
  // 图例
  line(58, 54, 94, 54, color: rgb("#4d81bc"), w: 3.2)
  tc(100, 54, "DCF 独立估值", size: 12, anchor: "west")
  line(236, 54, 272, 54, color: rgb("#c04f4c"), w: 3.2)
  tc(278, 54, "联合利华并入卡夫亨氏后的 DCF", size: 12, anchor: "west")
  line(452, 54, 488, 54, color: rgb("#9bbb59"), w: 2.6, dash: "dotted")
  tc(494, 54, "DCF 市场隐含估值", size: 12, anchor: "west")
  for v in range(-2, 8, step: 1) {
    let y = ym(v, -2, 7, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 10, y, str(v) + "%", size: 12, anchor: "east")
  }
  let years = ("2016", "2017", "2018", "2019", "2020", "2021", "2022", "2023", "2024", "2025")
  for i in range(10) {
    tc(86 + i * 65.5, 352, years.at(i), size: 12)
  }
  // DCF standalone：4% 水平
  line(75, ym(4.0, -2, 7, ytop, ybot), 680, ym(4.0, -2, 7, ytop, ybot), color: rgb("#4d81bc"), w: 3)
  // DCF market implied：2.5% 点线
  dline(((2016, 2.5), (2025, 2.5)), 75, ytop, 680, ybot, 2016, 2025, -2, 7, color: rgb("#9bbb59"), w: 2.6, dash: "dotted")
  // DCF Unilever in KHC：4% → 0%（2021）→ 2%（2022-2025）
  let red = ((2016, 4.0), (2017, 4.0), (2018, 3.0), (2019, 2.0), (2020, 1.0), (2021, 0.0), (2022, 2.0), (2025, 2.0))
  let pts = red.map(((a, b)) => (xm(a, 2016, 2025, 75, 680), -ym(b, -2, 7, ytop, ybot)))
  for i in range(pts.len() - 1) {
    draw.line(pts.at(i), pts.at(i + 1), stroke: (paint: rgb("#c04f4c"), thickness: 3.2pt, dash: "dashed"))
  }
})
