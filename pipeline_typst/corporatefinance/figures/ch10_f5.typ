// 图 10.5 私募股权投资流程的各阶段（交易前—交易—投后管理—退出）
#import "../cf_common.typ": *

#fig(685, 251, {
  let blue = rgb("#4472c4")
  let lblue = rgb("#c9d3ea")
  // 背景大箭头
  poly(((62, 48), (540, 48), (540, 4), (618, 126), (540, 246), (540, 202), (62, 202)), fill: lblue, stroke: none, close: true)
  // 四个圆角块
  rect(2, 64, 156, 126, fill: blue, stroke: none, radius: 12)
  tc(80, 127, "交易前", size: 19, fill: white)
  rect(170, 64, 152, 126, fill: blue, stroke: none, radius: 12)
  tc(246, 127, "交易", size: 19, fill: white)
  rect(334, 64, 166, 126, fill: blue, stroke: none, radius: 12)
  tb(417, 120, 150, [管理投资], size: 18, fill: white)
  rect(512, 64, 168, 126, fill: blue, stroke: none, radius: 12)
  tc(596, 127, "退出", size: 19, fill: white)
})
