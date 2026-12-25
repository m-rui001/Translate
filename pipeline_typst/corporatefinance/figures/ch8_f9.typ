// 图 8.9 从可持续性到信用风险（三段箭头链）
#import "../cf_common.typ": *

#fig(685, 106, {
  let blue = rgb("#4472c4")
  let pts1 = ((2, 8), (182, 8), (218, 46), (182, 84), (2, 84), (38, 46))
  let pts2 = ((240, 8), (430, 8), (466, 46), (430, 84), (240, 84), (276, 46))
  let pts3 = ((488, 8), (676, 8), (676, 84), (488, 84), (524, 46), (488, 84))
  poly(((2, 8), (182, 8), (218, 46), (182, 84), (2, 84)), fill: blue, stroke: none, close: true)
  poly(((240, 8), (430, 8), (466, 46), (430, 84), (240, 84)), fill: blue, stroke: none, close: true)
  poly(((488, 8), (676, 8), (676, 84), (488, 84)), fill: blue, stroke: none, close: true)
  tc(100, 46, "可持续性", size: 12, fill: white)
  tc(342, 46, "信用风险", size: 12, fill: white)
  tc(582, 46, "信用利差", size: 12, fill: white)
})
