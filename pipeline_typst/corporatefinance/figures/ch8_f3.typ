// 图 8.3 德国政府债券收益率曲线（2022 年 11 月）
#import "../cf_common.typ": *

#fig(685, 465, {
  let x0 = 48
  let x1 = 665
  let ytop = 78
  let ybot = 380
  tc(355, 22, "德国收益率曲线——2022 年 11 月 16 日", size: 17)
  tc(355, 52, "德国政府债券", size: 13)
  for v in range(0, 5, step: 1) {
    let y = ym(v, 0, 4.5, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 12, anchor: "east")
  }
  let mats = ((0.25, "3M"), (0.5, "6M"), (1, "1Y"), (2, "2Y"), (3, "3Y"), (5, "5Y"), (7, "7Y"), (10, "10Y"), (15, "15Y"), (20, "20Y"), (25, "25Y"), (30, "30Y"))
  for (m, lab) in mats {
    let x = xm(m, 0, 30.5, x0, x1)
    line(x, ybot, x, ybot + 5, color: rgb("#7f7f7f"), w: 1)
    tc(x, ybot + 18, lab, size: 10)
  }
  tc(355, 422, "剩余期限", size: 13)
  let data = ((0.1, 1.8), (0.25, 1.95), (0.5, 2.1), (1, 2.35), (2, 2.15), (3, 1.98), (5, 1.88), (7, 2.0), (10, 2.18), (15, 2.28), (20, 2.15), (25, 2.05), (30, 2.02))
  let pts = data.map(((a, b)) => (xm(a, 0, 30.5, x0, x1), -ym(b, 0, 4.5, ytop, ybot)))
  draw.line(..pts, stroke: (paint: rgb("#2e5b9e"), thickness: 2.4pt))
  line(150, 444, 190, 444, color: rgb("#2e5b9e"), w: 2.4)
  tc(196, 444, "德国（2022-11-16）", size: 11, anchor: "west")
  tc(680, 458, "Highcharts.com", size: 8, anchor: "east")
})
