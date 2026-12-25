// 图 19.9 食品生产公司在用看涨期权套期保值前后的利润
#import "../cf_common.typ": *

#fig(685, 175, {
  let red = rgb("#c0392b")
  opt(24, 22, 172, 120, "食品公司对冲前利润", ((0, 16.8), (20, -4.2)), color: red)
  oplus(208, 62, color: red, s: 34)
  opt(292, 22, 168, 118, "看涨期权（含权利金）", ((0, 0), (10, 0), (20, 10)), color: red)
  let ominus(x, y) = {
    rect(x, y, 34, 34, fill: red, stroke: none)
    rect(x - 4, y + 10, 42, 14, fill: red, stroke: none)
  }
  ominus(472, 54)
  opt(538, 22, 140, 120, "食品公司对冲后利润", ((0, 16.8), (10, 7.2), (20, 7.2)), color: red)
})
