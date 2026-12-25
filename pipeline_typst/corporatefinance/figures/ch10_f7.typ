// 图 10.7 估值方法的足球场图（可比公司与现金流折现区间）
#import "../cf_common.typ": *

#fig(685, 273, {
  let x0 = 285
  let x1 = 680
  let ybase = 245
  // 坐标轴与刻度（$40–$90）
  for v in range(40, 91, step: 10) {
    let x = xm(v, 40, 90, x0, x1)
    line(x, 18, x, ybase, color: rgb("#d0d0d0"), w: 0.8)
    tc(x, 262, "$" + str(v), size: 12)
  }
  // 红色参考价虚线
  let xr = xm(57, 40, 90, x0, x1)
  line(xr, 2, xr, ybase, color: rgb("#ff0000"), w: 2, dash: "dashed")
  tc(xr, 14, "$57.0", size: 12, fill: rgb("#ff0000"), weight: "bold")
  // 标题
  tc(2, 14, "公开可比公司：", size: 13, anchor: "west", weight: "bold")
  tc(2, 158, "现金流折现：", size: 13, anchor: "west", weight: "bold")
  let navy = rgb("#333f8f")
  // 区间条：(标签, 低值, 高值, y)
  let rows = (
    ("2023 P/E", 55, 68, 30),
    ("2022 P/E", 58, 75, 66),
    ("2023 年 EV/EBITDA", 47.5, 68, 102),
    ("2022 年 EV/EBITDA", 43, 68, 138),
    ("9% 贴现率，8–12 倍终值倍数", 47, 77, 190),
    ("10% 贴现率，8–12 倍终值倍数", 44.5, 76, 226),
  )
  for (lab, lo, hi, cy) in rows {
    let xa = xm(lo, 40, 90, x0, x1)
    let xb = xm(hi, 40, 90, x0, x1)
    rect(xa, cy - 11, xb - xa, 22, fill: navy, stroke: none, radius: 3)
    tc(x0 - 10, cy, lab, size: 12, anchor: "east")
  }
})
