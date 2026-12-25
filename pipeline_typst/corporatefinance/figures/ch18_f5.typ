// 图 18.5 公司概况（Kraft Heinz 与 Unilever 的目标、商业模式与指标对比）
#import "../cf_common.typ": *

#fig(685, 347, {
  let lblue = rgb("#c9d3e8")
  let blue = rgb("#4472c4")
  // 三列浅蓝底框
  rect(2, 2, 204, 343, fill: lblue, stroke: none, radius: 18)
  rect(236, 2, 204, 343, fill: lblue, stroke: none, radius: 18)
  rect(470, 2, 212, 343, fill: lblue, stroke: none, radius: 18)
  tc(104, 44, "维度", size: 20)
  tc(338, 44, "卡夫亨氏", size: 20)
  tc(576, 44, "联合利华", size: 20)
  let cell(x, y, w, h, s, size: 17) = {
    rect(x, y, w, h, fill: blue, stroke: 1.4, color: white, radius: 10)
    tb(x + w / 2, y + h / 2, w - 16, s, size: size, fill: white)
  }
  let ys = (106, 192, 278)
  let labs = ("目标", "商业模式", "指标")
  for i in range(3) { cell(22, ys.at(i), 170, 62, labs.at(i)) }
  cell(254, 106, 170, 62, [股东价值])
  cell(254, 192, 170, 74, [效率驱动模式])
  cell(254, 278, 170, 62, [EPS])
  cell(488, 106, 176, 68, [开明的股东价值])
  cell(488, 192, 176, 74, [可持续商业模式])
  cell(488, 278, 176, 62, [EPS（USLP）])
})
