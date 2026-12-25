// 图 3.5 欧盟可持续金融战略（四项行动）
#import "../cf_common.typ": *

#fig(685, 307, {
  let items = (
    ("加强可持续性披露", 18),
    ("绿色投资分类法", 78),
    ("明确投资者在可持续性方面的责任", 138),
    ("促进可持续公司治理", 198),
  )
  for (s, y) in items {
    // 左侧空心圆圈编号
    circ(30, y + 22, 21, fill: white, stroke: 3, color: rgb("#4472c4"))
    // 渐变蓝绿横条
    rect(58, y, 620, 44, fill: rgb("#5b9bd5"), stroke: none)
    rect(400, y, 278, 44, fill: rgb("#70ad47"), stroke: none)
    tc(368, y + 22, s, size: 13, fill: white)
  }
})
