// 图 12.11 证券市场线（Beta 与预期收益率）
#import "../cf_common.typ": *

#fig(685, 364, {
  let x0 = 68
  let x1 = 660
  let ytop = 28
  let ybot = 320
  for v in (0, 5, 10, 15) {
    let y = ym(v, 0, 15, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#ececec"), w: 0.8)
    tc(x0 - 8, y, str(v) + ".0%", size: 11, anchor: "east")
  }
  for v in (0, 0.5, 1, 1.5, 2) {
    let x = xm(v, 0, 2, x0, x1)
    line(x, ytop, x, ybot, color: rgb("#ececec"), w: 0.8)
    tc(x, ybot + 16, str(v * 1.0), size: 11)
  }
  line(x0, ytop, x0, ybot, color: rgb("#7f7f7f"), w: 1)
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1)
  tc(28, 180, "期望收益率", size: 12, anchor: "west")
  tc(365, 352, "贝塔", size: 13)
  // 证券市场线
  line(x0, ym(1.1, 0, 15, ytop, ybot), xm(1.85, 0, 2, x0, x1), ym(15.5, 0, 15, ytop, ybot), color: rgb("#1f1f1f"), w: 2)
  // 市场组合参考线
  line(xm(1, 0, 2, x0, x1), ytop, xm(1, 0, 2, x0, x1), ybot, color: rgb("#bfbfbf"), w: 1)
  line(x0, ym(9.3, 0, 15, ytop, ybot), xm(1, 0, 2, x0, x1), ym(9.3, 0, 15, ytop, ybot), color: rgb("#bfbfbf"), w: 1)
  let stocks = (
    ("Volkswagen", 0.42, 4.6, 0, 16), ("Danone", 0.43, 4.2, 0, 30),
    ("Walmart", 0.62, 5.2, 20, 0), ("Ahoki Delhaize", 0.74, 6.2, 20, 0),
    ("Allianz", 0.88, 7.8, 20, 0), ("Adidas", 0.93, 8.5, 22, -4),
    ("L'Oreal", 0.98, 9.1, 22, -14), ("Snapchat", 1.21, 10.8, -10, -18),
    ("Google", 1.43, 13.1, 20, -4), ("Microsoft", 1.63, 14.0, 20, -4),
  )
  for (name, beta, ret, dx, dy) in stocks {
    let x = xm(beta, 0, 2, x0, x1)
    let y = ym(ret, 0, 15, ytop, ybot)
    circ(x, y, 5.5, fill: rgb("#ed7d31"), stroke: 1, color: rgb("#1f1f1f"))
    tc(x + dx, y + dy, name, size: 9.5, anchor: if dx < 0 { "east" } else { "west" })
  }
  let mx = xm(1, 0, 2, x0, x1)
  let my = ym(9.3, 0, 15, ytop, ybot)
  circ(mx, my + 12, 5.5, fill: rgb("#ed7d31"), stroke: 1, color: rgb("#1f1f1f"))
  tc(mx - 10, 100, "市场组合", size: 10, weight: "bold", anchor: "east")
  line(mx - 10, 108, mx, my + 4, color: black, w: 1)
  tc(512, 32, "证券市场", size: 10, weight: "bold")
  tc(512, 46, "Line", size: 10, weight: "bold")
  line(525, 56, 525, 96, color: black, w: 1)
})
