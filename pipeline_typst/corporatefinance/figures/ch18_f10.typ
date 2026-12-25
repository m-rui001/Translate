// 图 18.10 每股综合价值创造（毁损）：股东、社会、环境
#import "../cf_common.typ": *

#fig(685, 316, {
  let x0 = 62
  let x1 = 682
  let ytop = 8
  let ybot = 266
  // 纵轴 0 到 -40，向下增大
  for v in range(-40, 1, step: 5) {
    let y = ym(v, -40, 0, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.8)
    tc(x0 - 8, y, "€ " + str(v), size: 12, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: rgb("#404040"), w: 1.4)
  line(x0, ybot, x1, ybot, color: rgb("#404040"), w: 1.4)
  let bars = ((168, -6, "-€ 6", "长期股东价值创造"), (352, -22, "-€ 22", "社会价值创造"), (516, -8, "-€ 8", "环境价值创造"))
  for (cx, v, txt, lab) in bars {
    let y0 = ym(0, -40, 0, ytop, ybot)
    let yv = ym(v, -40, 0, ytop, ybot)
    rect(cx - 52, y0, 104, yv - y0, fill: rgb("#8faadc"), stroke: 1.2, color: rgb("#2f3e5c"))
    tc(cx, (y0 + yv) / 2, txt, size: 12, weight: "bold")
    tc(cx, ybot + 20, lab, size: 13)
  }
  // 右侧大括号与总计说明框
  let br = ((598, 22), (608, 22), (608, 200), (616, 200), (616, 42), (616, 210), (626, 210), (626, 20), (598, 20))
  poly(br, stroke: 2, color: black)
  rect(636, 70, 157, 108, fill: white, stroke: 1.6, color: black)
  tb(714, 124, 142, [若卡夫亨氏收购成功估计的总价值毁损：每股 36 欧元], size: 11.5)
})
