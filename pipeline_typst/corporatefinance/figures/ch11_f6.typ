// 图 11.6 走向 IV（从 F 价值驱动因素、S/E 实物单位到 SV/EV 再到 IV）
#import "../cf_common.typ": *

#fig(685, 275, {
  let lblue = rgb("#c9d3ea")
  let blue = rgb("#4472c4")
  // 三列顶部标题
  rect(2, 16, 214, 60, fill: blue, stroke: none, radius: 4)
  tc(109, 46, "F 价值驱动因素", size: 17, fill: white)
  rect(230, 16, 214, 60, fill: blue, stroke: none, radius: 4)
  tc(337, 46, "以自身单位计的 S", size: 17, fill: white)
  rect(458, 16, 224, 60, fill: blue, stroke: none, radius: 4)
  tc(570, 46, "以自身单位计的 E", size: 17, fill: white)
  // 第二行
  let small(x, y, w, h, s, size: 11) = {
    rect(x, y, w, h, fill: lblue, stroke: none, radius: 2)
    tb(x + w / 2, y + h / 2, w - 6, s, size: size)
  }
  small(2, 96, 66, 62, [销售增长])
  small(74, 96, 68, 62, [利润率])
  small(148, 96, 68, 62, [资本])
  small(230, 92, 214, 70, [S 单位价格], size: 15)
  small(458, 92, 224, 70, [E 单位价格], size: 15)
  // 向下小箭头
  let arrow(x, y1, y2) = line(x, y1, x, y2, color: lblue, w: 8, arrow: true, mark-size: 1.0)
  arrow(109, 78, 94)
  arrow(337, 78, 90)
  arrow(570, 78, 90)
  arrow(109, 160, 174)
  arrow(337, 164, 174)
  arrow(570, 164, 174)
  // 第三行
  rect(2, 176, 214, 56, fill: lblue, stroke: none, radius: 4)
  tc(109, 204, "FV", size: 17)
  rect(230, 176, 214, 56, fill: lblue, stroke: none, radius: 4)
  tc(337, 204, "SV", size: 17)
  rect(458, 176, 224, 56, fill: lblue, stroke: none, radius: 4)
  tc(570, 204, "EV", size: 17)
  // 大括号汇总
  poly(((2, 240), (8, 242), (8, 252), (12, 255), (8, 258), (8, 266), (2, 268)), stroke: 1.4, color: black)
  line(2, 268, 682, 268, color: black, w: 1.4)
  poly(((676, 240), (682, 242), (682, 252), (686, 255), (682, 258), (682, 266), (676, 268)), stroke: 1.4, color: black)
  line(342, 268, 342, 280, color: black, w: 1.4)
  // 底部 IV
  rect(264, 282, 156, 56, fill: lblue, stroke: none, radius: 4)
  tc(342, 310, "IV", size: 17)
})
