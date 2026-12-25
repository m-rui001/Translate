// ch06_08：对堆叠顺序排序后的堆叠条形图（Low 在底部）
// 原图 818×604 px；以下全部为手写 CeTZ 矢量绘制（像素坐标 P 换算，y 轴向下）。
#import "/figures/la_plot.typ": *
#let W = 818
#let H = 604
#let u = 13.3cm / W          // 与原书 78% 版心宽度一致
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  R(P, 172, 182, 593, 542, fill: rgb("#EBEBEB"), stroke: none)
  R(P, 7, 7, 14, 390, fill: rgb("#F0F3F5"), stroke: none)
  L(P, 172, 226, 593, 226, stroke: 1.1pt + white)
  L(P, 172, 327, 593, 327, stroke: 1.1pt + white)
  L(P, 172, 428, 593, 428, stroke: 1.1pt + white)
  L(P, 172, 529, 593, 529, stroke: 1.1pt + white)
  R(P, 201, 376, 373, 527, fill: rgb("#F6766C"), stroke: none)
  R(P, 201, 279, 373, 376, fill: rgb("#1BB53E"), stroke: none)
  R(P, 201, 198, 373, 279, fill: rgb("#6E91C9"), stroke: none)
  R(P, 393, 457, 565, 527, fill: rgb("#F6766C"), stroke: none)
  R(P, 393, 335, 565, 457, fill: rgb("#1BB53E"), stroke: none)
  R(P, 393, 198, 565, 335, fill: rgb("#6E91C9"), stroke: none)
  T(P, 170, 222, "60", size: 8.3pt, anchor: "east")
  T(P, 170, 324, "40", size: 8.3pt, anchor: "east")
  T(P, 170, 425, "20", size: 8.3pt, anchor: "east")
  T(P, 170, 527, "0", size: 8.3pt, anchor: "east")
  T(P, 120, 352, "计数", size: 9.91pt, rot: -90deg)
  T(P, 287, 566, "低成就者", size: 9.22pt)
  T(P, 479, 566, "高成就者", size: 9.22pt)
  T(P, 382, 586, "成就组", size: 9.91pt)
  T(P, 628, 305, "活动组", size: 9.45pt, anchor: "west")
  R(P, 629, 328, 661, 360, fill: rgb("#F6766C"), stroke: none)
  T(P, 675, 345, "低活动", size: 8.53pt, anchor: "west")
  R(P, 629, 363, 661, 395, fill: rgb("#1BB53E"), stroke: none)
  T(P, 675, 380, "中等活动", size: 8.53pt, anchor: "west")
  R(P, 629, 398, 661, 430, fill: rgb("#6E91C9"), stroke: none)
  T(P, 675, 415, "高活动", size: 8.53pt, anchor: "west")
})
