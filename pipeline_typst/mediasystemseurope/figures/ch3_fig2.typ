// 图 3.2 按欧盟区域划分的日报（付费）种数
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 578
#let u = 16.00 / W
#set page(width: 16.00cm, height: 7.86cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (83, 14, 830, 493)

#let ygrid = (14.0, 93.8, 173.7, 253.5, 333.3, 413.2, 493.0)
#let ylabels = ("120", "100", "80", "60", "40", "20", "0")
#let xticks = ((138.5, "1990"), (245.0, "1995"), (350.5, "2000"), (457.0, "2005"), (564.0, "2010"), (671.0, "2015"), (777.0, "2017"))

// 北欧 曲线像素坐标
#let d-blue = (
    (138, 200.5), (245, 228.5), (350, 232.5), (457, 244.5),
    (564, 253.5), (671, 265.5), (777, 274.5),
)
// 西北欧 曲线像素坐标
#let d-red = (
    (138, 115.5), (245, 144.5), (350, 164.5), (457, 169.5),
    (564, 188.0), (671, 96.5), (777, 110.0),
)
// 东欧 曲线像素坐标
#let d-yellow = (
    (138, 357.5), (245, 377.5), (350, 356.5), (457, 368.5),
    (564, 349.5), (671, 351.5), (777, 374.0),
)
// 南欧 曲线像素坐标
#let d-green = (
    (138, 226.5), (245, 294.0), (350, 251.5), (457, 269.5),
    (564, 277.0), (671, 178.5), (777, 183.5),
)

#canvas({
  let cols = (
    blue: rgb("#4c73b6"),
    red: rgb("#e43730"),
    yellow: rgb("#f6ba05"),
    green: rgb("#179c4d"),
  )
  frame(W, H, u, area, ygrid: ygrid, ylabels: ylabels, xticks: xticks,
        ysize: 25, xsize: 24, xlab: 507)
  // 曲线
  series(u, d-blue, cols.blue, width: 1.8pt, smooth: false)
  series(u, d-red, cols.red, width: 1.8pt, smooth: false)
  series(u, d-yellow, cols.yellow, width: 1.8pt, smooth: false)
  series(u, d-green, cols.green, width: 1.8pt, smooth: false)
  // 图例
  legend-line(u, (
    (877, 226, 63, rgb("#4c73b6"), "北欧"),
    (877, 278, 63, rgb("#e43730"), "西北欧"),
    (877, 330, 63, rgb("#f6ba05"), "东欧"),
    (877, 383, 63, rgb("#179c4d"), "南欧"),
  ), size: 24)
})
