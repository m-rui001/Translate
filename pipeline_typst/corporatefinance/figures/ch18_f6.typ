// 图 18.6 每股短期价值获取（Kraft Heinz 与出售股东的短期收益）
#import "../cf_common.typ": *

#fig(685, 495, {
  let x0 = 62
  let x1 = 682
  let ytop = 10
  let ybot = 424
  for v in range(0, 71, step: 10) {
    let y = ym(v, 0, 70, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, "€ " + str(v), size: 13, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: rgb("#404040"), w: 1.4)
  line(x0, ybot, x1, ybot, color: rgb("#404040"), w: 1.4)
  // 三根柱
  let bars = ((138, 40, "Unilever stock price - \n right before the bid"), (336, 47.5, "卡夫亨氏的出价"), (572, 66, "对卡夫亨氏的估计价值"))
  for (cx, v, lab) in bars {
    let yv = ym(v, 0, 70, ytop, ybot)
    rect(cx - 56, yv, 112, ybot - yv, fill: rgb("#8faadc"), stroke: none)
    let lines = lab.split("\n")
    for j in range(lines.len()) {
      tc(cx, ybot + 22 + j * 20, lines.at(j), size: 13.5)
    }
  }
  // 蓝色虚线参考
  draw.line((138 + 56, -ym(40, 0, 70, ytop, ybot)), (336 - 56, -ym(40, 0, 70, ytop, ybot)), stroke: (paint: rgb("#4472c4"), thickness: 1.6pt, dash: "dashed"))
  draw.line((336 - 56, -ym(47.5, 0, 70, ytop, ybot)), (572 - 56, -ym(47.5, 0, 70, ytop, ybot)), stroke: (paint: rgb("#4472c4"), thickness: 1.6pt, dash: "dashed"))
  draw.line((336 + 56, -ym(65, 0, 70, ytop, ybot)), (572 - 56, -ym(65, 0, 70, ytop, ybot)), stroke: (paint: rgb("#4472c4"), thickness: 1.6pt, dash: "dashed"))
  // 左侧标注框：价值获取 7
  rect(78, 94, 278, 82, fill: white, stroke: 2, color: black)
  tb(217, 135, 260, [出售股份的股东获取的价值：7 欧元], size: 16)
  let br1 = ((346, 300), (356, 300), (356, 284), (366, 284), (366, 276), (410, 276), (410, 284), (420, 284), (420, 300), (430, 300))
  poly(br1, stroke: 1.8, color: black)
  line(346, 300, 222, 312, color: black, w: 1.6, arrow: true)
  // 顶部标注框：Kraft Heinz 价值获取 19
  rect(180, 2, 340, 44, fill: white, stroke: 2, color: black)
  tb(350, 24, 320, [卡夫亨氏获取的价值：19 欧元], size: 16)
  let br2 = ((406, 118), (416, 118), (416, 100), (426, 100), (426, 98), (470, 98), (470, 100), (480, 100), (480, 118), (490, 118))
  poly(br2, stroke: 1.8, color: black)
  line(480, 98, 470, 120, color: black, w: 1.6, arrow: true)
})
