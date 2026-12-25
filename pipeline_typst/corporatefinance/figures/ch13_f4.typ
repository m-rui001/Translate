// 图 13.4 各行业资产贝塔（2022 年，Damodaran 数据）
#import "../cf_common.typ": *

#fig(685, 434, {
  let x0 = 46
  let x1 = 680
  let ytop = 22
  let ybot = 350
  tc(2, 12, "资产贝塔", size: 14, anchor: "west")
  for v in range(0, 17, step: 2) {
    let y = ym(v * 0.1, 0, 1.6, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e6e6e6"), w: 0.8)
    tc(x0 - 8, y, str(v * 0.1 * 10.0), size: 10, anchor: "east")
  }
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1)
  tc(24, 180, "资产贝塔", size: 11, anchor: "west")
  let data = (
    ("半导体", 1.48), ("信息服务", 1.17), ("石油/天然气开采", 1.14), ("化工", 1.07),
    ("电气", 1.05), ("机械", 1.03), ("航空航天/国防", 1.02), ("计算机服务", 1.00),
    ("电气设备", 1.00), ("汽车与卡车", 0.99), ("医疗保健", 0.97), ("建筑材料", 0.97),
    ("制药", 0.94), ("钢铁", 0.93), ("整体市场", 0.93), ("金属与采矿", 0.93),
    ("建筑/供应", 0.90), ("教育", 0.90), ("造船与海事", 0.86), ("零售", 0.82),
    ("运输", 0.79), ("可再生能源", 0.74), ("食品加工", 0.73), ("基础化工", 0.72),
    ("农业", 0.71), ("电信", 0.63), ("房地产", 0.58), ("电力公用事业", 0.50), ("水务公用事业", 0.49),
  )
  for i in range(data.len()) {
    let (lab, v) = data.at(i)
    let cx = x0 + 16 + i * 21.4
    let yv = ym(v, 0, 1.6, ytop, ybot)
    rect(cx - 7, yv, 14, ybot - yv, fill: rgb("#4472c4"), stroke: none)
    tr(cx + 4, ybot + 8, lab, size: 9)
    if lab == "整体市场" {
      rect(cx - 54, yv - 54, 108, 34, fill: white, stroke: 1.4, color: black, radius: 6)
      tc(cx, yv - 37, "整体市场 0.93", size: 10, weight: "bold")
      line(cx, yv - 20, cx, yv - 2, color: black, w: 1.6, arrow: true)
    }
  }
})
