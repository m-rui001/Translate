// 图 17.12 获取公司信息的途径（内部管理信息与利益相关方信息汇聚到综合报告）
#import "../cf_common.typ": *

#fig(685, 291, {
  let blue = rgb("#4472c4")
  // 左右深蓝竖框
  rect(2, 2, 168, 287, fill: blue, stroke: none)
  rect(494, 2, 189, 287, fill: blue, stroke: none)
  // 内部白色框
  rect(22, 30, 128, 232, fill: white, stroke: none)
  tb(86, 146, 118, [内部管理信息], size: 15)
  // 右侧白色框
  rect(514, 32, 148, 230, fill: white, stroke: none)
  tb(588, 146, 138, [利益相关方获取信息], size: 15)
  // 中央小框
  rect(284, 102, 112, 104, fill: blue, stroke: none)
  rect(298, 116, 84, 76, fill: white, stroke: none)
  tb(340, 154, 78, [综合报告], size: 13.5)
  // 四个蓝色箭头（指向中央 / 从中央指向外）
  line(178, 2, 282, 116, color: blue, w: 2.4, arrow: true)
  line(178, 289, 282, 178, color: blue, w: 2.4, arrow: true)
  line(398, 104, 494, 2, color: blue, w: 2.4, arrow: true)
  line(398, 194, 494, 289, color: blue, w: 2.4, arrow: true)
})
