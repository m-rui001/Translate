// ch06_10：使用手动颜色尺度（#ED6360 / #88DEC4 / #8E518D）的堆叠条形图
// 原图 808×633 px；以下全部为手写 CeTZ 矢量绘制（像素坐标 P 换算，y 轴向下）。
#import "/figures/la_plot.typ": *
#let W = 808
#let H = 633
#let u = 13.3cm / W          // 与原书 78% 版心宽度一致
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  R(P, 178, 222, 588, 573, fill: rgb("#EBEBEB"), stroke: none)
  R(P, 7, 7, 14, 385, fill: rgb("#F0F3F5"), stroke: none)
  L(P, 178, 263, 588, 263, stroke: 1.1pt + white)
  L(P, 178, 364, 588, 364, stroke: 1.1pt + white)
  L(P, 178, 465, 588, 465, stroke: 1.1pt + white)
  L(P, 178, 566, 588, 566, stroke: 1.1pt + white)
  R(P, 206, 410, 374, 557, fill: rgb("#ED6360"), stroke: none)
  R(P, 206, 317, 374, 410, fill: rgb("#88DEC4"), stroke: none)
  R(P, 206, 238, 374, 317, fill: rgb("#8E518D"), stroke: none)
  R(P, 393, 489, 561, 557, fill: rgb("#ED6360"), stroke: none)
  R(P, 393, 371, 561, 489, fill: rgb("#88DEC4"), stroke: none)
  R(P, 393, 238, 561, 371, fill: rgb("#8E518D"), stroke: none)
  T(P, 176, 261, "60", size: 8.4pt, anchor: "east")
  T(P, 176, 361, "40", size: 8.4pt, anchor: "east")
  T(P, 176, 460, "20", size: 8.4pt, anchor: "east")
  T(P, 176, 558, "0", size: 8.4pt, anchor: "east")
  T(P, 132, 405, "计数", size: 10.03pt, rot: -90deg)
  T(P, 290, 594, "低成就者", size: 9.33pt)
  T(P, 477, 594, "高成就者", size: 9.33pt)
  T(P, 383, 614, "成就组", size: 10.03pt)
  T(P, 623, 342, "活动组", size: 9.57pt, anchor: "west")
  R(P, 624, 364, 656, 396, fill: rgb("#ED6360"), stroke: none)
  T(P, 668, 381, "低活动", size: 8.63pt, anchor: "west")
  R(P, 624, 399, 656, 431, fill: rgb("#88DEC4"), stroke: none)
  T(P, 668, 416, "中等活动", size: 8.63pt, anchor: "west")
  R(P, 624, 434, 656, 466, fill: rgb("#8E518D"), stroke: none)
  T(P, 668, 451, "高活动", size: 8.63pt, anchor: "west")
})
