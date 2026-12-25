// 图 19.11 以公司价值的看涨期权表示的股权价值
#import "../cf_common.typ": *

#fig(685, 343, {
  let x0 = 68
  let x1 = 628
  let ytop = 28
  let ybot = 296
  tc(348, 14, "股权的看涨价值", size: 15)
  for v in range(0, 36, step: 5) {
    let y = ym(v, 0, 35, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e6e6e6"), w: 0.7)
    tc(x0 - 6, y, str(v), size: 10, anchor: "east")
  }
  for v in range(0, 36, step: 1) {
    let x = xm(v, 0, 35, x0, x1)
    if v > 0 { tc(x, ybot + 16, str(v), size: 9.5) }
  }
  line(x0, ytop, x0, ybot, color: rgb("#7f7f7f"), w: 1)
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1)
  tc(x0 + 4, ybot + 16, "0", size: 9.5)
  draw.content((20, -(ytop + (ybot - ytop) / 2)), text(size: 9.5pt, rotate(-90deg, reflow: true)[权益的偿付]), anchor: "center")
  tc((x0 + x1) / 2, ybot + 34, "标的资产价值：公司价值", size: 11)
  // 看涨期权收益折线
  line(x0, ym(0, 0, 35, ytop, ybot), xm(5, 0, 35, x0, x1), ym(0, 0, 35, ytop, ybot), color: rgb("#4472c4"), w: 2.8)
  line(xm(5, 0, 35, x0, x1), ym(0, 0, 35, ytop, ybot), xm(35, 0, 35, x0, x1), ym(30, 0, 35, ytop, ybot), color: rgb("#4472c4"), w: 2.8)
  // 关键点
  let p5 = xm(5, 0, 35, x0, x1)
  let p20 = xm(20, 0, 35, x0, x1)
  let y15 = ym(15, 0, 35, ytop, ybot)
  circ(p5, ym(0, 0, 35, ytop, ybot), 7, fill: rgb("#e03020"), stroke: none)
  circ(p20, y15, 7.5, fill: rgb("#00b050"), stroke: none)
  circ(p20, ym(0, 0, 35, ytop, ybot), 6.5, fill: rgb("#ffd966"), stroke: none)
  draw.line((p20, -y15), (p20, -ym(0, 0, 35, ytop, ybot)), stroke: (paint: rgb("#404040"), thickness: 1.2pt, dash: "dashed"))
  // 绿色说明框
  rect(212, 26, 244, 88, fill: rgb("#00b050"), stroke: none)
  tb(334, 70, 230, [公司当前价值为 20、行权价（债务价值）为 5 时的权益价值], size: 12, fill: white)
  poly(((352, 114), (372, 114), (356, 132)), fill: rgb("#00b050"), stroke: none, close: true)
  line(360, 130, p20 - 4, y15 - 10, color: rgb("#00b050"), w: 2)
})
