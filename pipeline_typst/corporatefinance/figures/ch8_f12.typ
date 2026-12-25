// 图 8.12 绿色债券发行，2007—2021 年（每年发行市值，十亿美元）
#import "../cf_common.typ": *

#fig(685, 498, {
  let x0 = 72
  let x1 = 660
  let ytop = 40
  let ybot = 420
  tc(360, 18, "每年发行市值（十亿美元）", size: 15, weight: "bold")
  for v in range(0, 601, step: 100) {
    let y = ym(v, 0, 600, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v), size: 12, anchor: "east")
  }
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1)
  tc(22, 230, "金额（十亿美元）", size: 12, anchor: "west")
  let vals = (1, 2, 5, 2, 4, 3, 15, 37, 47, 80, 110, 170, 260, 300, 520)
  for i in range(vals.len()) {
    let cx = x0 + 18 + i * 39
    let yv = ym(vals.at(i), 0, 600, ytop, ybot)
    rect(cx - 14, yv, 28, ybot - yv, fill: rgb("#4472c4"), stroke: none)
    tc(cx, ybot + 18, str(2007 + i), size: 11)
  }
  tc(640, 480, "年份", size: 12)
})
