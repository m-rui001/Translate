// 图 19.8 农民利用看跌期权套期保值前后的利润
#import "../cf_common.typ": *

#fig(685, 178, {
  let blue = rgb("#4472c4")
  opt(24, 22, 172, 122, "农户对冲前利润", ((-1.5, -5), (20, 15)), color: blue)
  oplus(208, 64, color: blue, s: 34)
  opt(292, 22, 168, 120, "看跌期权（含权利金）", ((0, 9.5), (10, 0), (10, 0), (20, 0)), color: blue)
  let ominus(x, y) = {
    rect(x, y, 34, 34, fill: blue, stroke: none)
    rect(x - 4, y + 10, 42, 14, fill: blue, stroke: none)
  }
  ominus(472, 56)
  opt(538, 22, 140, 122, "农户对冲后利润", ((0, 4.7), (10, 4.7), (20, 14.7)), color: blue)
})
