// 图 19.19 t = 1 时下跌状态下的看涨期权价值（S_d=$6，C_d=$0）
#import "../cf_common.typ": *

#fig(685, 317, {
  tc(4, 16, "t = 1", size: 20, anchor: "west")
  tc(430, 16, "t = 2", size: 20, anchor: "west")
  line(85, 158, 292, 50, color: rgb("#4472c4"), w: 2)
  line(85, 158, 292, 265, color: rgb("#4472c4"), w: 2)
  tc(165, 88, "上升", size: 18)
  tc(165, 228, "下降", size: 18)
  tc(6, 160, "$S = $8$", size: 20, anchor: "west")
  tc(304, 22, "股票：", size: 18, anchor: "west")
  tc(304, 66, "$S_u = $10$", size: 20, anchor: "west")
  tc(478, 22, "看涨期权：", size: 18, anchor: "west")
  tc(478, 66, "$C_u = max($10-$10,$0)=$0$", size: 18, anchor: "west")
  tc(304, 252, "股票：", size: 18, anchor: "west")
  tc(304, 296, "$S_d = $6$", size: 20, anchor: "west")
  tc(478, 252, "看涨期权：", size: 18, anchor: "west")
  tc(478, 296, "$C_d = max($6-$10,$0)=$0$", size: 18, anchor: "west")
})
