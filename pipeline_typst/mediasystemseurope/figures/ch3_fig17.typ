// 图 3.17 按欧盟区域划分的每日社交媒体用户比例
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 569
#let u = 16.00 / W
#set page(width: 16.00cm, height: 7.73cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (64, 16, 823, 478)

#let ygrid = (16.0, 82.0, 148.0, 214.0, 280.0, 346.0, 412.0, 478.0)
#let ylabels = ("7000.00%", "6000.00%", "5000.00%", "4000.00%", "3000.00%", "2000.00%", "1000.00%", "0.00%")
#let xticks = ((268.5, "2010"), (491.0, "2015"), (713.5, "2020"))

// 北欧 曲线像素坐标
#let d-blue = (
    (491, 247.0), (714, 161.5),
)
// 西北欧 曲线像素坐标
#let d-red = (
    (268, 341.5), (491, 217.0), (714, 99.5),
)
// 东欧 曲线像素坐标
#let d-yellow = (
    (268, 477.5), (491, 253.0), (714, 150.0),
)
// 南欧 曲线像素坐标
#let d-green = (
    (268, 365.5), (491, 227.0), (714, 119.5),
)

#canvas({
  let cols = (
    blue: rgb("#4c73b6"),
    red: rgb("#e43730"),
    yellow: rgb("#f6ba05"),
    green: rgb("#179c4d"),
  )
  frame(W, H, u, area, ygrid: ygrid, ylabels: ylabels, xticks: xticks,
        ysize: 25, xsize: 24, xlab: 492)
  // 曲线
  series(u, d-blue, cols.blue, width: 1.8pt, smooth: false)
  series(u, d-red, cols.red, width: 1.8pt, smooth: false)
  series(u, d-yellow, cols.yellow, width: 1.8pt, smooth: false)
  series(u, d-green, cols.green, width: 1.8pt, smooth: false)
  // 图例
  legend-line(u, (
    (870, 217, 63, rgb("#4c73b6"), "北欧"),
    (870, 272, 63, rgb("#e43730"), "西北欧"),
    (870, 327, 63, rgb("#f6ba05"), "东欧"),
    (870, 383, 63, rgb("#179c4d"), "南欧"),
  ), size: 24)
})
