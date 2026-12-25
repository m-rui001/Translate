// 图 5.2 石油和天然气行业中的动态重要性（2009/2014/2019 年重大议题占比堆叠柱）
#import "../cf_common.typ": *

#fig(685, 463, {
  let x0 = 66
  let ytop = 14
  let ybot = 366
  let x1 = 660
  // 坐标轴与刻度
  for v in range(0, 101, step: 10) {
    let y = ym(v, 0, 100, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 12, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: rgb("#7f7f7f"), w: 0.8)
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 0.8)
  // 颜色
  let c-waste = rgb("#4472c4")
  let c-hr = rgb("#ed7d31")
  let c-model = rgb("#a5a5a5")
  let c-ethics = rgb("#ffc000")
  let c-other = rgb("#5b9bd5")
  // 三根柱的数据（自底向上）
  let years = (2009, 2014, 2019)
  let data = (
    ((1, c-waste), (2, c-hr), (2, c-model), (35, c-ethics), (59, c-other)),
    ((3, c-waste), (12, c-hr), (7, c-model), (6, c-ethics), (72, c-other)),
    ((4, c-waste), (31, c-hr), (7, c-model), (2, c-ethics), (55, c-other)),
  )
  for i in range(3) {
    let cx = 172 + i * 235
    let y = ybot
    for (v, col) in data.at(i) {
      let h = v / 100 * (ybot - ytop)
      y -= h
      rect(cx - 54, y, 108, h, fill: col, stroke: none)
      if v >= 6 {
        tc(cx, y + h / 2, str(v) + "%", size: 12, weight: "bold")
      }
    }
    tc(cx, ybot + 22, str(years.at(i)), size: 12)
  }
  // 图例（两列）
  let legend = (
    (c-waste, "废弃物管理"), (c-model, "商业模式韧性"), (c-other, "其他重大类别"),
    (c-hr, "人权与社区关系"), (c-ethics, "商业伦理"),
  )
  let pos = ((34, 404), (226, 404), (34, 426), (400, 404), (400, 426), (34, 448))
  // 手工两列排版
  rect(34, 394, 14, 14, fill: c-waste, stroke: none); tc(54, 401, "废弃物管理", size: 11.5, anchor: "west")
  rect(34, 418, 14, 14, fill: c-model, stroke: none); tc(54, 425, "商业模式韧性", size: 11.5, anchor: "west")
  rect(268, 394, 14, 14, fill: c-hr, stroke: none); tc(288, 401, "人权与社区关系", size: 11.5, anchor: "west")
  rect(268, 418, 14, 14, fill: c-ethics, stroke: none); tc(288, 425, "商业伦理", size: 11.5, anchor: "west")
  rect(34, 442, 14, 14, fill: c-other, stroke: none); tc(54, 449, "其他重大类别", size: 11.5, anchor: "west")
})
