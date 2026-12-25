// 图 15.6 过度乐观的管理者未看到公司陷入财务困境
#import "../cf_common.typ": *

#fig(685, 354, {
  let x0 = 70
  let x1 = 548
  let ytop = 14
  let ybot = 300
  tc(32, 156, "金额（欧元）", size: 14, anchor: "west")
  for v in range(0, 401, step: 50) {
    let y = ym(v, 0, 400, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#e0e0e0"), w: 0.8)
    tc(x0 - 8, y, str(v), size: 12, anchor: "east")
  }
  line(x0, ytop, x0, ybot, color: black, w: 1.2)
  line(x0, ybot, x1, ybot, color: black, w: 1.2)
  for i in range(1, 6) { tc(xm(i, 0.5, 5.5, x0, x1), ybot + 18, str(i), size: 12) }
  tc(310, 348, "年份", size: 14)
  // EBIT 实际
  let ebit = ((1, 380), (2, 230), (3, 290), (4, 130), (5, 76))
  let pts = ebit.map(((a, b)) => (xm(a, 0.5, 5.5, x0, x1), -ym(b, 0, 400, ytop, ybot)))
  draw.line(..pts, stroke: (paint: rgb("#4472c4"), thickness: 3.4pt))
  // 过度乐观管理者的 EBIT 预估（灰色虚线）
  let est = ((1, 380), (2, 280), (3, 360), (4, 215), (5, 155))
  let pts2 = est.map(((a, b)) => (xm(a, 0.5, 5.5, x0, x1), -ym(b, 0, 400, ytop, ybot)))
  draw.line(..pts2, stroke: (paint: rgb("#a6a6a6"), thickness: 3.2pt, dash: "dashed"))
  // 利息
  draw.line((xm(1, 0.5, 5.5, x0, x1), -ym(120, 0, 400, ytop, ybot)), (xm(5, 0.5, 5.5, x0, x1), -ym(120, 0, 400, ytop, ybot)), stroke: (paint: rgb("#ed7d31"), thickness: 3.2pt, dash: "dashed"))
  // 图例
  line(580, 108, 610, 108, color: rgb("#4472c4"), w: 3.4)
  tc(616, 108, "EBIT", size: 12, anchor: "west")
  line(580, 150, 610, 150, color: rgb("#ed7d31"), w: 3.2, dash: "dashed")
  tc(616, 150, "利息", size: 12, anchor: "west")
  line(580, 192, 610, 192, color: rgb("#a6a6a6"), w: 3.2, dash: "dashed")
  tc(616, 192, "EBIT 估计（按……）", size: 12, anchor: "west")
  tc(616, 210, "过度自信的管理者", size: 12, anchor: "west")
})
