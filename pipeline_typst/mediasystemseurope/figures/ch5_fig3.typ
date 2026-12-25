// 图 5.3 公共电视每日触达率（占人口百分比）
// 由原图像素量取柱形位置与高度后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#set page(width: 16.00cm, height: 9.33cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let W = 1177
#let H = 686
#let u = 16.00 / W
#let area = (76, 90, 1100, 605)

#canvas({
  let cols = (
    blue: rgb("#457ab8"),
    red: rgb("#c14c4a"),
    green: rgb("#93b554"),
  )
  frame(W, H, u, area,
    ygrid: (90,),
    ylabels: (),
    xticks: (),
    ysize: 25, xsize: 24, xlab: 620)
  // blue 柱形
  bars(u, (
    (365, 161, 30, 443),
    (654, 167, 30, 437),
    (942, 189, 31, 415),
    (76, 195, 31, 409),
  ), cols.blue)
  // red 柱形
  bars(u, (
    (135, 172, 31, 432),
    (424, 178, 31, 426),
    (713, 195, 30, 409),
    (1002, 195, 30, 409),
  ), cols.red)
  // green 柱形
  bars(u, (
    (483, 218, 31, 386),
    (195, 282, 31, 322),
    (1061, 282, 31, 322),
    (772, 288, 31, 316),
  ), cols.green)
  T(150.8, 619, u, "丹麦", size: 23, anchor: "north")
  T(439.3, 619, u, "芬兰", size: 23, anchor: "north")
  T(728.2, 619, u, "瑞典", size: 23, anchor: "north")
  T(1017.0, 619, u, "挪威", size: 23, anchor: "north")
  T(91.5, 189, u, "71", size: 19, anchor: "south", fill: rgb("#262626"))
  T(380.0, 155, u, "77", size: 19, anchor: "south", fill: rgb("#262626"))
  T(669.0, 161, u, "76", size: 19, anchor: "south", fill: rgb("#262626"))
  T(957.5, 183, u, "72", size: 19, anchor: "south", fill: rgb("#262626"))
  T(150.5, 166, u, "75", size: 19, anchor: "south", fill: rgb("#262626"))
  T(439.5, 172, u, "74", size: 19, anchor: "south", fill: rgb("#262626"))
  T(728.0, 189, u, "71", size: 19, anchor: "south", fill: rgb("#262626"))
  T(1017.0, 189, u, "71", size: 19, anchor: "south", fill: rgb("#262626"))
  T(210.5, 276, u, "56", size: 19, anchor: "south", fill: rgb("#262626"))
  T(498.5, 212, u, "67", size: 19, anchor: "south", fill: rgb("#262626"))
  T(787.5, 282, u, "55", size: 19, anchor: "south", fill: rgb("#262626"))
  T(1076.5, 276, u, "56", size: 19, anchor: "south", fill: rgb("#262626"))
  legend-line(u, (
    (445, 22, 16, cols.blue, "2000"),
    (549, 22, 16, cols.red, "2010"),
    (654, 22, 16, cols.green, "2020"),
  ), size: 24)
})
