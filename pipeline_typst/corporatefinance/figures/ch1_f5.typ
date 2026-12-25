// 图 1.5 公司金融的阶段（股东模型—利益相关者模型—综合模型）
#import "../cf_common.typ": *

#fig(685, 498, {
  let blue = rgb("#4472c4")
  let dblue = rgb("#1f3864")
  // 顶部三个价值框
  rect(2, 4, 170, 122, fill: blue, stroke: none, radius: 2)
  tb(87, 65, 150, [财务价值（股东模型）], size: 12, fill: white)
  rect(264, 4, 164, 122, fill: blue, stroke: none, radius: 2)
  tb(346, 65, 150, [社会价值], size: 12, fill: white)
  rect(530, 4, 152, 122, fill: blue, stroke: none, radius: 2)
  tb(606, 65, 140, [环境价值], size: 12, fill: white)
  // 中间利益相关者价值框
  rect(128, 158, 166, 130, fill: blue, stroke: none, radius: 2)
  tb(211, 223, 150, [利益相关方价值（利益相关方模型）], size: 12, fill: white)
  // 底部综合价值圆
  let cx = 337
  let cy = 392
  circ(cx, cy, 104, fill: blue, stroke: none)
  tb(cx, cy - 8, 160, [综合价值（综合模型）], size: 12, fill: white)
  // 粗箭头
  let ar(x1, y1, x2, y2) = line(x1, y1, x2, y2, color: dblue, w: 4, arrow: true, mark-size: 0.9)
  ar(98, 126, 150, 156)
  ar(320, 126, 275, 156)
  ar(606, 126, 420, 318)
  ar(240, 288, 290, 328)
})
