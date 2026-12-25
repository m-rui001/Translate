// 图 3.14 按欧盟区域划分的电视广告支出（%）
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 574
#let u = 16.00 / W
#set page(width: 16.00cm, height: 7.80cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (65, 16, 843, 483)

#let ygrid = (16.0, 93.8, 171.7, 249.5, 327.3, 405.2, 483.0)
#let ylabels = ("60", "50", "40", "30", "20", "10", "0")
#let xticks = ((122.0, "1990"), (233.0, "1995"), (344.5, "2000"), (455.0, "2005"), (566.5, "2010"), (677.5, "2015"), (788.5, "2019"))

// 北欧 曲线像素坐标
#let d-blue = (
    (344, 474.6), (455, 319.5), (566, 321.5), (678, 319.5),
    (788, 351.5),
)
// 西北欧 曲线像素坐标
#let d-red = (
    (122, 308.5), (233, 288.5), (344, 273.5), (455, 276.5),
    (566, 293.5), (678, 297.0), (788, 326.5),
)
// 东欧 曲线像素坐标
#let d-yellow = (
    (122, 483.0), (233, 483.0), (344, 480.0), (455, 122.5),
    (566, 125.5), (678, 106.5), (788, 109.0),
)
// 南欧 曲线像素坐标
#let d-green = (
    (122, 158.5), (233, 85.0), (344, 132.5), (455, 127.5),
    (566, 120.5), (678, 102.5), (788, 104.5),
)

#canvas({
  let cols = (
    blue: rgb("#4c73b6"),
    red: rgb("#e43730"),
    yellow: rgb("#f6ba05"),
    green: rgb("#179c4d"),
  )
  frame(W, H, u, area, ygrid: ygrid, ylabels: ylabels, xticks: xticks,
        ysize: 25, xsize: 24, xlab: 497)
  // 曲线
  series(u, d-blue, cols.blue, width: 1.8pt, smooth: false)
  series(u, d-red, cols.red, width: 1.8pt, smooth: false)
  series(u, d-yellow, cols.yellow, width: 1.8pt, smooth: false)
  series(u, d-green, cols.green, width: 1.8pt, smooth: false)
  // 图例
  legend-line(u, (
    (890, 219, 63, rgb("#4c73b6"), "北欧"),
    (890, 274, 63, rgb("#e43730"), "西北欧"),
    (891, 330, 63, rgb("#f6ba05"), "东欧"),
    (890, 386, 63, rgb("#179c4d"), "南欧"),
  ), size: 24)
})
