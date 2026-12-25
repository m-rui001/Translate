// 图 19.27 作为期权组合的概念性 IV 资产负债表（EV/FV/SV 与 IV 的债券+期权分解）
#import "../cf_common.typ": *

#fig(685, 343, {
  let row(x, y, w, h, fill, border) = rect(x, y, w, h, fill: fill, stroke: border, color: fill)
  // 四个横带：EV（绿）、FV（蓝）、SV（红）、IV（黑）
  let bands = (
    (2, rgb("#00b050"), "EV", "E 债券", "+ 对 E 的看涨期权", "- 对 E 的看跌期权",
     ("示例：", "+：已实现的自然资本改善", "-：造成的自然资本破坏", "尚待实现的排放节约", "活动造成的生物多样性损害")),
    (96, rgb("#4472c4"), "FV", "F 债券", "+ 对 F 的看涨期权", "- 对 F 的看跌期权",
     ("示例：", "一切照旧的现金流", "现有 / 新项目或产品带来的潜在增量现金流", "现有 / 新项目或产品带来的潜在现金流减少")),
    (190, rgb("#d92020"), "SV", "S 债券", "+ 对 S 的看涨期权", "- 对 S 的看跌期权",
     ("示例：", "+：已实现的健康改善", "-：造成的健康损害减少", "尚待发生的健康损害减少（例如安全投入节约所致）", "尚待实现的健康改善")),
    (274, rgb("#1f1f1f"), "IV", "I 债券", "+ 对 I 的看涨期权", "- 对 I 的看跌期权", ()),
  )
  for i in range(4) {
    let (y, col, l1, l2, l3, l4, lines) = bands.at(i)
    let h = if i < 3 { 80 } else { 24 }
    rect(2, y, 681, h, fill: col.transparentize(if i == 3 { 0% } else { 82% }), stroke: none)
    rect(2, y, 681, 24, fill: col, stroke: none)
    tc(76, y + 12, l1 + " =", size: 14, fill: white, weight: "bold")
    tc(318, y + 12, l2, size: 14, fill: white, weight: "bold")
    tc(452, y + 12, l3, size: 14, fill: white, weight: "bold")
    tc(590, y + 12, l4, size: 14, fill: white, weight: "bold")
    if i < 3 {
      let xs = (4, 148, 370, 516, 640)
      for j in range(lines.len()) {
        let s = lines.at(j)
        let colx = if j == 0 { 4 } else if j == 1 or j == 2 { 150 } else if j == 3 { 372 } else { 516 }
        if j == 0 {
          tc(70, y + 48, s, size: 11)
        }
      }
      // 手工放置各示例文字
      if i == 0 {
        tb(158, y + 30, 196, "+：已实现的自然资本改善\n-：造成的自然资本破坏", size: 10, anchor: "north", al: left, lh: 0.5em)
        tb(374, y + 42, 130, "尚待实现的排放节约", size: 10, anchor: "north", al: left, lh: 0.5em)
        tb(522, y + 42, 156, "活动造成的生物多样性损害", size: 10, anchor: "north", al: left, lh: 0.5em)
      } else if i == 1 {
        tc(160, y + 56, "一切照旧的现金流", size: 10, anchor: "west")
        tb(374, y + 40, 130, "现有 / 新项目或产品带来的潜在增量现金流", size: 10, anchor: "north", al: left, lh: 0.5em)
        tb(522, y + 40, 156, "现有 / 新项目或产品带来的潜在现金流减少", size: 10, anchor: "north", al: left, lh: 0.5em)
      } else {
        tb(156, y + 32, 206, "+：已实现的健康改善\n-：造成的健康损害减少", size: 10, anchor: "north", al: left, lh: 0.5em)
        tb(374, y + 44, 134, "尚待发生的健康损害减少（例如安全投入节约所致）", size: 10, anchor: "north", al: left, lh: 0.5em)
        tb(522, y + 44, 156, "尚待实现的健康改善", size: 10, anchor: "north", al: left, lh: 0.5em)
      }
    }
    // 行间的加号/等号
    if i == 0 { tc(342, 90, "+", size: 15, weight: "bold") }
    if i == 1 { tc(342, 184, "+", size: 15, weight: "bold") }
    if i == 2 { tc(342, 268, "=", size: 15, weight: "bold") }
  }
})
