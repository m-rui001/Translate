// 图 4.7 德国政府债券收益率曲线（2022 年 10 月 6 日）
#import "../cf_common.typ": *

#fig(685, 528, {
  let x0 = 48
  let x1 = 665
  let ytop = 78
  let ybot = 428
  tc(355, 22, "德国收益率曲线——2022 年 10 月 6 日", size: 17)
  tc(355, 52, "德国政府债券", size: 13)
  for v in range(0, 4) {
    let y = ym(v, 0, 3, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 12, anchor: "east")
  }
  line(x0, ybot, x1, ybot, color: rgb("#d9d9d9"), w: 0.8)
  let mats = ((0.25, "3M"), (0.5, "6M"), (1, "1Y"), (2, "2Y"), (3, "3Y"), (4, "4Y"), (5, "5Y"), (6, "6Y"), (7, "7Y"), (8, "8Y"), (9, "9Y"), (10, "10Y"), (15, "15Y"), (20, "20Y"), (25, "25Y"), (30, "30Y"))
  for (m, lab) in mats {
    let x = xm(m, 0, 30.5, x0, x1)
    line(x, ybot, x, ybot + 5, color: rgb("#7f7f7f"), w: 1)
    tc(x, ybot + 18, lab, size: 10)
  }
  tc(355, 470, "剩余期限", size: 13)
  // 收益率曲线数据（近似）
  let data = ((0.1, 0.42), (0.15, 0.78), (0.3, 0.62), (0.5, 0.95), (0.75, 1.55), (1, 1.68), (1.5, 1.78), (2, 1.72), (3, 1.73), (4, 1.78), (5, 1.94), (6, 1.9), (7, 1.94), (8, 1.98), (9, 2.04), (10, 2.15), (12, 2.22), (15, 2.32), (20, 2.2), (25, 2.1), (30, 2.09))
  let pts = data.map(((a, b)) => (xm(a, 0, 30.5, x0, x1), -ym(b, 0, 3, ytop, ybot)))
  draw.line(..pts, stroke: (paint: rgb("#2e5b9e"), thickness: 2.4pt))
  // 图例
  line(150, 498, 190, 498, color: rgb("#2e5b9e"), w: 2.4)
  tc(196, 498, "德国（2022-10-06）", size: 11, anchor: "west")
  line(360, 498, 400, 498, color: rgb("#bfbfbf"), w: 1.6, dash: "dotted")
  tc(406, 498, "1 个月前", size: 11, anchor: "west")
  line(470, 498, 510, 498, color: rgb("#a6a6a6"), w: 1.6, dash: "dotted")
  tc(516, 498, "6 个月前", size: 11, anchor: "west")
  tc(680, 520, "Highcharts.com", size: 8, anchor: "east")
})
