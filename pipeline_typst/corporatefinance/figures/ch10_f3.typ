// 图 10.3 私募股权基金结构（投资经理、GP、LP 与基金及被投企业）
#import "../cf_common.typ": *

#fig(685, 489, {
  let blue = rgb("#4472c4")
  let green = rgb("#70ad47")
  // 顶部三列：投资经理、GP、LP
  rect(106, 58, 292, 30, fill: blue, stroke: none)
  tc(252, 73, "投资经理", size: 13, fill: white)
  rect(106, 88, 292, 86, fill: rgb("#d9e2f3"), stroke: none)
  tb(252, 130, 280, [• 管理日常业务\ • 项目搜寻、报告等], size: 12, al: left)
  rect(410, 58, 288, 30, fill: blue, stroke: none)
  tc(554, 73, "GP", size: 13, fill: white)
  rect(410, 88, 288, 86, fill: rgb("#d9e2f3"), stroke: none)
  tb(554, 130, 274, [• 负责执行\ • 对 LP 负有受托义务], size: 12, al: left)
  rect(320, 2, 362, 46, fill: white, stroke: 1.4, color: rgb("#4472c4"))
  tb(501, 24, 340, [私募股权公司], size: 15)
  line(392, 46, 392, 58, color: rgb("#4472c4"), w: 1.4)
  line(610, 46, 610, 58, color: rgb("#4472c4"), w: 1.6)
  rect(608, 58, 76, 30, fill: green, stroke: none)
  tc(646, 73, "LP", size: 13, fill: white)
  rect(608, 88, 76, 86, fill: rgb("#e2f0d9"), stroke: none)
  // 箭头：咨询、GP 利益、资本进入基金
  poly(((160, 174), (184, 174), (184, 206), (204, 206), (172, 240), (140, 206), (160, 206)), fill: black, stroke: none, close: true)
  tb(166, 262, 130, [咨询服务], size: 12, al: right)
  poly(((332, 174), (356, 174), (356, 206), (376, 206), (344, 240), (312, 206), (332, 206)), fill: black, stroke: none, close: true)
  tc(388, 194, "GP 权益", size: 12, anchor: "west")
  poly(((504, 174), (528, 174), (528, 206), (548, 206), (516, 240), (484, 206), (504, 206)), fill: black, stroke: none, close: true)
  tc(558, 192, "资本", size: 12, anchor: "west")
  // 蓝色椭圆：私募股权基金
  ell(342, 305, 333, 68, fill: blue, stroke: none)
  tc(342, 305, "私募股权基金", size: 19, fill: white)
  // 向下四个箭头
  let ar(x1, y1, x2, y2) = line(x1, y1, x2, y2, color: blue, w: 10, arrow: true, mark-size: 1.2)
  ar(95, 360, 72, 430)
  ar(215, 370, 205, 430)
  ar(330, 373, 330, 430)
  ar(575, 360, 600, 430)
  // 被投企业黑框
  for (x, lab) in ((2, "被投企业 1"), (140, "被投企业 2"), (280, "被投企业 3"), (538, "被投企业 n")) {
    rect(x, 430, 115, 56, fill: rgb("#0d0d0d"), stroke: none)
    tb(x + 57, 458, 105, lab, size: 12, fill: white)
  }
  tc(480, 456, "......", size: 16)
})
