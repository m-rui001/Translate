// =====================================================================
// 表 2.2 —— 氩气中 B/A 随温度与压力的变化，及常压下 N₂、H₂、CH₄ 的 B/A
// 原图：figures/tab_2.2.png（1095×884 px）
//   (上) Argon：T(K) × P(atm)，列 (B/A)₁、(B/A)₂、B/A
//   (下) At atmospheric pressure：Nitrogen、Hydrogen、Methane 的 T–B/A 对照
//   Table I–IV by Swamy et al. (1975a)
// 纯 Typst 表格排版（无位图）；字号按原图比例设定。
// =====================================================================
#set page(width: 17cm, height: 13.7cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, lang: "en")
#set par(justify: false)

#let hline-thin = table.hline(stroke: 0.6pt + luma(80))
#let hline-dbl = table.hline(stroke: 1.2pt + luma(60))

#table(
  columns: (1.9cm, 1.6cm, 2.1cm, 2.1cm, 2.1cm, 2.1cm, 2.1cm),
  stroke: none,
  align: (left + bottom, left + bottom, center + bottom, center + bottom, center + bottom, center + bottom, center + bottom),
  inset: (x: 3pt, y: 2.2pt),
  table.header(
    [氩 T，K], [], [P, atm], [], [], [], [],
  ),
  [ ], [ ], [1], [10], [60], [200], [500],
  hline-thin,
  [86], [(B/A)#sub[1]], [11.71], [11.20], [9.89], [], [],
  [ ], [(B/A)#sub[2]], [−6.70], [−4.76], [−3.98], [], [],
  [ ], [B/A], [5.01], [6.44], [5.91], [], [],
  hline-thin,
  [90], [(B/A)#sub[1]], [12.43], [12.20], [11.50], [], [],
  [ ], [(B/A)#sub[2]], [−6.76], [−5.00], [−4.40], [], [],
  [ ], [B/A], [5.67], [7.20], [7.10], [], [],
  hline-thin,
  [120], [(B/A)#sub[1]], [], [], [15.28], [11.71], [9.68],
  [ ], [(B/A)#sub[2]], [], [], [−5.60], [−4.00], [−2.56],
  [ ], [B/A], [], [], [9.68], [7.71], [7.12],
  hline-thin,
  [150], [(B/A)#sub[1]], [], [], [33.67], [12.60], [8.82],
  [ ], [(B/A)#sub[2]], [], [], [−11.13], [−5.03], [−3.15],
  [ ], [B/A], [], [], [22.54], [7.57], [5.67],
)

#v(2pt)
#line(length: 100%, stroke: 0.8pt)
#v(2pt)
常压下：

#table(
  columns: (2.9cm, 2.9cm, 2.9cm, 2.9cm, 2.9cm, 2.9cm),
  stroke: none,
  align: (left + bottom, center + bottom, left + bottom, center + bottom, left + bottom, center + bottom),
  inset: (x: 3pt, y: 2.2pt),
  table.header(
    [氮], [ ], [氢], [ ], [甲烷], [ ],
  ),
  [T, K], [B/A], [T, K], [B/A], [T, K], [B/A],
  hline-thin,
  [70], [7.70], [14], [5.59], [110], [17.95],
  [80], [8.03], [16], [6.87], [120], [10.31],
  [90], [9.00], [18], [7.64], [130], [6.54],
  [ ], [ ], [20], [7.79], [135], [5.41],
  hline-thin,
)
