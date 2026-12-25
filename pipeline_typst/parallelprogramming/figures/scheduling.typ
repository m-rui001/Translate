// =====================================================================
// 图 19.2  动态调度下的线程执行顺序
// 原图：pipeline_typst/parallelprogramming/figures/img/scheduling.png（10788×2235 px）
// 左：每个线程按任务编号依次领取；右：任务完成快的线程继续领取新任务。
// 纵轴为线程编号，横轴为时间；灰色方块上的数字是迭代/任务编号。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 181 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.71pt, lang: "en")

#let gb = rgb("#c9c9c9")

// 画一个任务块
#let task(x0, x1, y0, y1, n) = {
  rc(P(x0, y0), P(x1, y1), fill: gb, stroke: 0.71pt + rgb("#222222"))
  tx(P((x0 + x1) / 2, (y0 + y1) / 2), n, size: 12.36pt)
}

// 一对坐标轴：纵轴 Thread、横轴 Time
#let axes(x0, ybot) = {
  // 竖轴（向上空心箭头）
  ln(P(x0, ybot), P(x0, 6), thick: 0.71pt, arrow: true, scale: 0.6)
  ln(P(x0, ybot), P(x0 + 310, ybot), thick: 0.71pt, arrow: true, scale: 0.6)
  tx(P(x0 - 62, 78), "线程", size: 14.72pt)
  tx(P(x0 + 118, 170), "时间", size: 14.72pt)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 181), fill: white, stroke: none)

  // 左图
  axes(104, 149)
  let ly = ((34, 58), (65, 88), (94, 116), (121, 144))
  task(110, 287, 34, 58, "4")
  task(300, 324, 34, 58, "8")
  task(110, 330, 65, 88, "3")
  task(339, 388, 65, 88, "7")
  task(110, 370, 94, 116, "2")
  task(383, 485, 94, 116, "6")
  task(110, 414, 121, 144, "1")
  task(422, 560, 121, 144, "5")

  // 右图
  axes(649, 149)
  task(654, 823, 34, 58, "4")
  task(845, 976, 34, 58, "5")
  task(654, 874, 65, 88, "3")
  task(892, 976, 65, 88, "6")
  task(654, 912, 94, 116, "2")
  task(930, 976, 94, 116, "7")
  task(654, 946, 121, 144, "1")
  task(952, 976, 121, 144, "8")
})
