// 图 6.1 报纸日均发行量/成年人口（每千少数民族份数）
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 487
#let u = 16.00 / W
#set page(width: 16.00cm, height: 6.62cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (65, 13, 1161, 424)

#let ygrid = (13.0, 54.1, 95.2, 136.3, 177.4, 218.5, 259.6, 300.7, 341.8, 382.9, 424.0)
#let ylabels = ("200", "180", "160", "140", "120", "100", "80", "60", "40", "20", "0")
#let xticks = ((157.0, "1990"), (340.0, "1996"), (522.0, "2001"), (705.0, "2009"), (887.5, "2013"), (1070.5, "2017"))

// 塞浦路斯 曲线像素坐标
#let d-blue = (
    (157, 271.5), (340, 230.0), (522, 233.5), (705, 203.5),
    (888, 352.0), (1070, 401.0),
)
// 法国 曲线像素坐标
#let d-orange = (
    (157, 162.0), (340, 50.0), (522, 53.0), (705, 123.5),
    (888, 78.5), (1070, 245.0),
)
// 希腊 曲线像素坐标
#let d-grey = (
    (157, 261.8), (340, 263.5), (522, 256.5), (705, 186.0),
    (888, 277.6), (1070, 342.8),
)
// 意大利 曲线像素坐标
#let d-yellow = (
    (157, 182.0), (340, 204.3), (522, 162.0), (705, 231.5),
    (888, 231.5), (1070, 340.0),
)
// 葡萄牙 曲线像素坐标
#let d-lightblue = (
    (157, 342.4), (340, 227.0), (522, 237.9), (705, 302.3),
    (888, 351.4), (1070, 399.0),
)
// 西班牙 曲线像素坐标
#let d-gr7 = (
    (157, 265.0), (340, 208.0), (522, 177.5), (705, 220.5),
    (888, 286.5), (1070, 344.5),
)
// Turkey 曲线像素坐标
#let d-navy = (
    (340, 283.5), (522, 155.5), (705, 195.5), (888, 236.0),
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
        ysize: 25, xsize: 24, xlab: 438)
  // 曲线
  series(u, d-blue, cols.blue, width: 1.8pt, smooth: false)
  series(u, d-orange, cols.orange, width: 1.8pt, smooth: false)
  series(u, d-grey, cols.grey, width: 1.8pt, smooth: false)
  series(u, d-yellow, cols.yellow, width: 1.8pt, smooth: false)
  series(u, d-lightblue, cols.lightblue, width: 1.8pt, smooth: false)
  series(u, d-gr7, cols.gr7, width: 1.8pt, smooth: false)
  series(u, d-navy, cols.navy, width: 1.8pt, smooth: false)
})
