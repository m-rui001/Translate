// ch06_06：按成就组展示学生活动水平的堆叠条形图（ggplot 默认离散色）
// 原图 709×429 px；以下全部为手写 CeTZ 矢量绘制（像素坐标 P 换算，y 轴向下）。
#import "/figures/la_plot.typ": *
#let W = 709
#let H = 429
#let u = 13.3cm / W          // 与原书 78% 版心宽度一致
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  R(P, 63, 7, 484, 367, fill: rgb("#EBEBEB"), stroke: none)
  R(P, 7, 7, 14, 368, fill: rgb("#F0F3F5"), stroke: none)
  L(P, 63, 43, 484, 43, stroke: 1.1pt + white)
  L(P, 63, 144, 484, 144, stroke: 1.1pt + white)
  L(P, 63, 246, 484, 246, stroke: 1.1pt + white)
  L(P, 63, 348, 484, 348, stroke: 1.1pt + white)
  R(P, 92, 256, 264, 352, fill: rgb("#6E91C9"), stroke: none)
  R(P, 92, 105, 264, 256, fill: rgb("#1BB53E"), stroke: none)
  R(P, 92, 23, 264, 105, fill: rgb("#F6766C"), stroke: none)
  R(P, 284, 231, 456, 352, fill: rgb("#6E91C9"), stroke: none)
  R(P, 284, 160, 456, 231, fill: rgb("#1BB53E"), stroke: none)
  R(P, 284, 23, 456, 160, fill: rgb("#F6766C"), stroke: none)
  T(P, 60, 43, "60", size: 9.57pt, anchor: "east")
  T(P, 60, 144, "40", size: 9.57pt, anchor: "east")
  T(P, 60, 246, "20", size: 9.57pt, anchor: "east")
  T(P, 60, 348, "0", size: 9.57pt, anchor: "east")
  T(P, 15, 198, "计数", size: 11.43pt, rot: -90deg)
  T(P, 178, 391, "低成就者", size: 10.64pt)
  T(P, 370, 391, "高成就者", size: 10.64pt)
  T(P, 273, 411, "成就组", size: 11.43pt)
  T(P, 519, 132, "活动组", size: 10.9pt, anchor: "west")
  R(P, 520, 153, 552, 185, fill: rgb("#F6766C"), stroke: none)
  T(P, 566, 170, "高活动", size: 9.84pt, anchor: "west")
  R(P, 520, 188, 552, 220, fill: rgb("#1BB53E"), stroke: none)
  T(P, 566, 205, "低活动", size: 9.84pt, anchor: "west")
  R(P, 520, 223, 552, 255, fill: rgb("#6E91C9"), stroke: none)
  T(P, 566, 240, "中等活动", size: 9.84pt, anchor: "west")
})
