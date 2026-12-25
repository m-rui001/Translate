// 图 19.20 t = 0 时的看涨期权价值（S=$10 时的期权价值数值）
#import "../cf_common.typ": *

#fig(685, 392, {
  tc(4, 16, "t = 0", size: 20, anchor: "west")
  tc(430, 16, "t = 1", size: 20, anchor: "west")
  line(85, 196, 292, 56, color: rgb("#4472c4"), w: 2)
  line(85, 196, 292, 336, color: rgb("#4472c4"), w: 2)
  tc(165, 104, "上升", size: 18)
  tc(165, 290, "下降", size: 18)
  tc(6, 198, "$S = $10$", size: 20, anchor: "west")
  tc(304, 34, "股票：", size: 18, anchor: "west")
  tc(304, 80, "$S_u = $12$", size: 20, anchor: "west")
  tc(478, 34, "看涨期权：", size: 18, anchor: "west")
  tc(478, 80, "$C_u = $2.291$", size: 20, anchor: "west")
  tc(304, 320, "股票：", size: 18, anchor: "west")
  tc(304, 364, "$S_d = $8$", size: 20, anchor: "west")
  tc(478, 320, "看涨期权：", size: 18, anchor: "west")
  tc(478, 364, "$C_d = $0$", size: 20, anchor: "west")
})
