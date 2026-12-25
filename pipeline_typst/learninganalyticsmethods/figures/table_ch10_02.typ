// 原图：tables/ch10_02.png（931×110px）。表 2：示例序列（Student 1/2 × Course 1–5，状态用颜色区分）。
#import "_hug_l3_tab.typ": tab
#let engaged = rgb("#1b8a3a")
#let disengaged = rgb("#d9822b")
#let average = rgb("#b03a8c")
#let st(c, col) = text(fill: col, c)
#set page(width: 335.16pt, height: 39.60pt, margin: 0pt, fill: white)
#place(top + left, dx: 1pt, dy: 1pt, tab(
  fs: 8.6pt,
  fill-head: white,
  cols: (1.05fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
  head: ([Actor], [Course 1], [Course 2], [Course 3], [Course 4], [Course 5]),
  rows: (
    ([Student 1], [st([Average], average)], [st([Engaged], engaged)], [st([Engaged], engaged)], [st([Engaged], engaged)], [st([Engaged], engaged)]),
    ([Student 2], [st([Average], average)], [st([Disengaged], disengaged)], [st([Disengaged], disengaged)], [st([Disengaged], disengaged)], [st([Disengaged], disengaged)]),
  ),
))
