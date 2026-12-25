// 图 19.15 看涨期权的二叉树（一期：上涨与下跌状态）
#import "../cf_common.typ": *

#fig(685, 196, {
  let blue = rgb("#4472c4")
  // 左侧初始状态
  tc(2, 106, "股票：S = $10", size: 12.5, anchor: "west")
  tc(2, 130, "债券：B = $1", size: 12.5, anchor: "west")
  // 二叉树两条蓝色斜线
  line(108, 118, 240, 20, color: blue, w: 1.4)
  line(108, 118, 240, 166, color: blue, w: 1.4)
  tc(158, 52, "上升", size: 12.5)
  tc(160, 146, "下降", size: 12.5)
  // 上涨节点三列
  tc(242, 6, "股票：", size: 12, anchor: "west")
  tc(250, 30, "$S_u = $12$", size: 13, anchor: "west")
  tc(382, 6, "债券：", size: 12, anchor: "west")
  tc(392, 30, "$B · (1 + r_f) = $1.03$", size: 13, anchor: "west")
  tc(520, 6, "看涨期权：", size: 12, anchor: "west")
  tc(530, 30, "$C_u = max($12-$10,$0) = $2$", size: 13, anchor: "west")
  // 下跌节点三列
  tc(242, 150, "股票：", size: 12, anchor: "west")
  tc(250, 174, "$S_d = $8$", size: 13, anchor: "west")
  tc(382, 150, "债券：", size: 12, anchor: "west")
  tc(392, 174, "$B · (1 + r_f) = $1.03$", size: 13, anchor: "west")
  tc(520, 150, "看涨期权：", size: 12, anchor: "west")
  tc(530, 174, "$C_d = max($8-$10,$0) = $0$", size: 13, anchor: "west")
})
