// 图 3.11 按欧盟区域划分的商业地面电视频道
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 571
#let u = 16.00 / W
#set page(width: 16.00cm, height: 7.76cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (65, 16, 843, 481)

#let ygrid = (16.0, 67.7, 119.3, 171.0, 222.7, 274.3, 326.0, 377.7, 429.3, 481.0)
#let ylabels = ("45", "40", "35", "30", "25", "20", "15", "10", "5", "0")
#let xticks = ((163.5, "2005"), (358.0, "2010"), (552.5, "2015"), (747.0, "2019"))

// 北欧 曲线像素坐标
#let d-blue = (
    (164, 471.8), (358, 479.5), (552, 211.5), (747, 333.0),
)
// 西北欧 曲线像素坐标
#let d-red = (
    (164, 469.5), (358, 360.5), (552, 302.5), (747, 354.5),
)
// 东欧 曲线像素坐标
#let d-yellow = (
    (164, 387.5), (358, 328.5), (552, 94.0), (747, 73.5),
)
// 南欧 曲线像素坐标
#let d-green = (
    (164, 434.5), (358, 238.0), (552, 178.5), (747, 168.5),
)

#canvas({
  let cols = (
    blue: rgb("#4c73b6"),
    red: rgb("#e43730"),
    yellow: rgb("#f6ba05"),
    green: rgb("#179c4d"),
  )
  frame(W, H, u, area, ygrid: ygrid, ylabels: ylabels, xticks: xticks,
        ysize: 25, xsize: 24, xlab: 495)
  // 曲线
  series(u, d-blue, cols.blue, width: 1.8pt, smooth: false)
  series(u, d-red, cols.red, width: 1.8pt, smooth: false)
  series(u, d-yellow, cols.yellow, width: 1.8pt, smooth: false)
  series(u, d-green, cols.green, width: 1.8pt, smooth: false)
  // 图例
  legend-line(u, (
    (890, 218, 63, rgb("#4c73b6"), "北欧"),
    (890, 273, 63, rgb("#e43730"), "西北欧"),
    (890, 329, 63, rgb("#f6ba05"), "东欧"),
    (890, 385, 63, rgb("#179c4d"), "南欧"),
  ), size: 24)
})
