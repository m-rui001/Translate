// 图 3.12 按欧盟区域划分的付费电视订户总数（千户）
// 由原图像素量取柱形位置与高度后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#set page(width: 16.00cm, height: 7.79cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let W = 1177
#let H = 573
#let u = 16.00 / W
#let area = (144, 16, 883, 482)

#canvas({
  let cols = (
    blue: rgb("#4c73b6"),
    red: rgb("#e43730"),
    yellow: rgb("#f6ba05"),
  )
  frame(W, H, u, area,
    ygrid: (16.0, 109.2, 202.4, 295.6, 388.8, 482.0),
    ylabels: ("2500", "2000", "1500", "1000", "500", "0"),
    xticks: ((218.5, "1990"), (366.0, "1995"), (514.0, "2010"), (662.0, "2015"), (810.0, "2019")),
    ysize: 25, xsize: 24, xlab: 500)
  // red 柱形（仅 1990 与 1995 年有明显柱高）
  bars(u, (
    (203, 439, 30, 42),
    (351, 79, 30, 402),
  ), cols.red)
  // 图例色块（与原图一致）
  bars(u, ((935, 241, 14, 14),), cols.blue)
  bars(u, ((935, 297, 14, 14),), cols.red)
  bars(u, ((935, 353, 14, 14),), cols.yellow)
  T(961, 248, u, "北欧", size: 24, anchor: "west", weight: "bold")
  T(961, 304, u, "西北欧", size: 24, anchor: "west", weight: "bold")
  T(961, 359, u, "南欧", size: 24, anchor: "west", weight: "bold")
})
