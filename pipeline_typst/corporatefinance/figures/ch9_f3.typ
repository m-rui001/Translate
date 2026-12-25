// 图 9.3 公司估值的向内视角与向外视角（依赖与影响）
#import "../cf_common.typ": *

#fig(685, 387, {
  let blue = rgb("#4472c4")
  let lblue = rgb("#8faadc")
  circ(160, 208, 138, fill: blue, stroke: none)
  tb(160, 208, 190, [业务与财务价值], size: 16, fill: white)
  circ(510, 208, 138, fill: blue, stroke: none)
  tb(510, 208, 190, [社会与自然], size: 16, fill: white)
  // 上方：向内依赖（箭头向左）
  tc(335, 18, "依赖：向内", size: 15, weight: "bold")
  poly(((218, 56), (430, 56), (430, 44), (448, 70), (430, 96), (430, 84), (218, 84)), fill: lblue, stroke: none, close: true)
  // 下方：向外影响（箭头向右）
  tc(335, 368, "影响：向外", size: 15, weight: "bold")
  poly(((450, 300), (238, 300), (238, 288), (220, 314), (238, 340), (238, 328), (450, 328)), fill: lblue, stroke: none, close: true)
  // 中间内部化率
  tb(335, 192, 110, [内部化率], size: 13)
})
