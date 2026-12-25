// 图 12.3 特定时期内的实际回报（21 个国家：股票与债券）
#import "../cf_common.typ": *

#fig(685, 233, {
  let x0 = 44
  let x1 = 680
  let ytop = 22
  let ybot = 178
  for v in range(-1, 9, step: 1) {
    let y = ym(v, -1, 8, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 11, anchor: "east")
  }
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1)
  let zero = ym(0, -1, 8, ytop, ybot)
  line(x0, zero, x1, zero, color: rgb("#404040"), w: 1.4)
  let groups = (
    ("1950 年以来的全球", 7.1, 3.6),
    ("1970 年以来的全球", 5.7, 5.0),
    ("1990 年以来的全球", 5.0, 5.8),
    ("当前世界", 3.0, -0.5),
  )
  for i in range(4) {
    let (lab, eq, bo) = groups.at(i)
    let cx = 128 + i * 152
    let ye = ym(eq, -1, 8, ytop, ybot)
    rect(cx - 26, calc.min(zero, ye), 26, calc.abs(zero - ye), fill: rgb("#4472c4"), stroke: none)
    tc(cx - 13, ye - 10, str(eq) + "%", size: 11, weight: "bold")
    let yb = ym(bo, -1, 8, ytop, ybot)
    rect(cx + 2, calc.min(zero, yb), 26, calc.abs(zero - yb), fill: rgb("#ed7d31"), stroke: none)
    tc(cx + 15, if bo >= 0 { yb - 10 } else { yb + 12 }, str(bo) + "%", size: 11, weight: "bold")
    tc(cx, 206, lab, size: 11)
  }
  // 图例
  rect(270, 216, 14, 12, fill: rgb("#4472c4"), stroke: none)
  tc(290, 222, "股票", size: 11, anchor: "west")
  rect(390, 216, 14, 12, fill: rgb("#ed7d31"), stroke: none)
  tc(410, 222, "债券", size: 11, anchor: "west")
})
