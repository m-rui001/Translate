// 图 3.3 获认证 B 型企业的数量（2007—2020 年增长柱状图）
#import "../cf_common.typ": *

#fig(685, 404, {
  let x0 = 68
  let x1 = 650
  let ytop = 40
  let ybot = 350
  tc(350, 18, "认证 B 型企业数量", size: 14)
  for v in range(0, 5001, step: 1000) {
    let y = ym(v, 0, 5000, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.7)
    tc(x0 - 8, y, str(v), size: 10.5, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  line(x0, ybot, x1, ybot, color: black, w: 1.2)
  // 2007—2020 数量近似（按原图增长趋势）
  let vals = (100, 350, 500, 650, 800, 1000, 1200, 1450, 1700, 2100, 2700, 3300, 3900, 4500)
  for i in range(vals.len()) {
    let cx = x0 + 18 + i * 40
    let yv = ym(vals.at(i), 0, 5000, ytop, ybot)
    rect(cx - 13, yv, 26, ybot - yv, fill: rgb("#4472c4"), stroke: none)
    tr(cx, ybot + 6, str(2007 + i), size: 10)
  }
})
