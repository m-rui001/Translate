// 图 2.9 综合价值管理（社会价值、环境价值与财务价值）
#import "../cf_common.typ": *

#fig(685, 552, {
  let blue = rgb("#4472c4")
  tb(110, 100, 200, [综合价值管理], size: 12, weight: "bold")
  tb(340, 70, 190, [强劲的业务基本面], size: 12, weight: "bold")
  tb(340, 250, 190, [优质项目], size: 12, weight: "bold")
  tb(545, 150, 170, [社会影响], size: 12, weight: "bold")
  tb(110, 360, 210, [改善社会与环境价值], size: 12, weight: "bold")
  // 顺时针粗弧箭头
  carrow(340, 220, 205, 200, 310, color: blue, w: 16, head: 28, n: 14)
  carrow(340, 220, 185, 320, 400, color: blue, w: 16, head: 28, n: 14)
  carrow(340, 220, 160, 95, 170, color: blue, w: 16, head: 28, n: 14)
  carrow(340, 220, 160, 10, 85, color: blue, w: 16, head: 28, n: 14)
  // 底部横向箭头
  line(225, 460, 480, 460, color: blue, w: 5, arrow: true, mark-size: 1.0)
})
