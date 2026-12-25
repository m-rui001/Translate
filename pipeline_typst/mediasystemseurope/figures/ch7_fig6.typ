// 图 7.6 2020 年每天或几乎每天收看电视的人口比例（%）
// 由原图像素量取柱形位置与高度后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#set page(width: 16.00cm, height: 5.38cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let W = 1177
#let H = 396
#let u = 16.00 / W
#let area = (0, 90, 1177, 386)

#canvas({
  let cols = (
    blue: rgb("#5387c3"),
    green: rgb("#6ea33e"),
  )
  frame(W, H, u, area,
    ygrid: (90,),
    ylabels: (),
    xticks: (),
    ysize: 25, xsize: 24, xlab: 400)
  // blue 柱形
  bars(u, (
    (7, 174, 49, 213),
    (112, 177, 50, 210),
    (217, 181, 50, 206),
    (323, 196, 50, 191),
    (428, 207, 50, 180),
    (534, 210, 50, 177),
    (639, 226, 50, 161),
    (745, 231, 50, 156),
    (850, 231, 50, 156),
    (956, 231, 50, 156),
    (1061, 243, 50, 144),
  ), cols.blue)
  // green 柱形
  bars(u, (
    (268, 342, 50, 45),
    (1006, 352, 49, 35),
    (1111, 352, 50, 35),
    (795, 357, 50, 30),
    (57, 359, 50, 28),
    (584, 359, 50, 28),
    (373, 363, 50, 24),
    (690, 363, 49, 24),
    (900, 366, 50, 21),
    (479, 371, 49, 16),
    (162, 375, 50, 12),
  ), cols.green)
  T(31.5, 168, u, "90", size: 19, anchor: "south", fill: rgb("#262626"))
  T(137.0, 171, u, "89", size: 19, anchor: "south", fill: rgb("#262626"))
  T(242.0, 175, u, "87", size: 19, anchor: "south", fill: rgb("#262626"))
  T(348.0, 190, u, "81", size: 19, anchor: "south", fill: rgb("#262626"))
  T(453.0, 201, u, "76", size: 19, anchor: "south", fill: rgb("#262626"))
  T(559.0, 204, u, "75", size: 19, anchor: "south", fill: rgb("#262626"))
  T(664.0, 220, u, "68", size: 19, anchor: "south", fill: rgb("#262626"))
  T(770.0, 225, u, "66", size: 19, anchor: "south", fill: rgb("#262626"))
  T(875.0, 225, u, "66", size: 19, anchor: "south", fill: rgb("#262626"))
  T(981.0, 225, u, "66", size: 19, anchor: "south", fill: rgb("#262626"))
  T(1086.0, 237, u, "61", size: 19, anchor: "south", fill: rgb("#262626"))
  T(82.0, 353, u, "12", size: 19, anchor: "south", fill: rgb("#262626"))
  T(187.0, 369, u, "5", size: 19, anchor: "south", fill: rgb("#262626"))
  T(293.0, 336, u, "19", size: 19, anchor: "south", fill: rgb("#262626"))
  T(398.0, 357, u, "10", size: 19, anchor: "south", fill: rgb("#262626"))
  T(503.5, 365, u, "7", size: 19, anchor: "south", fill: rgb("#262626"))
  T(609.0, 353, u, "12", size: 19, anchor: "south", fill: rgb("#262626"))
  T(714.5, 357, u, "10", size: 19, anchor: "south", fill: rgb("#262626"))
  T(820.0, 351, u, "13", size: 19, anchor: "south", fill: rgb("#262626"))
  T(925.0, 360, u, "9", size: 19, anchor: "south", fill: rgb("#262626"))
  T(1030.5, 346, u, "15", size: 19, anchor: "south", fill: rgb("#262626"))
  T(1136.0, 346, u, "15", size: 19, anchor: "south", fill: rgb("#262626"))
  legend-line(u, (
    (320, 26, 16, cols.blue, "通过电视机"),
    (650, 26, 16, cols.green, "通过互联网"),
  ), size: 24)
})
