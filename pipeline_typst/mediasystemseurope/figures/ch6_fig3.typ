// 图 6.3 电视日均观看时长（分钟）
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 672
#let u = 16.00 / W
#set page(width: 16.00cm, height: 9.14cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (59, 12, 1158, 612)

#let ygrid = (12.0, 87.0, 162.0, 237.0, 312.0, 387.0, 462.0, 537.0, 612.0)
#let ylabels = ("400", "350", "300", "250", "200", "150", "100", "50", "0")
#let xticks = ((139.0, "1990"), (295.5, "1995"), (452.5, "2000"), (609.0, "2005"), (766.5, "2010"), (923.0, "2015"), (1080.5, "2020"))

// 塞浦路斯 曲线像素坐标
#let d-blue = (
    (296, 324.0), (452, 345.5), (609, 368.0), (766, 299.0),
    (923, 220.5),
)
// 法国 曲线像素坐标
#let d-orange = (
    (139, 334.0), (296, 342.0), (452, 321.0), (609, 303.0),
    (766, 292.5), (923, 276.0), (1080, 269.0),
)
// 希腊 曲线像素坐标
#let d-grey = (
    (139, 340.0), (296, 319.0), (452, 325.0), (609, 245.0),
    (766, 202.0), (923, 208.0), (1080, 136.0),
)
// 意大利 曲线像素坐标
#let d-yellow = (
    (139, 325.0), (296, 293.0), (452, 304.0), (609, 257.0),
    (766, 243.0), (923, 231.0), (1080, 176.5),
)
// 葡萄牙 曲线像素坐标
#let d-lightblue = (
    (296, 321.0), (452, 346.0), (609, 297.0), (766, 300.0),
)
// 西班牙 曲线像素坐标
#let d-gr7 = (
    (139, 337.0), (296, 299.0), (452, 296.0), (609, 284.5),
    (766, 261.0), (923, 261.0), (1080, 257.0),
)
// Turkey 曲线像素坐标
#let d-navy = (
    (296, 312.0), (452, 300.0), (609, 288.0), (766, 267.0),
    (923, 247.0), (1080, 173.0),
)

#canvas({
  let cols = (
    blue: rgb("#3f69af"),
    orange: rgb("#e77931"),
    grey: rgb("#a5a5a5"),
    yellow: rgb("#f9bd04"),
    lightblue: rgb("#5292ca"),
    gr7: rgb("#69a749"),
    navy: rgb("#27487e"),
  )
  frame(W, H, u, area, ygrid: ygrid, ylabels: ylabels, xticks: xticks,
        ysize: 25, xsize: 24, xlab: 626)
  // 曲线
  series(u, d-blue, cols.blue, width: 1.8pt, smooth: false)
  series(u, d-orange, cols.orange, width: 1.8pt, smooth: false)
  series(u, d-grey, cols.grey, width: 1.8pt, smooth: false)
  series(u, d-yellow, cols.yellow, width: 1.8pt, smooth: false)
  series(u, d-lightblue, cols.lightblue, width: 1.8pt, smooth: false)
  series(u, d-gr7, cols.gr7, width: 1.8pt, smooth: false)
  series(u, d-navy, cols.navy, width: 1.8pt, smooth: false)
})
