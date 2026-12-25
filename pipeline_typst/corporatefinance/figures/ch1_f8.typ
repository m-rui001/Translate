// 图 1.8 公司概览（公司目标、战略、活动、公司金融与公司治理）
#import "../cf_common.typ": *

#fig(685, 287, {
  let blue = rgb("#4472c4")
  let dblue = rgb("#1f3864")
  // 顶部三个方框
  rect(1, 14, 112, 48, fill: blue, stroke: none, radius: 2)
  tb(57, 38, 104, [公司宗旨], size: 11, fill: white, weight: "bold")
  rect(176, 14, 148, 48, fill: blue, stroke: none, radius: 2)
  tb(250, 38, 140, [公司目标], size: 11, fill: white, weight: "bold")
  rect(360, 14, 142, 48, fill: blue, stroke: none, radius: 2)
  tb(431, 38, 134, [公司战略], size: 11, fill: white, weight: "bold")
  // 顶部横向箭头
  line(113, 38, 172, 38, color: dblue, w: 3, arrow: true)
  line(324, 38, 356, 38, color: dblue, w: 3, arrow: true)
  // 中央大框：公司活动与商业模式
  rect(1, 76, 505, 66, fill: blue, stroke: none, radius: 2)
  tb(253, 109, 480, [公司活动与商业模式：投入、产出、流程、资源、客户价值主张、竞争地位], size: 11, fill: white, weight: "bold")
  // 上下双向箭头（目标/战略 <-> 活动）
  line(250, 63, 250, 75, color: dblue, w: 2.4, both: true)
  line(431, 63, 431, 75, color: dblue, w: 2.4, both: true)
  // 底部公司金融框
  rect(140, 178, 240, 66, fill: blue, stroke: none, radius: 2)
  tb(260, 211, 230, [公司金融：投资与融资决策、估值], size: 11, fill: white, weight: "bold")
  line(250, 143, 250, 176, color: dblue, w: 2.4, both: true)
  line(330, 143, 330, 176, color: dblue, w: 2.4, both: true)
  // 右侧公司治理框
  rect(520, 86, 160, 54, fill: blue, stroke: none, radius: 2)
  tb(600, 112, 150, [由公司治理保障], size: 11, fill: white, weight: "bold")
  // 顶部横线接入治理框
  line(557, 3, 557, 84, color: dblue, w: 2.4, arrow: true)
  line(57, 3, 557, 3, color: dblue, w: 2.4)
  line(600, 140, 600, 165, color: dblue, w: 2.4, arrow: true)
  line(380, 200, 520, 165, color: dblue, w: 2.4, arrow: true)
})
