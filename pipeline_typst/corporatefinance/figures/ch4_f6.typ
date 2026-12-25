// 图 4.6 贴现率与风险溢价（政府债券、公司债券与股权的收益率构成）
#import "../cf_common.typ": *

#fig(685, 453, {
  let x0 = 48
  let x1 = 660
  let ytop = 20
  let ybot = 390
  // 绘图区浅灰底
  rect(x0, ytop, x1 - x0, ybot - ytop, fill: rgb("#e6e6e6"), stroke: none)
  for v in range(0, 8, step: 1) {
    let y = ym(v, 0, 7, ytop, ybot)
    tc(x0 - 6, y, str(v) + "%", size: 10.5, anchor: "east")
  }
  let zero = ym(0, 0, 7, ytop, ybot)
  line(x0, zero, x1, zero, color: rgb("#7f7f7f"), w: 1)
  // 三根堆叠柱
  let bar(cx, name, segs) = {
    let yy = zero
    for (v, col) in segs {
      let h = v / 7 * (ybot - ytop)
      yy -= h
      rect(cx - 48, yy, 96, h, fill: col, stroke: 0.8, color: rgb("#595959"))
    }
    tc(cx, zero + 18, name, size: 12)
  }
  bar(130, "政府债券", ((2, rgb("#8c8c8c")),))
  bar(345, "公司债券", ((2, rgb("#8c8c8c")), (2, white)))
  bar(560, "权益", ((2, rgb("#8c8c8c")), (4, rgb("#999999"))))
  // 图例
  rect(130, 424, 14, 12, fill: rgb("#8c8c8c"), stroke: 0.6, color: rgb("#595959"))
  tc(150, 430, "基准利率", size: 11, anchor: "west")
  rect(310, 424, 14, 12, fill: white, stroke: 0.6, color: rgb("#595959"))
  tc(330, 430, "公司债券风险溢价", size: 11, anchor: "west")
  rect(520, 424, 14, 12, fill: rgb("#999999"), stroke: 0.6, color: rgb("#595959"))
  tc(540, 430, "股权风险溢价", size: 11, anchor: "west")
})
