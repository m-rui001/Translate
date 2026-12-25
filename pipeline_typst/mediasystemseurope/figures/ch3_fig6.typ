// 图 3.6 按欧盟区域划分的广播收听时长（分钟）
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 567
#let u = 16.00 / W
#set page(width: 16.00cm, height: 7.71cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (80, 14, 841, 477)

#let ygrid = (14.0, 106.6, 199.2, 291.8, 384.4, 477.0)
#let ylabels = ("250", "200", "150", "100", "50", "0")
#let xticks = ((145.0, "1995"), (271.5, "2000"), (398.0, "2005"), (524.5, "2010"), (652.0, "2014"), (778.5, "2020"))

// EU28 曲线像素坐标
#let d-blue = (
    (145, 145.5), (272, 137.0), (398, 463.6), (524, 204.5),
    (652, 214.5), (778, 221.5),
)
// 北欧 曲线像素坐标
#let d-red = (
    (145, 131.5), (272, 149.5), (398, 156.5), (524, 220.5),
    (652, 247.5), (778, 262.5),
)
// Western 曲线像素坐标
#let d-yellow = (
    (145, 202.0), (272, 126.5), (398, 78.5), (524, 470.0),
    (652, 142.0), (778, 154.0),
)
// 中东欧 曲线像素坐标
#let d-green = (
    (398, 472.0), (524, 149.0), (652, 176.5), (778, 127.0),
)
// 东北欧 曲线像素坐标
#let d-orange = (
    (145, 477.0), (272, 477.0), (398, 477.0), (524, 474.5),
    (652, 135.0), (778, 177.0),
)
// 南欧 曲线像素坐标
#let d-cyan = (
    (145, 108.5), (272, 176.5), (398, 151.5), (524, 201.0),
    (652, 196.5), (778, 241.0),
)

#canvas({
  let cols = (
    blue: rgb("#4c73b6"),
    red: rgb("#e43730"),
    yellow: rgb("#f6ba05"),
    green: rgb("#179c4d"),
    orange: rgb("#ea6822"),
    cyan: rgb("#0babc9"),
  )
  frame(W, H, u, area, ygrid: ygrid, ylabels: ylabels, xticks: xticks,
        ysize: 25, xsize: 24, xlab: 491)
  // 曲线
  series(u, d-blue, cols.blue, width: 1.8pt, smooth: false)
  series(u, d-red, cols.red, width: 1.8pt, smooth: false)
  series(u, d-yellow, cols.yellow, width: 1.8pt, smooth: false)
  series(u, d-green, cols.green, width: 1.8pt, smooth: false)
  series(u, d-orange, cols.orange, width: 1.8pt, smooth: false)
  series(u, d-cyan, cols.cyan, width: 1.8pt, smooth: false)
  // 图例
  legend-line(u, (
    (887, 159, 63, rgb("#4c73b6"), "EU28"),
    (887, 215, 63, rgb("#e43730"), "北欧"),
    (887, 270, 63, rgb("#f6ba05"), "Western"),
    (887, 326, 63, rgb("#179c4d"), "中东欧"),
    (887, 381, 63, rgb("#ea6822"), "东北欧"),
    (887, 436, 63, rgb("#0babc9"), "南欧"),
  ), size: 24)
})
