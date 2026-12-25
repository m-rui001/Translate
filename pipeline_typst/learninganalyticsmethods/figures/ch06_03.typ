// ch06_03：空图 + x 轴映射：仅有 AchievingGroup 轴标签与刻度
// 原图 576×284 px；以下全部为手写 CeTZ 矢量绘制（像素坐标 P 换算，y 轴向下）。
#import "/figures/la_plot.typ": *
#let W = 576
#let H = 284
#let u = 13.3cm / W          // 与原书 78% 版心宽度一致
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  R(P, 7, 7, 568, 223, fill: rgb("#EBEBEB"), stroke: none)
  L(P, 159, 8, 159, 222, stroke: 1.5pt + white)
  L(P, 415, 8, 415, 222, stroke: 1.5pt + white)
  L(P, 160, 223, 160, 228, stroke: 1pt + rgb("#333333"))
  L(P, 415, 223, 415, 228, stroke: 1pt + rgb("#333333"))
  T(P, 210, 241, "高成就者", size: 11.78pt)
  T(P, 416, 241, "低成就者", size: 11.78pt)
  T(P, 275, 266, "成就组", size: 15.06pt)
})
