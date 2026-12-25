// 图 6.2 广播日均收听时长（分钟）
// 由原图像素逐点量取曲线坐标后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#let W = 1177
#let H = 683
#let u = 16.00 / W
#set page(width: 16.00cm, height: 9.28cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let area = (63, 12, 1161, 619)

#let ygrid = (12.0, 133.4, 254.8, 376.2, 497.6, 619.0)
#let ylabels = ("250", "200", "150", "100", "50", "0")
#let xticks = ((174.0, "2000"), (393.5, "2005"), (612.5, "2010"), (832.0, "2015"), (1052.5, "2020"))

// EU28 曲线像素坐标
#let d-blue = (
    (174, 184.0), (612, 221.0), (1052, 286.0),
)
// 法国 曲线像素坐标
#let d-orange = (
    (174, 153.0), (394, 168.0), (612, 195.0), (832, 272.0),
    (1052, 315.0),
)
// 希腊 曲线像素坐标
#let d-grey = (
    (174, 106.0), (1052, 139.0),
)
// 意大利 曲线像素坐标
#let d-yellow = (
    (174, 83.5), (832, 141.0),
)
// 马耳他 曲线像素坐标
#let d-lightblue = (
    (174, 184.5), (612, 218.0),
)
// 葡萄牙 曲线像素坐标
#let d-gr7 = (
    (174, 199.0), (394, 153.0), (612, 136.0), (832, 147.0),
)
// 西班牙 曲线像素坐标
#let d-navy = (
    (174, 92.0),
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
        ysize: 25, xsize: 24, xlab: 633)
  // 曲线
  series(u, d-blue, cols.blue, width: 1.8pt, smooth: false)
  series(u, d-orange, cols.orange, width: 1.8pt, smooth: false)
  series(u, d-grey, cols.grey, width: 1.8pt, smooth: false)
  series(u, d-yellow, cols.yellow, width: 1.8pt, smooth: false)
  series(u, d-lightblue, cols.lightblue, width: 1.8pt, smooth: false)
  series(u, d-gr7, cols.gr7, width: 1.8pt, smooth: false)
  series(u, d-navy, cols.navy, width: 1.8pt, smooth: false)
})
