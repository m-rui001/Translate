// 图 2.8 价值管理（仅财务价值）：公司层价值创造—业务基本面—项目
#import "../cf_common.typ": *

#fig(685, 380, {
  let blue = rgb("#4472c4")
  // 三个文字块
  tb(115, 180, 210, [公司层面的价值创造], size: 12, weight: "bold")
  tb(345, 160, 190, [强劲的业务基本面], size: 12, weight: "bold")
  tb(560, 190, 180, [优质项目], size: 12, weight: "bold")
  // 三条顺时针粗弧箭头
  carrow(340, 185, 175, 205, 325, color: blue, w: 16, head: 28, n: 14)
  carrow(340, 190, 155, 335, 150, color: blue, w: 16, head: 28, n: 14)
  // 下方三条弧线回到起点
  carrow(340, 190, 135, 160, 330, color: blue, w: 16, head: 28, n: 14)
})
