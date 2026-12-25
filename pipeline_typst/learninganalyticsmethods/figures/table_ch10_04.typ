// 原图：tables/ch10_04.png（936×875px）。表 4：前三列为模拟序列数据，三个灰底列为计算所得；
// 图下含正文段落与 3.1.5 节标题。
#set page(width: 336.96pt, height: 315.00pt, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "en")
#let cellrow(..c) = (..c,)
#place(top + left, dx: 1pt, dy: 1pt)[
  #table(
    columns: (0.72fr, 1.45fr, 1.85fr, 0.6fr, 1.75fr, 0.65fr),
    align: (x, y) => if y == 0 { center + horizon } else if x >= 3 { center + horizon } else { left + horizon },
    stroke: (x, y) => if y == 0 {
      (top: 1.1pt + luma(70), bottom: 0.8pt + luma(70), left: 0.35pt + luma(150), right: 0.35pt + luma(150))
    } else {
      (top: 0.35pt + luma(150), bottom: 0.35pt + luma(150), left: 0.35pt + luma(150), right: 0.35pt + luma(150))
    },
    inset: (x: 3pt, y: 3.7pt),
    fill: (x, y) => if y == 0 { white } else if x >= 3 { rgb("#f0f0f0") } else { white },
    table.header([User], [Action], [Time], [Lag], [Session], [Order]),
    [Layla], [Calendar], [9.1.2023 18:44], [–], [Layla session 1], [1],
    [Layla], [Lecture], [9.1.2023 18:45], [1], [Layla session 1], [2],
    [Layla], [Instructions], [9.1.2023 18:47], [2], [Layla session 1], [3],
    [Layla], [Assignment], [9.1.2023 18:49], [2], [Layla session 1], [4],
    [Layla], [Lecture], [9.1.2023 18:50], [1], [Layla session 1], [5],
    [Layla], [Video], [9.1.2023 18:51], [1], [Layla session 1], [6],
    [Sophia], [Lecture], [9.1.2023 20:08], [–], [Sophia session 1], [1],
    [Sophia], [Instructions], [9.1.2023 20:12], [4], [Sophia session 1], [2],
    [Sophia], [Assignment], [9.1.2023 20:14], [2], [Sophia session 1], [3],
    [Sophia], [Assignment], [9.1.2023 20:18], [4], [Sophia session 1], [4],
    [Sophia], [Assignment], [9.1.2023 20:21], [3], [Sophia session 1], [5],
    [Carmen], [Lecture], [10.1.2023 10:08], [–], [Carmen session 1], [1],
    [Carmen], [Video], [10.1.2023 10:11], [3], [Carmen session 1], [2],
    [Layla], [Instructions], [10.1.2023 19:57], [1506], [Layla session 2], [1],
    [Layla], [Video], [10.1.2023 20:01], [4], [Layla session 2], [2],
    [Layla], [Lecture], [10.1.2023 20:08], [7], [Layla session 2], [3],
    [Layla], [Assignment], [10.1.2023 20:14], [6], [Layla session 2], [4],
  )
]
#place(top + left, dx: 2pt, dy: 203pt, block(width: 332pt)[
  #set text(size: 9.2pt)
  #set par(justify: true, leading: 0.18em, spacing: 0pt, first-line-indent: 0pt)
  #emph("TraMineR") the alphabet, the time scheme, and the actor id variable, as well as other parameters of the sequence object. This step will be discussed in detail in the analysis section.
])
#place(top + left, dx: 2pt, dy: 292pt)[
  #set text(size: 11.5pt)
  #text(weight: "bold")[3.1.5]
  #h(0.6em)
  #text(weight: "bold")[Visualizing and Exploring the Sequence Data]
]
