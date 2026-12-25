// 图 15.4 一家公司陷入财务困境的例子（EBIT 低于利息支出）
#import "../cf_common.typ": *

#fig(685, 331, {
  let x0 = 70
  let x1 = 548
  let ytop = 14
  let ybot = 280
  tc(32, 150, "金额（欧元）", size: 14, anchor: "west")
  for v in range(0, 401, step: 50) {
    let y = ym(v, 0, 400, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.8)
    tc(x0 - 8, y, str(v), size: 12, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  line(x0, ybot, x1, ybot, color: black, w: 1.2)
  for i in range(1, 6) {
    tc(xm(i, 0.5, 5.5, x0, x1), ybot + 18, str(i), size: 12)
  }
  tc(310, 324, "年份", size: 14)
  // EBIT 折线
  let ebit = ((1, 380), (2, 230), (3, 290), (4, 130), (5, 76))
  let pts = ebit.map(((a, b)) => (xm(a, 0.5, 5.5, x0, x1), -ym(b, 0, 400, ytop, ybot)))
  draw.line(..pts, stroke: (paint: rgb("#4472c4"), thickness: 3.4pt))
  circ(xm(4, 0.5, 5.5, x0, x1), ym(130, 0, 400, ytop, ybot), 4.5, fill: rgb("#4472c4"), stroke: none)
  // 利息支出虚线
  draw.line((xm(1, 0.5, 5.5, x0, x1), -ym(120, 0, 400, ytop, ybot)), (xm(5, 0.5, 5.5, x0, x1), -ym(120, 0, 400, ytop, ybot)), stroke: (paint: rgb("#ed7d31"), thickness: 3.2pt, dash: "dashed"))
  // 图例
  line(580, 130, 610, 130, color: rgb("#4472c4"), w: 3.4)
  tc(616, 130, "EBIT", size: 13, anchor: "west")
  line(580, 176, 610, 176, color: rgb("#ed7d31"), w: 3.2, dash: "dashed")
  tc(616, 176, "利息", size: 13, anchor: "west")
})
