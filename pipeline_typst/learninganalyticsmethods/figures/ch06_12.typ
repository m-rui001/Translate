// ch06_12：使用反转 viridis 颜色尺度的堆叠条形图
// 原图 817×629 px；以下全部为手写 CeTZ 矢量绘制（像素坐标 P 换算，y 轴向下）。
#import "/figures/la_plot.typ": *
#let W = 817
#let H = 629
#let u = 13.3cm / W          // 与原书 78% 版心宽度一致
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  R(P, 170, 207, 591, 567, fill: rgb("#EBEBEB"), stroke: none)
  R(P, 7, 7, 14, 330, fill: rgb("#F0F3F5"), stroke: none)
  L(P, 170, 249, 591, 249, stroke: 1.1pt + white)
  L(P, 170, 350, 591, 350, stroke: 1.1pt + white)
  L(P, 170, 452, 591, 452, stroke: 1.1pt + white)
  L(P, 170, 553, 591, 553, stroke: 1.1pt + white)
  R(P, 199, 401, 371, 551, fill: rgb("#F6E22C"), stroke: none)
  R(P, 199, 304, 371, 401, fill: rgb("#22908B"), stroke: none)
  R(P, 199, 223, 371, 304, fill: rgb("#450353"), stroke: none)
  R(P, 391, 482, 563, 551, fill: rgb("#F6E22C"), stroke: none)
  R(P, 391, 360, 563, 482, fill: rgb("#22908B"), stroke: none)
  R(P, 391, 223, 563, 360, fill: rgb("#450353"), stroke: none)
  T(P, 169, 249, "60", size: 8.31pt, anchor: "east")
  T(P, 169, 350, "40", size: 8.31pt, anchor: "east")
  T(P, 169, 452, "20", size: 8.31pt, anchor: "east")
  T(P, 169, 553, "0", size: 8.31pt, anchor: "east")
  T(P, 122, 402, "计数", size: 9.92pt, rot: -90deg)
  T(P, 285, 592, "低成就者", size: 9.23pt)
  T(P, 477, 592, "高成就者", size: 9.23pt)
  T(P, 380, 612, "成就组", size: 9.92pt)
  T(P, 627, 331, "活动组", size: 9.46pt, anchor: "west")
  R(P, 628, 353, 660, 385, fill: rgb("#F6E22C"), stroke: none)
  T(P, 674, 370, "低活动", size: 8.54pt, anchor: "west")
  R(P, 628, 388, 660, 420, fill: rgb("#22908B"), stroke: none)
  T(P, 674, 405, "中等活动", size: 8.54pt, anchor: "west")
  R(P, 628, 423, 660, 455, fill: rgb("#450353"), stroke: none)
  T(P, 674, 440, "高活动", size: 8.54pt, anchor: "west")
})
