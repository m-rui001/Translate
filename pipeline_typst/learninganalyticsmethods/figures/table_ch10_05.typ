// 原图：tables/ch10_05.png（937×688px）。表 5：使用虚构数据的宽格式投入状态序列 + 正文段落。
#set page(width: 337.32pt, height: 247.68pt, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.0pt, lang: "en")
#place(top + left, dx: 1pt, dy: 1pt)[
  #table(
    columns: (1.45fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
    align: left + horizon,
    stroke: (x, y) => if y == 0 {
      (top: 1.1pt + luma(70), bottom: 0.8pt + luma(70), left: 0.35pt + luma(150), right: 0.35pt + luma(150))
    } else {
      (top: 0.35pt + luma(150), bottom: 0.35pt + luma(150), left: 0.35pt + luma(150), right: 0.35pt + luma(150))
    },
    inset: (x: 3.2pt, y: 5.2pt),
    fill: white,
    table.header([Actor], [1], [2], [3], [4], [5], [6]),
    [Layla session1], [Calendar], [Lecture], [Instructions], [Assignment], [Lecture], [Video],
    [Sophia session1], [Lecture], [Instructions], [Assignment], [Assignment], [Assignment], [],
    [Carmen session1], [Lecture], [Video], [], [], [], [],
    [Layla session2], [Instructions], [Video], [Lecture], [Assignment], [], [],
  )
]
#place(top + left, dx: 2pt, dy: 96pt, block(width: 333pt)[
  #set text(size: 9.5pt)
  #set par(justify: true, leading: 0.05em, spacing: 0pt, first-line-indent: 0pt)
  #emph("lag.") The next group of actions by Layla occur after almost one day, an hour and six minutes (1506 minutes) which constitutes a period of inactivity long enough to divide Layla’s actions into two separate sessions. Layla’s actions on the first day can be labeled #emph("Layla-session1") and her actions on the second day are #emph("Layla-session2"). The actor in this example is a composite of the student (e.g., Layla) and the session number. The same for Sophia and Carmen: their actions occurred within a few minutes and can be grouped into the sessions. Given that we have the alphabet (#emph("Action")), the timing scheme (#emph("session")), and the actor (#emph("user-session")), the next step is to order the #emph("alphabet") chronologically. In Table #text(fill: rgb("#2b4fb5"))[4], the actions were sequentially ordered for every actor according to their chronological order. The method that we will use in our guide requires the data to be in so-called “wide format”. This is performed by #emph("pivoting") the data, or creating a wide form where the column names are the #emph("order") and the value of the #emph("Action") column is sequentially and horizontally listed as shown in Table #text(fill: rgb("#2b4fb5"))[5].
])
