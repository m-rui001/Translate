// ch06_05：基本条形图：按成就组统计学生人数（theme_grey）；因子重排后
// 原图 819×563 px；以下全部为手写 CeTZ 矢量绘制（像素坐标 P 换算，y 轴向下）。
#import "/figures/la_plot.typ": *
#let W = 819
#let H = 563
#let u = 13.3cm / W          // 与原书 78% 版心宽度一致
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  R(P, 7, 7, 14, 76, fill: rgb("#F0F3F5"), stroke: none)
  R(P, 178, 151, 810, 501, fill: rgb("#EBEBEB"), stroke: none)
  L(P, 178, 188.86915887850466, 810, 188.86915887850466, stroke: 1.1pt + white)
  L(P, 178, 238.5576323987539, 810, 238.5576323987539, stroke: 0.6pt + white)
  L(P, 178, 288.24610591900307, 810, 288.24610591900307, stroke: 1.1pt + white)
  L(P, 178, 337.93457943925233, 810, 337.93457943925233, stroke: 0.6pt + white)
  L(P, 178, 387.62305295950154, 810, 387.62305295950154, stroke: 1.1pt + white)
  L(P, 178, 437.3115264797508, 810, 437.3115264797508, stroke: 0.6pt + white)
  L(P, 178, 487.0, 810, 487.0, stroke: 1.1pt + white)
  R(P, 221, 168, 479, 486, fill: rgb("#5A5A5A"), stroke: none)
  L(P, 350.0, 487, 350.0, 492, stroke: 1pt + rgb("#333333"))
  R(P, 510, 168, 767, 486, fill: rgb("#5A5A5A"), stroke: none)
  L(P, 638.5, 487, 638.5, 492, stroke: 1pt + rgb("#333333"))
  L(P, 173, 188.86915887850466, 178, 188.86915887850466, stroke: 1pt + rgb("#333333"))
  T(P, 170, 188.86915887850466, "60", size: 8.29pt, anchor: "east")
  L(P, 173, 288.24610591900307, 178, 288.24610591900307, stroke: 1pt + rgb("#333333"))
  T(P, 170, 288.24610591900307, "40", size: 8.29pt, anchor: "east")
  L(P, 173, 387.62305295950154, 178, 387.62305295950154, stroke: 1pt + rgb("#333333"))
  T(P, 170, 387.62305295950154, "20", size: 8.29pt, anchor: "east")
  L(P, 173, 487.0, 178, 487.0, stroke: 1pt + rgb("#333333"))
  T(P, 170, 487.0, "0", size: 8.29pt, anchor: "east")
  T(P, 350.0, 513, "低成就者", size: 9.21pt)
  T(P, 638.5, 513, "高成就者", size: 9.21pt)
  T(P, 494, 544, "成就组", size: 10.59pt)
  T(P, 131, 327.0, "计数", size: 10.59pt, rot: -90deg)
})
