#import "./_kit.typ": *
#fig(400, 200, 10.0, u => {
  rect(u, 10, 10, 200, 100, fill: rgb("#eef"), stroke: 1pt + ink)
  txt(u, 100, 50, "测试 Test", size: 10pt)
  arr(u, (20, 180), (380, 180))
})
