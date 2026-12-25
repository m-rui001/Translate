// 图 7.4 广告支出变化（%）
// 由原图像素量取柱形位置与高度后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#set page(width: 16.00cm, height: 6.43cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let W = 1177
#let H = 473
#let u = 16.00 / W
#let area = (0, 150, 1177, 390)

#canvas({
  let cols = (
    red: rgb("#be242d"),
    yellow: rgb("#f5b903"),
  )
  frame(W, H, u, area,
    ygrid: (150,),
    ylabels: (),
    xticks: (),
    ysize: 25, xsize: 24, xlab: 400)
  // red 柱形
  bars(u, (
    (965, 174, 43, 49),
    (1072, 178, 42, 45),
    (7, 223, 42, 124),
    (113, 223, 42, 41),
    (220, 223, 42, 101),
    (326, 223, 42, 82),
    (433, 223, 42, 84),
    (539, 223, 43, 35),
    (646, 223, 42, 73),
    (752, 223, 43, 51),
    (859, 223, 42, 63),
  ), cols.red)
  // yellow 柱形
  bars(u, (
    (799, 153, 42, 70),
    (53, 223, 43, 85),
    (160, 223, 42, 7),
    (266, 223, 43, 115),
    (373, 223, 42, 99),
    (480, 223, 42, 148),
    (586, 223, 42, 14),
    (693, 223, 42, 138),
    (906, 223, 42, 44),
    (1012, 223, 42, 110),
    (1119, 223, 42, 12),
  ), cols.yellow)
  T(28.0, 353, u, "-46", size: 19, anchor: "north", fill: rgb("#262626"))
  T(134.0, 270, u, "-16", size: 19, anchor: "north", fill: rgb("#262626"))
  T(241.0, 330, u, "-38", size: 19, anchor: "north", fill: rgb("#262626"))
  T(347.0, 311, u, "-31", size: 19, anchor: "north", fill: rgb("#262626"))
  T(454.0, 313, u, "-31", size: 19, anchor: "north", fill: rgb("#262626"))
  T(560.5, 264, u, "-13", size: 19, anchor: "north", fill: rgb("#262626"))
  T(667.0, 302, u, "-28", size: 19, anchor: "north", fill: rgb("#262626"))
  T(773.5, 280, u, "-19", size: 19, anchor: "north", fill: rgb("#262626"))
  T(880.0, 292, u, "-24", size: 19, anchor: "north", fill: rgb("#262626"))
  T(986.5, 168, u, "18", size: 19, anchor: "south", fill: rgb("#262626"))
  T(1093.0, 172, u, "17", size: 19, anchor: "south", fill: rgb("#262626"))
  T(74.5, 314, u, "-32", size: 19, anchor: "north", fill: rgb("#262626"))
  T(181.0, 236, u, "-3", size: 19, anchor: "north", fill: rgb("#262626"))
  T(287.5, 344, u, "-43", size: 19, anchor: "north", fill: rgb("#262626"))
  T(394.0, 328, u, "-37", size: 19, anchor: "north", fill: rgb("#262626"))
  T(501.0, 377, u, "-56", size: 19, anchor: "north", fill: rgb("#262626"))
  T(607.0, 243, u, "-5", size: 19, anchor: "north", fill: rgb("#262626"))
  T(714.0, 367, u, "-52", size: 19, anchor: "north", fill: rgb("#262626"))
  T(820.0, 147, u, "26", size: 19, anchor: "south", fill: rgb("#262626"))
  T(927.0, 273, u, "-16", size: 19, anchor: "north", fill: rgb("#262626"))
  T(1033.0, 339, u, "-41", size: 19, anchor: "north", fill: rgb("#262626"))
  T(1140.0, 241, u, "-5", size: 19, anchor: "north", fill: rgb("#262626"))
  legend-line(u, (
    (20, 30, 16, cols.red, "Number of radio broadcasting enterprises (change 2008-2019, %)"),
    (20, 75, 16, cols.yellow, "Number of employees (change 2008-2019, %)"),
  ), size: 24)
})
