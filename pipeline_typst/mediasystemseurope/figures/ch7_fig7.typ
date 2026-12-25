// 图 7.7 2020 年使用社交媒体的人口比例（%）
// 由原图像素量取柱形位置与高度后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#set page(width: 16.00cm, height: 9.52cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let W = 1177
#let H = 700
#let u = 16.00 / W
#let area = (0, 270, 1177, 625)

#canvas({
  let cols = (
    lightblue: rgb("#67b1e0"),
    blue: rgb("#418ec9"),
    navy: rgb("#006db3"),
    orange: rgb("#da6f3a"),
  )
  frame(W, H, u, area,
    ygrid: (270,),
    ylabels: (),
    xticks: (),
    ysize: 25, xsize: 24, xlab: 640)
  // lightblue 柱形
  bars(u, (
    (231, 330, 86, 295),
    (25, 332, 86, 293),
    (334, 342, 87, 283),
    (541, 349, 86, 276),
    (128, 358, 86, 267),
    (438, 378, 86, 247),
    (1057, 388, 86, 237),
    (850, 394, 86, 231),
    (953, 394, 87, 231),
    (644, 403, 86, 222),
    (747, 407, 86, 218),
  ), cols.lightblue)
  // blue 柱形
  bars(u, (
    (25, 317, 86, 308),
    (231, 330, 86, 295),
    (438, 378, 86, 247),
    (747, 381, 86, 244),
    (851, 400, 85, 225),
    (129, 401, 85, 224),
    (644, 403, 86, 222),
    (954, 407, 85, 218),
    (1057, 412, 85, 213),
    (335, 427, 85, 198),
    (541, 446, 85, 179),
  ), cols.blue)
  // navy 柱形
  bars(u, (
    (25, 317, 86, 15),
    (232, 330, 85, 25),
    (128, 336, 86, 22),
    (335, 343, 85, 35),
    (541, 349, 85, 41),
    (438, 378, 85, 16),
    (747, 381, 86, 26),
    (1057, 388, 85, 25),
    (644, 391, 86, 12),
    (851, 394, 85, 6),
    (954, 394, 85, 13),
  ), cols.navy)
  // orange 柱形
  bars(u, (
    (25, 304, 86, 12),
    (128, 304, 86, 32),
    (232, 304, 85, 25),
    (335, 304, 85, 38),
    (541, 304, 85, 45),
    (438, 310, 85, 68),
    (747, 310, 86, 71),
    (851, 310, 85, 84),
    (954, 313, 85, 81),
    (1057, 313, 85, 74),
    (644, 326, 86, 64),
  ), cols.orange)
  T(68.0, 637, u, "LT", size: 26, anchor: "north")
  T(171.1, 637, u, "EE", size: 26, anchor: "north")
  T(274.2, 637, u, "LV", size: 26, anchor: "north")
  T(377.5, 637, u, "SI", size: 26, anchor: "north")
  T(480.8, 637, u, "SK", size: 26, anchor: "north")
  T(583.6, 637, u, "CZ", size: 26, anchor: "north")
  T(687.0, 637, u, "BG", size: 26, anchor: "north")
  T(790.0, 637, u, "HR", size: 26, anchor: "north")
  T(893.4, 637, u, "RO", size: 26, anchor: "north")
  T(996.5, 637, u, "HU", size: 26, anchor: "north")
  T(1099.6, 637, u, "PL", size: 26, anchor: "north")
  T(68.0, 480.5, u, "77", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(171.0, 493.5, u, "70", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(274.0, 479.5, u, "67", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(377.5, 485.5, u, "62", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(481.0, 503.5, u, "59", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(584.0, 489.0, u, "56", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(687.0, 516.0, u, "56", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(790.0, 518.0, u, "54", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(893.0, 511.5, u, "53", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(996.5, 511.5, u, "51", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(1100.0, 508.5, u, "47", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(68.0, 473.0, u, "14", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(171.5, 515.0, u, "13", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(274.0, 479.5, u, "17", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(377.5, 528.0, u, "15", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(481.0, 503.5, u, "13", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(583.5, 537.5, u, "17", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(687.0, 516.0, u, "13", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(790.0, 505.0, u, "14", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(893.5, 514.5, u, "14", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(996.5, 518.0, u, "13", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(1099.5, 520.5, u, "19", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(68.0, 326.5, u, "5", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(171.0, 349.0, u, "7", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(274.5, 344.5, u, "8", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(377.5, 362.5, u, "11", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(480.5, 388.0, u, "5", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(583.5, 371.5, u, "13", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(687.0, 399.0, u, "4", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(790.0, 396.0, u, "8", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(893.5, 399.0, u, "7", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(996.5, 402.5, u, "11", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(1099.5, 402.5, u, "8", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(68.0, 312.0, u, "4", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(171.0, 322.0, u, "10", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(274.5, 318.5, u, "8", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(377.5, 325.0, u, "12", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(480.5, 346.0, u, "21", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(583.5, 328.5, u, "14", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(687.0, 360.0, u, "20", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(790.0, 347.5, u, "22", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(893.5, 354.0, u, "26", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(996.5, 355.5, u, "25", size: 19, anchor: "center", fill: rgb("#ffffff"))
  T(1099.5, 352.0, u, "23", size: 19, anchor: "center", fill: rgb("#ffffff"))
  legend-line(u, (
    (350, 22, 14, cols.lightblue, "每天"),
    (645, 22, 14, cols.blue, "2-3 times weekly"),
    (350, 62, 14, cols.navy, "2-3 times a month"),
    (650, 62, 14, cols.orange, "从不"),
  ), size: 24)
})
