// ch06_20：按成就组展示学生的基本条形图（theme_minimal）
// 原图 829×591 px；以下全部为手写 CeTZ 矢量绘制（像素坐标 P 换算，y 轴向下）。
#import "/figures/la_plot.typ": *
#let W = 829
#let H = 591
#let u = 13.3cm / W          // 与原书 78% 版心宽度一致
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  R(P, 7, 7, 14, 109, fill: rgb("#F0F3F5"), stroke: none)
  L(P, 172, 184, 822, 184, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 172, 210, 822, 210, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 172, 260, 822, 260, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 172, 311, 822, 311, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 172, 361, 822, 361, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 172, 412, 822, 412, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 172, 463, 822, 463, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 172, 513, 822, 513, stroke: 1pt + rgb("#EBEBEB"))
  R(P, 216, 185, 481, 513, fill: rgb("#5A5A5A"), stroke: none)
  R(P, 512, 185, 777, 513, fill: rgb("#5A5A5A"), stroke: none)
  T(P, 160, 205, "60", size: 8.19pt, anchor: "east")
  T(P, 160, 308, "40", size: 8.19pt, anchor: "east")
  T(P, 160, 411, "20", size: 8.19pt, anchor: "east")
  T(P, 160, 514, "0", size: 8.19pt, anchor: "east")
  T(P, 124, 350, "计数", size: 9.78pt, rot: -90deg)
  T(P, 350, 547, "低成就者", size: 9.1pt)
  T(P, 645, 547, "高成就者", size: 9.1pt)
  T(P, 497, 573, "成就组", size: 9.78pt)
})
