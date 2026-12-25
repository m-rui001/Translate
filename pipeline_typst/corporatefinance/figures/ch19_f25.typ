// 图 19.25 决策树示例（投资矿山：t=0、t=1、t=2）
#import "../cf_common.typ": *

#fig(685, 516, {
  let blue = rgb("#4472c4")
  let red = rgb("#e03020")
  // 时间列标题
  tc(2, 18, "t = 0", size: 20, anchor: "west")
  tc(318, 18, "t = 1", size: 20, anchor: "west")
  tc(606, 18, "t = 2", size: 20, anchor: "west")
  // 决策节点（蓝方框）
  rect(20, 382, 34, 44, fill: white, stroke: 5, color: blue)
  // 机会节点（红圆环）
  circ(316, 194, 24, fill: white, stroke: 5, color: red)
  // 分支
  line(56, 402, 290, 200, color: blue, w: 3)
  line(56, 406, 422, 460, color: blue, w: 3)
  line(340, 190, 640, 76, color: red, w: 3)
  line(340, 200, 640, 306, color: red, w: 3)
  // 文字
  tb(60, 320, 150, [投资开矿], size: 17)
  tb(58, 438, 160, [不开矿], size: 17)
  tc(314, 242, "-$2500", size: 17)
  tc(314, 266, "百万", size: 17)
  tb(368, 86, 180, [金属价格上涨（50% 概率）], size: 17)
  tb(374, 276, 180, [金属价格下跌（50% 概率）], size: 17)
  tc(640, 62, "$5500", size: 19)
  tc(640, 88, "百万", size: 19)
  tc(640, 288, "$800", size: 19)
  tc(640, 314, "百万", size: 19)
  tc(400, 480, "$0", size: 18)
})
