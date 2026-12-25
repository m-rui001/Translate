// 图 3.7 按区域划分的欧洲主题频道发展（2010—2020）
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 571
#let u = 16.00 / W
#set page(width: 16.00cm, height: 7.76cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (81, 16, 843, 482)

#let ygrid = (16.0, 82.6, 149.1, 215.7, 282.3, 348.9, 415.4, 482.0)
#let ylabels = ("700", "600", "500", "400", "300", "200", "100", "0")
#let xticks = ((209.0, "2010"), (463.0, "2015"), (717.0, "2019"))

// 北欧 曲线像素坐标
#let d-blue = (
    (209, 217.5), (463, 243.0), (717, 423.0),
)
// 西北欧 曲线像素坐标
#let d-red = (
    (209, 190.5), (463, 134.5), (717, 320.0),
)
// 东欧 曲线像素坐标
#let d-yellow = (
    (209, 172.5), (463, 151.0), (717, 384.5),
)
// 南欧 曲线像素坐标
#let d-green = (
    (209, 121.0), (463, 99.0), (717, 358.5),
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
