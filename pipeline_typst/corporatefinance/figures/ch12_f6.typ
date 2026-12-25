// 图 12.6 美国风险与收益的历史权衡，1926—2017 年
#import "../cf_common.typ": *

#fig(685, 479, {
  let x0 = 80
  let x1 = 600
  let ytop = 24
  let ybot = 400
  for v in range(0, 26, step: 5) {
    let y = ym(v, 0, 25, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 12, anchor: "east")
  }
  for v in range(0, 51, step: 10) {
    let x = xm(v, 0, 50, x0, x1)
    line(x, ytop, x, ybot, color: rgb("#d9d9d9"), w: 0.8)
    tc(x, ybot + 18, str(v) + "%", size: 12)
  }
  line(x0, ytop, x0, ybot, color: rgb("#7f7f7f"), w: 1)
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1)
  tc(28, 200, "历史平均收益率", size: 13, anchor: "west")
  tc(340, 458, "历史波动率（标准差）", size: 13)
  // 趋势线
  line(x0, ym(2.8, 0, 25, ytop, ybot), xm(50, 0, 50, x0, x1), ym(24.2, 0, 25, ytop, ybot), color: rgb("#1f1f1f"), w: 1.2, dash: "dashed")
  // 四个资产点
  let pts = ((3.3, 3.3, "国库券", 16, -28), (6.3, 6.3, "公司债券", 0, -30), (20.0, 12.0, "S&P500", 30, 6), (39.9, 18.7, "小盘股", 20, 16))
  for (vol, ret, lab, dx, dy) in pts {
    let x = xm(vol, 0, 50, x0, x1)
    let y = ym(ret, 0, 25, ytop, ybot)
    circ(x, y, 5.5, fill: rgb("#1f3864"), stroke: none)
    tc(x + dx, y + dy, lab, size: 12, anchor: "west")
  }
})
