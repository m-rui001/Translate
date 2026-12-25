// 图 5.5 每日/几乎每日使用不同媒体的 15 岁以上人口比例
// 由原图像素量取柱形位置与高度后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#set page(width: 16.00cm, height: 8.28cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let W = 1177
#let H = 609
#let u = 16.00 / W
#let area = (119, 20, 1150, 450)

#canvas({
  let cols = (
    blue: rgb("#457ab8"),
    red: rgb("#c14c4a"),
    green: rgb("#93b554"),
    purple: rgb("#796198"),
  )
  frame(W, H, u, area,
    ygrid: (20.0, 63.0, 106.0, 149.0, 192.0, 235.0, 278.0, 321.0, 364.0, 407.0, 450.0),
    ylabels: ("100", "90", "80", "70", "60", "50", "40", "30", "20", "10", "0"),
    xticks: (),
    ysize: 25, xsize: 24, xlab: 464)
  // blue 柱形
  bars(u, (
    (883, 72, 21, 377),
    (430, 107, 21, 342),
    (581, 154, 21, 295),
    (1034, 171, 21, 278),
    (279, 193, 21, 256),
    (128, 262, 21, 187),
    (732, 330, 21, 119),
  ), cols.blue)
  // red 柱形
  bars(u, (
    (910, 98, 22, 351),
    (457, 141, 21, 308),
    (608, 175, 21, 274),
    (155, 197, 21, 252),
    (1061, 201, 22, 248),
    (306, 227, 21, 222),
    (759, 360, 22, 89),
  ), cols.red)
  // green 柱形
  bars(u, (
    (938, 55, 21, 394),
    (485, 111, 21, 338),
    (1089, 171, 21, 278),
    (636, 175, 21, 274),
    (183, 197, 21, 252),
    (334, 214, 21, 235),
    (787, 313, 21, 136),
  ), cols.green)
  // purple 柱形
  bars(u, (
    (512, 102, 21, 347),
    (663, 120, 21, 329),
    (965, 154, 21, 295),
    (1116, 244, 21, 205),
    (361, 248, 21, 201),
    (210, 339, 21, 110),
    (814, 378, 21, 71),
  ), cols.purple)
  T(179.5, 464, u, "阅读纸质报刊", size: 19, anchor: "north")
  T(330.5, 464, u, "听广播", size: 19, anchor: "north")
  T(481.5, 464, u, "Watch TV on a TV set + via the Internet", size: 19, anchor: "north")
  T(632.5, 464, u, "Watch TV on a TV set", size: 19, anchor: "north")
  T(783.6, 464, u, "Watch TV via the Internet", size: 19, anchor: "north")
  T(934.6, 464, u, "使用互联网", size: 19, anchor: "north")
  T(1085.6, 464, u, "使用在线社交网络", size: 19, anchor: "north")
  T(22, 230, u, "Use everyday/almost everyday (%)", size: 22, anchor: "center", rot: -90deg)
})
