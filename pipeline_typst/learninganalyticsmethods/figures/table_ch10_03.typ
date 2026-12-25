// 原图：tables/ch10_03.png（931×184px）。表 3：使用虚构数据的投入状态序列。
#import "_hug_l3_tab.typ": tab
#let engaged = rgb("#1b8a3a")
#let disengaged = rgb("#d9822b")
#let average = rgb("#b03a8c")
#let st(c, col) = text(fill: col, c)
#set page(width: 335.16pt, height: 66.24pt, margin: 0pt, fill: white)
#place(top + left, dx: 1pt, dy: 1pt, tab(
  fs: 8.6pt,
  fill-head: white,
  cols: (1.05fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  align: (x, y) => if y == 0 { center + horizon } else { left + horizon },
  head: ([Actor], [Course 1], [Course 2], [Course 3], [Course 4], [Course 5]),
  rows: (
    ([Maria], [st([Engaged], engaged)], [st([Engaged], engaged)], [st([Engaged], engaged)], [st([Engaged], engaged)], [st([Average], average)]),
    ([Vera], [st([Disengaged], disengaged)], [st([Disengaged], disengaged)], [st([Average], average)], [st([Engaged], engaged)], [st([Engaged], engaged)]),
    ([Anna], [st([Average], average)], [st([Disengaged], disengaged)], [st([Disengaged], disengaged)], [st([Average], average)], [st([Average], average)]),
    ([Luis], [st([Disengaged], disengaged)], [st([Average], average)], [st([Average], average)], [st([Engaged], engaged)], [st([Engaged], engaged)]),
    ([Bob], [st([Engaged], engaged)], [st([Engaged], engaged)], [st([Average], average)], [st([Engaged], engaged)], [st([Engaged], engaged)]),
  ),
))
