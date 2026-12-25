// 图 3.8 按欧盟区域划分的每日电视收视时长（分钟）
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 571
#let u = 16.00 / W
#set page(width: 16.00cm, height: 7.76cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (80, 15, 843, 404)

#let ygrid = (15.0, 79.8, 144.7, 209.5, 274.3, 339.2, 404.0)
#let ylabels = ("300", "250", "200", "150", "100", "50", "0")
#let xticks = ((137.0, "1990"), (245.5, "1995"), (354.5, "2000"), (463.0, "2005"), (572.0, "2010"), (680.5, "2015"), (789.5, "2020"))

// 北欧 曲线像素坐标
#let d-blue = (
    (246, 248.5), (354, 238.5), (463, 235.5), (572, 198.5),
    (680, 217.5), (790, 267.5),
)
// 西北欧 曲线像素坐标
#let d-red = (
    (137, 187.0), (246, 212.5), (354, 210.5), (463, 178.5),
    (572, 174.5), (680, 196.5), (790, 207.0),
)
// 东欧 曲线像素坐标
#let d-yellow = (
    (463, 398.6), (572, 123.0), (680, 106.0), (790, 104.0),
)
// 南欧 曲线像素坐标
#let d-green = (
    (137, 191.5), (246, 173.5), (354, 184.5), (463, 149.5),
    (572, 127.5), (680, 101.5), (790, 82.0),
)

#canvas({
  let cols = (
    blue: rgb("#4c73b6"),
    red: rgb("#e43730"),
    yellow: rgb("#f6ba05"),
    green: rgb("#179c4d"),
  )
  frame(W, H, u, area, ygrid: ygrid, ylabels: ylabels, xticks: xticks,
        ysize: 25, xsize: 24, xlab: 418)
  // 曲线
  series(u, d-blue, cols.blue, width: 1.8pt, smooth: false)
  series(u, d-red, cols.red, width: 1.8pt, smooth: false)
  series(u, d-yellow, cols.yellow, width: 1.8pt, smooth: false)
  series(u, d-green, cols.green, width: 1.8pt, smooth: false)
  // 图例
  legend-line(u, (
    (890, 217, 63, rgb("#4c73b6"), "北欧"),
    (890, 273, 63, rgb("#e43730"), "西北欧"),
    (890, 328, 63, rgb("#f6ba05"), "东欧"),
    (890, 384, 63, rgb("#179c4d"), "南欧"),
  ), size: 24)
})
