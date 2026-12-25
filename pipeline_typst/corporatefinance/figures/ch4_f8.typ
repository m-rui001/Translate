// 图 4.8 美国政府债券收益率曲线（2022 年 10 月 6 日）
#import "../cf_common.typ": *

#fig(685, 515, {
  let x0 = 54
  let x1 = 665
  let ytop = 78
  let ybot = 425
  tc(355, 22, "美国收益率曲线——2022 年 10 月 6 日", size: 17)
  tc(355, 52, "美国政府债券", size: 13)
  for v in (2.5, 3, 3.5, 4, 4.5) {
    let y = ym(v, 2.5, 4.5, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 12, anchor: "east")
  }
  line(x0, ybot, x1, ybot, color: rgb("#d9d9d9"), w: 0.8)
  let mats = ((1, "1Y"), (2, "2Y"), (3, "3Y"), (5, "5Y"), (7, "7Y"), (10, "10Y"), (15, "15Y"), (20, "20Y"), (25, "25Y"), (30, "30Y"))
  for (m, lab) in mats {
    let x = xm(m, 0, 30.5, x0, x1)
    line(x, ybot, x, ybot + 5, color: rgb("#7f7f7f"), w: 1)
    tc(x, ybot + 18, lab, size: 10)
  }
  tc(355, 468, "剩余期限", size: 13)
  let data = ((0.1, 2.82), (0.5, 3.95), (1, 4.08), (1.5, 4.18), (2, 4.2), (3, 4.25), (5, 4.1), (7, 3.95), (10, 3.82), (12, 3.9), (15, 3.98), (20, 4.08), (25, 3.92), (30, 3.78))
  let pts = data.map(((a, b)) => (xm(a, 0, 30.5, x0, x1), -ym(b, 2.5, 4.5, ytop, ybot)))
  draw.line(..pts, stroke: (paint: rgb("#2e5b9e"), thickness: 2.4pt))
  line(150, 494, 190, 494, color: rgb("#2e5b9e"), w: 2.4)
  tc(196, 494, "美国（2022-10-06）", size: 11, anchor: "west")
  line(380, 494, 420, 494, color: rgb("#bfbfbf"), w: 1.6, dash: "dotted")
  tc(426, 494, "1 个月前", size: 11, anchor: "west")
  line(490, 494, 530, 494, color: rgb("#a6a6a6"), w: 1.6, dash: "dotted")
  tc(536, 494, "6 个月前", size: 11, anchor: "west")
  tc(680, 508, "Highcharts.com", size: 8, anchor: "east")
})
