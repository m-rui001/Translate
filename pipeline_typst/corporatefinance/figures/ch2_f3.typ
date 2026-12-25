// 图 2.3 利润与影响的长期一致性（四象限散点图）
#import "../cf_common.typ": *

#fig(685, 366, {
  let cx = 300
  let cy = 176
  // 可行走廊（右上绿色椭圆）与不可行走廊（左下红色椭圆）
  ell(452, 92, 145, 58, fill: rgb("#a9d18e").transparentize(55%), stroke: 2, color: rgb("#2e9b3a"))
  ell(160, 270, 128, 46, fill: rgb("#f4b183").transparentize(55%), stroke: 2, color: rgb("#d92b2b"))
  // 坐标轴
  line(48, cy, 640, cy, color: black, w: 1.8)
  line(cx, 350, cx, 20, color: black, w: 1.8)
  tc(430, 22, "利润（财务价值）", size: 14)
  tc(335, cy - 14, "+", size: 15)
  tc(285, cy - 14, "–", size: 15)
  tc(285, cy + 14, "–", size: 15)
  tc(315, cy + 14, "+", size: 15)
  tc(600, 185, "影响（社会与", size: 13)
  tc(600, 203, "环境价值）", size: 13)
  // 散点：右上（可行）与左下（不可行）两个集群
  let upper = ((388, 130), (412, 118), (436, 104), (455, 86), (470, 68), (492, 78), (505, 56), (430, 136), (450, 120), (475, 110))
  let lower = ((115, 296), (138, 284), (150, 300), (160, 282), (172, 296), (205, 260), (215, 244), (228, 258), (245, 246), (292, 268))
  let mid = ((252, 140), (338, 138), (455, 280), (540, 292))
  for (x, y) in upper + lower + mid {
    circ(x, y, 5, fill: rgb("#4472c4"), stroke: none)
  }
  // 标注与箭头
  tc(26, 40, "烟草", size: 12, anchor: "west")
  tc(72, 42, "烟草", size: 11, anchor: "west")
  line(95, 56, 108, 70, color: rgb("#7f7f7f"), w: 1)
  circ(82, 62, 4, fill: rgb("#4472c4"), stroke: none)
  line(98, 88, 98, 140, color: rgb("#5b9bd5"), w: 12, arrow: true, mark-size: 1.0)
  tc(470, 22, "医疗保健", size: 11, anchor: "west")
  tc(540, 112, "可行区间", size: 11, anchor: "west")
  line(500, 128, 546, 126, color: black, w: 1)
  tc(40, 182, "不可行区间", size: 11, anchor: "west")
  line(140, 196, 120, 230, color: black, w: 1)
  tc(50, 320, "煤炭", size: 12, anchor: "west")
  line(86, 322, 100, 300, color: rgb("#7f7f7f"), w: 1)
  tc(560, 310, "电动汽车", size: 11, anchor: "west")
  line(540, 300, 520, 290, color: rgb("#7f7f7f"), w: 1)
  circ(468, 288, 4, fill: rgb("#4472c4"), stroke: none)
  line(480, 272, 480, 220, color: rgb("#5b9bd5"), w: 12, arrow: true, mark-size: 1.0)
})
