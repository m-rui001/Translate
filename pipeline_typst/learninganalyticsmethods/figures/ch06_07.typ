// ch06_07：图例按活动水平排序后的堆叠条形图（Low/Moderate/High 对应红/绿/蓝，Low 位于堆叠顶部）
// 原图 818×567 px；以下全部为手写 CeTZ 矢量绘制（像素坐标 P 换算，y 轴向下）。
#import "/figures/la_plot.typ": *
#let W = 818
#let H = 567
#let u = 13.3cm / W          // 与原书 78% 版心宽度一致
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  R(P, 172, 144, 593, 505, fill: rgb("#EBEBEB"), stroke: none)
  R(P, 7, 7, 14, 340, fill: rgb("#F0F3F5"), stroke: none)
  L(P, 172, 194, 593, 194, stroke: 1.1pt + white)
  L(P, 172, 295, 593, 295, stroke: 1.1pt + white)
  L(P, 172, 396, 593, 396, stroke: 1.1pt + white)
  L(P, 172, 497, 593, 497, stroke: 1.1pt + white)
  R(P, 201, 409, 373, 489, fill: rgb("#6E91C9"), stroke: none)
  R(P, 201, 313, 373, 409, fill: rgb("#1BB53E"), stroke: none)
  R(P, 201, 161, 373, 313, fill: rgb("#F6766C"), stroke: none)
  R(P, 393, 353, 565, 489, fill: rgb("#6E91C9"), stroke: none)
  R(P, 393, 232, 565, 353, fill: rgb("#1BB53E"), stroke: none)
  R(P, 393, 161, 565, 232, fill: rgb("#F6766C"), stroke: none)
  T(P, 170, 186, "60", size: 8.3pt, anchor: "east")
  T(P, 170, 288, "40", size: 8.3pt, anchor: "east")
  T(P, 170, 389, "20", size: 8.3pt, anchor: "east")
  T(P, 170, 489, "0", size: 8.3pt, anchor: "east")
  T(P, 124, 330, "计数", size: 9.91pt, rot: -90deg)
  T(P, 287, 528, "低成就者", size: 9.22pt)
  T(P, 479, 528, "高成就者", size: 9.22pt)
  T(P, 382, 548, "成就组", size: 9.91pt)
  T(P, 628, 268, "活动组", size: 9.45pt, anchor: "west")
  R(P, 629, 290, 661, 322, fill: rgb("#F6766C"), stroke: none)
  T(P, 675, 307, "低活动", size: 8.53pt, anchor: "west")
  R(P, 629, 325, 661, 357, fill: rgb("#1BB53E"), stroke: none)
  T(P, 675, 342, "中等活动", size: 8.53pt, anchor: "west")
  R(P, 629, 360, 661, 392, fill: rgb("#6E91C9"), stroke: none)
  T(P, 675, 377, "高活动", size: 8.53pt, anchor: "west")
})
