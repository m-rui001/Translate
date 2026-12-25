// 图 13.3 确定项目贝塔（债务贝塔+股权贝塔 → 资产贝塔 → 项目贝塔）
#import "../cf_common.typ": *

#fig(685, 217, {
  let black = rgb("#1f1f1f")
  // 三个圆角方框
  rect(2, 8, 204, 200, fill: white, stroke: 4, color: black, radius: 12)
  tb(104, 108, 190, "项目贝塔", size: 24)
  rect(240, 8, 200, 200, fill: white, stroke: 4, color: rgb("#8fbf4d"), radius: 12)
  tb(340, 108, 186, [资产贝塔（无杠杆）], size: 24)
  rect(478, 8, 200, 200, fill: white, stroke: 4, color: rgb("#2e9bb5"), radius: 12)
  tb(578, 108, 190, [债务贝塔\ 股权贝塔（有杠杆）], size: 24)
  // 向左的蓝色箭头
  let ar(x1, x2) = {
    rect(x2, 94, x1 - x2 - 22, 20, fill: rgb("#4472c4"), stroke: none)
    poly(((x1 - 22, 76), (x1, 104), (x1 - 22, 132)), fill: rgb("#4472c4"), stroke: none, close: true)
  }
  ar(240, 210)
  ar(478, 444)
})
