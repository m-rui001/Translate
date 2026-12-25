// 图 5.6 各国付费在线新闻的份额
// 由原图像素量取柱形位置与高度后手写 CeTZ 绘制（中文注释、像素坐标系）
#import "_charts.typ": *

#set page(width: 16.00cm, height: 9.42cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"))
#let W = 1177
#let H = 693
#let u = 16.00 / W
#let area = (154, 60, 1147, 610)

#canvas({
  let cols = (
    blue: rgb("#457ab8"),
    red: rgb("#c14c4a"),
  )
  backdrop(W, H, u)
  draw.line(p(154, 60, u), p(154, 610, u), stroke: (paint: grid-col, thickness: 0.55pt))
  T(154, 618, u, "0", size: 23, anchor: "north")
  draw.line(p(264, 60, u), p(264, 610, u), stroke: (paint: grid-col, thickness: 0.55pt))
  T(264, 618, u, "5", size: 23, anchor: "north")
  draw.line(p(375, 60, u), p(375, 610, u), stroke: (paint: grid-col, thickness: 0.55pt))
  T(375, 618, u, "10", size: 23, anchor: "north")
  draw.line(p(485, 60, u), p(485, 610, u), stroke: (paint: grid-col, thickness: 0.55pt))
  T(485, 618, u, "15", size: 23, anchor: "north")
  draw.line(p(596, 60, u), p(596, 610, u), stroke: (paint: grid-col, thickness: 0.55pt))
  T(596, 618, u, "20", size: 23, anchor: "north")
  draw.line(p(706, 60, u), p(706, 610, u), stroke: (paint: grid-col, thickness: 0.55pt))
  T(706, 618, u, "25", size: 23, anchor: "north")
  draw.line(p(816, 60, u), p(816, 610, u), stroke: (paint: grid-col, thickness: 0.55pt))
  T(816, 618, u, "30", size: 23, anchor: "north")
  draw.line(p(927, 60, u), p(927, 610, u), stroke: (paint: grid-col, thickness: 0.55pt))
  T(927, 618, u, "35", size: 23, anchor: "north")
  draw.line(p(1037, 60, u), p(1037, 610, u), stroke: (paint: grid-col, thickness: 0.55pt))
  T(1037, 618, u, "40", size: 23, anchor: "north")
  draw.line(p(1147, 60, u), p(1147, 610, u), stroke: (paint: grid-col, thickness: 0.55pt))
  T(1147, 618, u, "45", size: 23, anchor: "north")
  draw.line(p(154, 60, u), p(154, 610, u), stroke: (paint: rgb("#7f7f7f"), thickness: 0.8pt))
  // blue 柱形
  bars(u, (
    (156, 58, 594, 7),
    (156, 85, 440, 6),
    (156, 112, 418, 6),
    (156, 139, 374, 6),
    (156, 165, 352, 7),
    (156, 192, 308, 7),
    (156, 219, 286, 7),
    (156, 246, 263, 6),
    (156, 273, 263, 6),
    (156, 300, 263, 6),
    (156, 327, 263, 6),
    (156, 353, 241, 7),
    (156, 380, 241, 7),
    (156, 407, 219, 6),
    (156, 434, 219, 6),
    (156, 461, 219, 6),
    (156, 488, 219, 6),
    (156, 514, 219, 7),
    (156, 541, 219, 7),
    (156, 568, 219, 6),
    (156, 595, 153, 6),
  ), cols.blue)
  // red 柱形
  bars(u, (
    (156, 78, 352, 6),
    (156, 105, 352, 6),
    (156, 132, 330, 6),
    (156, 158, 219, 7),
    (156, 185, 241, 7),
    (156, 212, 241, 7),
    (156, 239, 263, 6),
    (156, 266, 241, 6),
    (156, 293, 219, 6),
    (156, 319, 175, 7),
    (156, 346, 197, 7),
    (156, 373, 153, 7),
    (156, 400, 197, 6),
    (156, 427, 197, 6),
    (156, 454, 175, 6),
    (156, 480, 153, 7),
    (156, 507, 153, 7),
    (156, 534, 153, 7),
    (156, 561, 153, 6),
    (156, 588, 197, 6),
  ), cols.red)
  T(146, 76.8, u, "瑞典", size: 23, anchor: "east")
  T(146, 125.0, u, "芬兰", size: 23, anchor: "east")
  T(146, 178.5, u, "罗马尼亚", size: 23, anchor: "east")
  T(146, 232.2, u, "瑞士", size: 23, anchor: "east")
  T(146, 286.0, u, "比利时", size: 23, anchor: "east")
  T(146, 339.6, u, "斯洛伐克", size: 23, anchor: "east")
  T(146, 393.2, u, "希腊", size: 23, anchor: "east")
  T(146, 447.0, u, "法国", size: 23, anchor: "east")
  T(146, 500.6, u, "匈牙利", size: 23, anchor: "east")
  T(146, 554.2, u, "葡萄牙", size: 23, anchor: "east")
  T(146, 594.5, u, "UK", size: 23, anchor: "east")
  T(610, 660, u, "% of online news subscription", size: 24, anchor: "center", fill: rgb("#262626"))
})
