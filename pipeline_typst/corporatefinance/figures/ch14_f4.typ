// 图 14.4 ESG 数据可获得性的日益提高（定量/定性信息可获得性矩阵）
#import "../cf_common.typ": *

#fig(685, 478, {
  // 坐标轴
  line(148, 26, 148, 470, color: black, w: 1.6)
  line(148, 470, 678, 470, color: black, w: 1.6)
  // 左上角标
  tc(74, 22, "几乎不", size: 13)
  tc(74, 40, "可得", size: 13)
  tc(74, 58, "量化数据", size: 13)
  tc(74, 438, "广泛", size: 13)
  tc(74, 456, "可得", size: 13)
  tc(74, 474, "量化数据", size: 13)
  tc(142, 490, "广泛可得", size: 13, anchor: "west")
  tc(150, 508, "定性", size: 13, anchor: "west")
  tc(122, 526, "信息", size: 13, anchor: "west")
  tc(538, 490, "很难获得", size: 13, anchor: "west")
  tc(540, 508, "定性", size: 13, anchor: "west")
  tc(544, 526, "信息", size: 13, anchor: "west")
  // 左下三层阶梯块
  rect(148, 394, 166, 76, fill: white, stroke: 2.4, color: black)
  rect(148, 310, 250, 84, fill: white, stroke: 2.4, color: black)
  rect(148, 246, 316, 64, fill: white, stroke: 2.4, color: black)
  tb(231, 432, 150, [已嵌入 ESG 评级], size: 12)
  tb(273, 352, 230, [目前已纳入可持续发展报告], size: 12)
  tb(306, 278, 296, [即将纳入可持续发展报告], size: 12)
  // 矩阵中散布的方块数据点
  let sq(x, y) = rect(x - 4, y - 4, 8, 8, fill: white, stroke: 1.4, color: black)
  let pts = ((156, 92), (190, 128), (238, 84), (188, 168), (216, 132), (268, 120), (238, 162), (306, 138), (342, 92), (430, 240), (512, 252), (566, 300), (590, 338), (506, 352), (478, 378), (456, 424), (424, 404), (540, 448), (572, 420), (480, 490), (446, 436), (458, 360))
  for (x, y) in pts { sq(x, y) }
  // 标注：机会与移动的数据前沿
  tc(448, 78, "可通过扎实流程采集的", size: 11, anchor: "west")
  tc(448, 94, "数据孤岛", size: 11, anchor: "west")
  tc(448, 110, "领先于评级可以", size: 11, anchor: "west", italic: true)
  tc(448, 126, "创造阿尔法", size: 11, anchor: "west", italic: true)
  line(540, 132, 452, 236, color: black, w: 1)
  line(540, 132, 512, 246, color: black, w: 1)
  line(566, 132, 566, 294, color: black, w: 1)
  line(566, 132, 592, 330, color: black, w: 1)
  line(566, 132, 550, 444, color: black, w: 1)
  line(566, 132, 510, 346, color: black, w: 1)
  // “Shifting data frontier” 斜箭头
  line(358, 316, 420, 252, color: black, w: 4, arrow: true, mark-size: 0.8)
  tc(374, 186, "移动的数据", size: 13)
  tc(396, 206, "前沿", size: 13)
})
