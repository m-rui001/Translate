// 图 14.6 综合投资（财务收益、影响收益与综合风险的三维示意）
#import "../cf_common.typ": *

#fig(685, 600, {
  // 坐标轴：向上、向右、向左下（斜轴）
  line(244, 344, 244, 12, color: black, w: 2, arrow: true, mark-size: 0.8)
  line(244, 344, 680, 344, color: black, w: 2, arrow: true, mark-size: 0.8)
  line(244, 344, 42, 588, color: black, w: 2, arrow: true, mark-size: 0.8)
  tc(262, 32, "+", size: 15)
  tc(660, 326, "+", size: 15)
  tc(58, 556, "–", size: 15)
  tc(232, 330, "0", size: 14)
  // 轴标签
  tb(70, 70, 130, [财务收益], size: 15, weight: "bold")
  tb(480, 390, 150, [综合风险], size: 15, weight: "bold")
  tb(10, 476, 120, [影响收益], size: 15, weight: "bold")
  // 斜向影响收益轴（继续穿过原点向右上）
  line(244, 344, 470, 148, color: black, w: 2)
  tb(310, 130, 100, [影响收益], size: 15, weight: "bold")
  tc(408, 146, "+", size: 15)
})
