// 原图：tables/ch10_01.png（1499×501px）。表 1：学习分析中序列分析相关综述文献概要。
#set page(width: 539.64pt, height: 180.36pt, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, lang: "zh", region: "cn")
#place(top + left, dx: 1pt, dy: 1pt)[
  #table(
    columns: (0.55fr, 1.75fr, 1.45fr, 0.95fr, 2.05fr, 2.15fr),
    align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
    stroke: (x, y) => if y == 0 {
      (top: 1.1pt + luma(70), bottom: 0.8pt + luma(70), left: 0.35pt + luma(160), right: 0.35pt + luma(160))
    } else {
      (top: 0.35pt + luma(150), bottom: 0.35pt + luma(150), left: 0.35pt + luma(160), right: 0.35pt + luma(160))
    },
    inset: (x: 3.4pt, y: 2.3pt),
    fill: (x, y) => if y == 0 { rgb("#e8eef7") } else { white },
    table.header(
      [Ref.], [Context], [Time scheme], [Actor], [Alphabet], [Clustering algorithm],
    ),
    table.cell(rowspan: 3)[15],
    table.cell(rowspan: 3)[10 university courses (329 students)],
    [Study program (10 courses)], [Student],
    [Roles in the group (e.g., Leaders, Mediators)], [Mixture Hidden Markov Models],
    table.cell(rowspan: 2)[16],
    table.cell(rowspan: 2)[1 university courses, 4 Course offerings (200 students)],
    [Week], [Group of students],
    [Interaction type on forum (e.g., Discuss, Argue)], [],
    [Session], [Student-session],
    [Interaction type on forum (e.g., Discuss, Argue)], [AHC (Longest Common Prefix)],
    table.cell(rowspan: 3)[3],
    table.cell(rowspan: 3)[10 university courses (135 students)],
    [Session], [Student-session],
    [LMS event (e.g., Course main view, Forum consume)], [Mixture Hidden Markov Models],
    [Course], [Student-course],
    [Tactics obtained from previous clustering (e.g., Lecture read, Forum read)], [AHC (Euclidean distance)],
    [Study program (10 courses)], [Student],
    [Course-level strategies from previous clustering (e.g., Light interactive, Moderate interactive)], [AHC (Euclidean distance)],
  )
]
