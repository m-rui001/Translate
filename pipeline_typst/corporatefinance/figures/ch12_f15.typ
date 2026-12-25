// 图 12.15 公司与气候基准对齐的示意性示例（2015—2050 年排放强度情景）
#import "../cf_common.typ": *

#fig(685, 468, {
  let x0 = 60
  let x1 = 668
  let ytop = 112
  let ybot = 420
  for v in range(0, 1201, step: 200) {
    let y = ym(v, 0, 1200, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, str(v), size: 12, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: rgb("#7f7f7f"), w: 1)
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1)
  tc(24, 250, "公司活动的排放强度", size: 12, anchor: "west")
  tc(360, 456, "年份", size: 13)
  for yr in range(2015, 2051, step: 5) {
    tc(xm(yr, 2015, 2050, x0, x1), ybot + 18, str(yr), size: 11)
  }
  // 图例
  let lg(x, col, s, dash: none) = {
    if dash == none {
      rect(x, 8, 16, 16, fill: col, stroke: none)
    } else {
      line(x + 8, 16, x + 30, 16, color: col, w: 2.6, dash: dash)
    }
    tc(x + 36, 16, s, size: 10.5, anchor: "west")
  }
  lg(150, rgb("#f4a000"), "巴黎承诺")
  lg(310, rgb("#ffd933"), "2°C 情景")
  lg(455, rgb("#4daf4a"), "低于 2°C")
  line(160, 40, 186, 40, color: black, w: 2.4, dash: "dotted"); tc(192, 40, "A：公司路径始终未能与任何基准一致", size: 11, anchor: "west")
  line(160, 58, 186, 58, color: black, w: 2.4); tc(192, 58, "B：公司路径始终与低于 2°C 基准一致", size: 11, anchor: "west")
  line(160, 76, 186, 76, color: black, w: 2.4, dash: "dashed"); tc(192, 76, "C：公司路径最终与低于 2°C 基准一致", size: 11, anchor: "west")
  // 三个面积：自下而上 Stacked（Below 2、2 Degree、Paris Pledges）
  let yrs = (2015, 2020, 2025, 2030, 2035, 2040, 2045, 2050)
  let below = (600, 500, 410, 320, 250, 200, 165, 140)
  let two = (390, 330, 270, 210, 160, 115, 80, 50)
  let paris = (30, 28, 25, 22, 20, 18, 15, 12)
  // 三条堆叠边界
  let b1 = ()
  let b2 = ()
  let b3 = ()
  for i in range(yrs.len()) {
    let x = xm(yrs.at(i), 2015, 2050, x0, x1)
    let v1 = below.at(i)
    let v2 = v1 + two.at(i)
    let v3 = v2 + paris.at(i)
    b1.push((x, -ym(v1, 0, 1200, ytop, ybot)))
    b2.push((x, -ym(v2, 0, 1200, ytop, ybot)))
    b3.push((x, -ym(v3, 0, 1200, ytop, ybot)))
  }
  // 填充区域
  let fillarea(top, bottom, col) = {
    let ps = top + bottom.rev()
    draw.line(..ps, close: true, fill: col, stroke: none)
  }
  let base = ((x1, -ybot), (x0, -ybot))
  // Below 2（绿）
  draw.line(..(b1 + ((x1, -ybot), (x0, -ybot))), close: true, fill: rgb("#4daf4a"), stroke: none)
  // 2 Degrees（黄）：在 b1 与 b2 之间
  let yellow = b2 + b1.rev()
  draw.line(..yellow, close: true, fill: rgb("#ffd933"), stroke: none)
  // Paris Pledges（橙）：在 b2 与 b3 之间
  let orange = b3 + b2.rev()
  draw.line(..orange, close: true, fill: rgb("#f4a000"), stroke: none)
  // 路径 A（点线）：从 1200 线性下降到 600
  line(x0, ym(1200, 0, 1200, ytop, ybot), x1, ym(600, 0, 1200, ytop, ybot), color: black, w: 2.4, dash: "dotted")
  // 路径 B（实线）：从 600 下降到 100
  let bpath = ((2015, 600), (2030, 300), (2040, 220), (2050, 100))
  let bp = bpath.map(((a, b)) => (xm(a, 2015, 2050, x0, x1), -ym(b, 0, 1200, ytop, ybot)))
  draw.line(..bp, stroke: (paint: black, thickness: 3.6pt))
  // 路径 C（虚线）：从 1100 到 200
  let cpath = ((2015, 1100), (2030, 750), (2040, 420), (2050, 200))
  let cp = cpath.map(((a, b)) => (xm(a, 2015, 2050, x0, x1), -ym(b, 0, 1200, ytop, ybot)))
  draw.line(..cp, stroke: (paint: black, thickness: 3.2pt, dash: "dashed"))
})
