// 图 10.2 私募股权的类型（私募股权与风险投资/成长型股权/并购股权）
#import "../cf_common.typ": *

#fig(685, 363, {
  let blue = rgb("#4472c4")
  let green = rgb("#70ad47")
  rect(2, 142, 310, 86, fill: blue, stroke: none)
  tc(156, 185, "私募股权", size: 20, fill: white)
  rect(370, 4, 314, 88, fill: green, stroke: none)
  tb(527, 48, 300, [风险投资（早期）], size: 19, fill: white)
  rect(370, 134, 314, 90, fill: green, stroke: none)
  tb(527, 179, 300, [成长股权（成长期）], size: 19, fill: white)
  rect(370, 270, 314, 90, fill: green, stroke: none)
  tb(527, 315, 300, [收购股权（成熟期）], size: 19, fill: white)
  // 蓝色连接线
  line(312, 185, 342, 185, color: rgb("#5b9bd5"), w: 2.2)
  line(342, 48, 342, 315, color: rgb("#5b9bd5"), w: 2.2)
  line(342, 48, 368, 48, color: rgb("#5b9bd5"), w: 2.2)
  line(342, 179, 368, 179, color: rgb("#5b9bd5"), w: 2.2)
  line(342, 315, 368, 315, color: rgb("#5b9bd5"), w: 2.2)
})
