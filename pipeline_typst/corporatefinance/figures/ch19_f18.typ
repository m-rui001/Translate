// 图 19.18 t = 1 时上涨状态下的看涨期权价值（S_u=$14，C_u=$4）
#import "../cf_common.typ": *

#fig(685, 314, {
  tc(4, 16, "t = 1", size: 20, anchor: "west")
  tc(430, 16, "t = 2", size: 20, anchor: "west")
  line(85, 156, 292, 50, color: rgb("#4472c4"), w: 2)
  line(85, 156, 292, 262, color: rgb("#4472c4"), w: 2)
  tc(165, 86, "上升", size: 18)
  tc(165, 226, "下降", size: 18)
  tc(6, 158, "$S = $12$", size: 20, anchor: "west")
  tc(304, 22, "股票：", size: 18, anchor: "west")
  tc(304, 66, "$S_u = $14$", size: 20, anchor: "west")
  tc(478, 22, "看涨期权：", size: 18, anchor: "west")
  tc(478, 66, "$C_u = max($14-$10,$0)=$4$", size: 18, anchor: "west")
  tc(304, 250, "股票：", size: 18, anchor: "west")
  tc(304, 294, "$S_d = $10$", size: 20, anchor: "west")
  tc(478, 250, "看涨期权：", size: 18, anchor: "west")
  tc(478, 294, "$C_d = max($10-$10,$0)=$0$", size: 18, anchor: "west")
})
