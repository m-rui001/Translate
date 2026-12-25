// ch06_26：每日事件数折线图（黑色细线，theme_minimal）
// 原图 703×421 px；以下全部为手写 CeTZ 矢量绘制（像素坐标 P 换算，y 轴向下）。
#import "/figures/la_plot.typ": *
#let W = 703
#let H = 421
#let u = 13.3cm / W          // 与原书 78% 版心宽度一致
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, fill: INK)
#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  L(P, 109, 13, 667, 13, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 109, 49, 667, 49, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 109, 85, 667, 85, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 109, 120, 667, 120, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 109, 156, 667, 156, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 109, 191, 667, 191, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 109, 227, 667, 227, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 109, 262, 667, 262, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 109, 298, 667, 298, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 109, 333, 667, 333, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 179, 10, 179, 360, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 271, 10, 271, 360, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 365, 10, 365, 360, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 446, 10, 446, 360, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 528, 10, 528, 360, stroke: 1pt + rgb("#EBEBEB"))
  L(P, 620, 10, 620, 360, stroke: 1pt + rgb("#EBEBEB"))
  POLY(P, ((109.0, 327.1), (120.7, 294.9), (131.9, 326.1), (143.6, 343.2), (155.3, 180.8), (172.8, 245.1), (190.3, 183.2), (202.0, 134.9), (219.5, 292.0), (236.6, 307.6), (248.3, 316.3), (259.9, 279.3), (277.5, 203.7), (295.0, 245.1), (306.7, 169.6), (318.4, 258.8), (330.1, 274.9), (341.3, 290.5), (352.9, 199.8), (364.6, 170.0), (376.3, 210.0), (388.0, 257.3), (399.7, 179.8), (411.4, 161.8), (423.1, 153.0), (434.3, 96.4), (445.9, 193.5), (457.6, 112.5), (469.3, 160.3), (481.0, 147.6), (492.7, 205.2), (504.4, 150.5), (516.1, 29.6), (527.7, 89.6), (539.4, 231.0), (550.6, 244.2), (562.3, 229.5), (579.8, 338.8), (597.4, 252.0), (609.1, 310.5), (620.7, 333.4), (632.4, 309.5), (643.6, 350.5), (655.3, 327.6), (667.0, 347.6),), fill: none, stroke: 1.8pt + rgb("#131413"), close: false)
  T(P, 70, 13, "5000", size: 9.12pt, anchor: "east")
  T(P, 70, 85, "4000", size: 9.12pt, anchor: "east")
  T(P, 70, 156, "3000", size: 9.12pt, anchor: "east")
  T(P, 70, 227, "2000", size: 9.12pt, anchor: "east")
  T(P, 70, 298, "1000", size: 9.12pt, anchor: "east")
  T(P, 16, 190, "计数", size: 10.73pt, rot: -90deg)
  T(P, 178, 378, "Sep 15", size: 9.12pt)
  T(P, 363, 378, "Oct 01", size: 9.12pt)
  T(P, 527, 378, "Oct 15", size: 9.12pt)
  T(P, 388, 402, "as.Date(timecreated)", size: 10.73pt)
})
