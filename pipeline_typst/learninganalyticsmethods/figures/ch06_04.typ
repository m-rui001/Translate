// ch06_04：基本条形图：按成就组统计学生人数（theme_grey）；字母顺序
// 原图 819×566 px；以下全部为手写 CeTZ 矢量绘制（像素坐标 P 换算，y 轴向下）。
#import "/figures/la_plot.typ": *
#let W = 819
#let H = 566
#let u = 13.3cm / W          // 与原书 78% 版心宽度一致
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  R(P, 7, 7, 14, 76, fill: rgb("#F0F3F5"), stroke: none)
  R(P, 178, 154, 810, 504, fill: rgb("#EBEBEB"), stroke: none)
  L(P, 178, 191.86915887850466, 810, 191.86915887850466, stroke: 1.1pt + white)
  L(P, 178, 241.5576323987539, 810, 241.5576323987539, stroke: 0.6pt + white)
  L(P, 178, 291.24610591900307, 810, 291.24610591900307, stroke: 1.1pt + white)
  L(P, 178, 340.93457943925233, 810, 340.93457943925233, stroke: 0.6pt + white)
  L(P, 178, 390.62305295950154, 810, 390.62305295950154, stroke: 1.1pt + white)
  L(P, 178, 440.3115264797508, 810, 440.3115264797508, stroke: 0.6pt + white)
  L(P, 178, 490.0, 810, 490.0, stroke: 1.1pt + white)
  R(P, 221, 171, 479, 489, fill: rgb("#5A5A5A"), stroke: none)
  L(P, 350.0, 490, 350.0, 495, stroke: 1pt + rgb("#333333"))
  R(P, 510, 171, 767, 489, fill: rgb("#5A5A5A"), stroke: none)
  L(P, 638.5, 490, 638.5, 495, stroke: 1pt + rgb("#333333"))
  L(P, 173, 191.86915887850466, 178, 191.86915887850466, stroke: 1pt + rgb("#333333"))
  T(P, 170, 191.86915887850466, "60", size: 8.29pt, anchor: "east")
  L(P, 173, 291.24610591900307, 178, 291.24610591900307, stroke: 1pt + rgb("#333333"))
  T(P, 170, 291.24610591900307, "40", size: 8.29pt, anchor: "east")
  L(P, 173, 390.62305295950154, 178, 390.62305295950154, stroke: 1pt + rgb("#333333"))
  T(P, 170, 390.62305295950154, "20", size: 8.29pt, anchor: "east")
  L(P, 173, 490.0, 178, 490.0, stroke: 1pt + rgb("#333333"))
  T(P, 170, 490.0, "0", size: 8.29pt, anchor: "east")
  T(P, 350.0, 516, "高成就者", size: 9.21pt)
  T(P, 638.5, 516, "低成就者", size: 9.21pt)
  T(P, 494, 547, "成就组", size: 10.59pt)
  T(P, 131, 330.0, "计数", size: 10.59pt, rot: -90deg)
})
