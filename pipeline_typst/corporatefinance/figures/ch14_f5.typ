// 图 14.5 信息与价格形成中的财务视角和影响视角
#import "../cf_common.typ": *

#fig(685, 587, {
  let blue = rgb("#4472c4")
  let lblue = rgb("#a6bfe0")
  circ(140, 176, 140, fill: blue, stroke: none)
  tb(140, 176, 190, [业务与财务价值], size: 16, fill: white)
  circ(538, 176, 140, fill: blue, stroke: none)
  tb(538, 176, 190, [社会与自然], size: 16, fill: white)
  // 上方：向内依赖（箭头向左）
  tc(350, 18, "依赖：向内", size: 14, weight: "bold")
  poly(((430, 46), (228, 46), (228, 32), (200, 58), (228, 84), (228, 70), (430, 70)), fill: lblue, stroke: none, close: true)
  // 中间：内部化率
  tb(350, 110, 130, [内部化率], size: 13, weight: "bold")
  // 下方：向外影响（箭头向右）
  poly(((270, 194), (472, 194), (472, 180), (500, 206), (472, 232), (472, 218), (270, 218)), fill: lblue, stroke: none, close: true)
  tc(350, 246, "影响：向外", size: 14, weight: "bold")
  // 向下的折角箭头
  let chevron(cx) = poly(((cx - 30, 326), (cx, 352), (cx + 30, 326), (cx + 30, 350), (cx, 376), (cx - 30, 350)), fill: lblue, stroke: none, close: true)
  chevron(140)
  chevron(538)
  // 左下文字
  tb(2, 386, 330, [财务信息与价格：\ \ • 资本市场], size: 13, anchor: "north", al: left, lh: 0.6em)
  // 右下文字
  tb(438, 386, 246, [影响信息：\ \ • 学术研究 \ • 非政府组织 \ • 法规 \ • 评级机构 \ • 咨询机构], size: 13, anchor: "north", al: left, lh: 0.55em)
  tb(438, 500, 246, [影响价格：\ \ • 直接：咨询机构 \ • 间接：\ \ - 产品市场 \ \ - 资本市场 \ \ - 选举], size: 13, anchor: "north", al: left, lh: 0.55em)
})
