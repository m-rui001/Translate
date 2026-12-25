// 图 18.9 长期股东价值（Unilever 独立 DCF 65 与并入 Kraft Heinz 58）
#import "../cf_common.typ": *

#fig(685, 652, {
  let x0 = 62
  let x1 = 682
  let ytop = 84
  let ybot = 548
  for v in range(0, 71, step: 10) {
    let y = ym(v, 0, 70, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#d9d9d9"), w: 0.8)
    tc(x0 - 8, y, "€ " + str(v) + ".0", size: 13, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: rgb("#404040"), w: 1.4)
  line(x0, ybot, x1, ybot, color: rgb("#404040"), w: 1.4)
  let bars = ((172, 65, "€65", "联合利华独立 DCF 价值"), (472, 58, "€58", "联合利华并入卡夫亨氏后的 DCF 价值"))
  for (cx, v, txt, lab) in bars {
    let yv = ym(v, 0, 70, ytop, ybot)
    rect(cx - 84, yv, 168, ybot - yv, fill: rgb("#8faadc"), stroke: none)
    tc(cx, ybot - 30, txt, size: 20)
    let lines = lab.split("\n")
    for j in range(lines.len()) {
      tc(cx, ybot + 24 + j * 20, lines.at(j), size: 13.5)
    }
  }
  // 虚线参考与差值括号
  draw.line((172 + 84, -ym(65, 0, 70, ytop, ybot)), (472 - 84, -ym(65, 0, 70, ytop, ybot)), stroke: (paint: rgb("#4472c4"), thickness: 1.8pt, dash: "dashed"))
  draw.line((472 - 84, -ym(58, 0, 70, ytop, ybot)), (472 + 84, -ym(58, 0, 70, ytop, ybot)), stroke: (paint: rgb("#4472c4"), thickness: 1.8pt, dash: "dashed"))
  let br = ((478, 146), (488, 146), (488, 134), (498, 134), (498, 128), (512, 128), (512, 134), (522, 134), (522, 146), (532, 146))
  poly(br, stroke: 2, color: black)
  // 顶部说明框
  rect(204, 2, 470, 66, fill: white, stroke: 2, color: black)
  tb(439, 35, 440, [卡夫亨氏造成的长期财务价值毁损：每股 7 欧元], size: 16)
  line(560, 68, 550, 122, color: black, w: 1.8, arrow: true)
})
