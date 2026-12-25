// 图 8.6 不同评级的十年期收益率曲线（2022 年 11 月）
#import "../cf_common.typ": *

#fig(685, 386, {
  let x0 = 56
  let x1 = 660
  let ytop = 42
  let ybot = 320
  tc(356, 18, "按评级划分的 10 年期政府债券收益率曲线（2022 年 11 月）", size: 13)
  for v in range(0, 13, step: 2) {
    let y = ym(v, 0, 12, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.7)
    tc(x0 - 8, y, str(v) + "%", size: 10, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: rgb("#7f7f7f"), w: 1)
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1)
  let mats = ((0.08, "1M"), (0.5, "6M"), (1, "1Y"), (2, "2Y"), (3, "3Y"), (5, "5Y"), (7, "7Y"), (10, "10Y"), (20, "20Y"), (30, "30Y"))
  for (m, lab) in mats {
    let x = xm(m, 0, 30.5, x0, x1)
    line(x, ybot, x, ybot + 4, color: rgb("#7f7f7f"), w: 0.8)
    tc(x, ybot + 16, lab, size: 9.5)
  }
  let xs = (0.08, 0.5, 1, 2, 3, 5, 7, 10, 20, 30)
  let curves = (
    ("AAA", rgb("#1f3864"), (2.2, 2.6, 2.9, 3.0, 3.0, 3.0, 3.0, 3.1, 3.2, 3.2)),
    ("AA", rgb("#2e75b6"), (2.4, 2.8, 3.1, 3.2, 3.3, 3.3, 3.3, 3.4, 3.5, 3.5)),
    ("A", rgb("#4472c4"), (2.7, 3.1, 3.4, 3.5, 3.6, 3.6, 3.7, 3.8, 3.9, 4.0)),
    ("BBB", rgb("#70ad47"), (3.1, 3.5, 3.9, 4.1, 4.2, 4.3, 4.3, 4.4, 4.5, 4.7)),
    ("BB", rgb("#ed7d31"), (3.8, 4.3, 4.7, 5.0, 5.2, 5.4, 5.5, 5.6, 5.8, 6.0)),
    ("B", rgb("#c00000"), (5.0, 5.6, 6.0, 6.4, 6.6, 6.8, 7.0, 7.2, 7.5, 7.8)),
  )
  for (name, col, vals) in curves {
    let pts = ()
    for i in range(xs.len()) {
      pts.push((xm(xs.at(i), 0, 30.5, x0, x1), -ym(vals.at(i), 0, 12, ytop, ybot)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 2.2pt))
    tc(x1 + 6, ym(vals.at(9), 0, 12, ytop, ybot), name, size: 10, anchor: "west", fill: col)
  }
})
