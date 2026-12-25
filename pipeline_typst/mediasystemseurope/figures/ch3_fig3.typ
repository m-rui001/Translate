// 图 3.3 按欧盟区域划分的报刊（报纸）广告支出占比（%）
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 571
#let u = 16.00 / W
#set page(width: 16.00cm, height: 7.76cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (65, 16, 843, 482)

#let ygrid = (16.0, 74.2, 132.5, 190.8, 249.0, 307.2, 365.5, 423.8, 482.0)
#let ylabels = ("80", "70", "60", "50", "40", "30", "20", "10", "0")
#let xticks = ((122.0, "1990"), (233.0, "1995"), (344.5, "2000"), (455.0, "2005"), (566.5, "2010"), (677.5, "2015"), (788.5, "2019"))

// 北欧 曲线像素坐标
#let d-blue = (
    (122, 88.5), (233, 178.5), (344, 171.5), (455, 197.0),
    (566, 264.0), (678, 336.0), (788, 402.0),
)
// 西北欧 曲线像素坐标
#let d-red = (
    (122, 266.0), (233, 260.0), (344, 247.5), (455, 248.5),
    (566, 271.0), (678, 330.5), (788, 366.5),
)
// 东欧 曲线像素坐标
#let d-yellow = (
    (122, 480.0), (233, 265.0), (344, 349.0), (455, 369.5),
    (566, 394.5), (678, 428.5), (788, 449.0),
)
// 南欧 曲线像素坐标
#let d-green = (
    (122, 270.0), (233, 372.5), (344, 352.5), (455, 362.5),
    (566, 366.0), (678, 410.0), (788, 441.5),
)

#canvas({
  let cols = (
    blue: rgb("#4c73b6"),
    red: rgb("#e43730"),
    yellow: rgb("#f6ba05"),
    green: rgb("#179c4d"),
  )
  frame(W, H, u, area, ygrid: ygrid, ylabels: ylabels, xticks: xticks,
        ysize: 25, xsize: 24, xlab: 496)
  // 曲线
  series(u, d-blue, cols.blue, width: 1.8pt, smooth: false)
  series(u, d-red, cols.red, width: 1.8pt, smooth: false)
  series(u, d-yellow, cols.yellow, width: 1.8pt, smooth: false)
  series(u, d-green, cols.green, width: 1.8pt, smooth: false)
  // 图例
  legend-line(u, (
    (890, 218, 63, rgb("#4c73b6"), "北欧"),
    (891, 274, 63, rgb("#e43730"), "西北欧"),
    (890, 330, 63, rgb("#f6ba05"), "东欧"),
    (890, 385, 63, rgb("#179c4d"), "南欧"),
  ), size: 24)
})
