// 图 17.9 社会和环境因素的双重重要性（依赖向内、影响向外）
#import "../cf_common.typ": *

#fig(685, 383, {
  let blue = rgb("#4472c4")
  let lblue = rgb("#b4c7e7")
  circ(142, 198, 138, fill: blue, stroke: none)
  tb(142, 198, 190, [业务与财务价值], size: 17, fill: white)
  circ(542, 198, 138, fill: blue, stroke: none)
  tb(542, 198, 190, [社会与自然], size: 17, fill: white)
  // 向内依赖箭头（向左）
  tc(364, 18, "依赖：向内", size: 15, weight: "bold")
  poly(((452, 52), (250, 52), (250, 38), (222, 66), (250, 94), (250, 80), (452, 80)), fill: lblue, stroke: none, close: true)
  // 内部化率
  tb(342, 198, 84, [内部化率], size: 12)
  // 向外影响箭头（向右）
  poly(((256, 294), (458, 294), (458, 280), (486, 308), (458, 336), (458, 322), (256, 322)), fill: lblue, stroke: none, close: true)
  tc(364, 364, "影响：向外", size: 15, weight: "bold")
})
