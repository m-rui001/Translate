// code/ch06_65.png：代码运行结果表格（手写 Typst 表格，内容与原截图逐项一致）
// 原图 415×498 px；页面按原图比例。
#set page(width: 149.40pt, height: 179.28pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 7.0pt, fill: black)
#set par(leading: 0.55em, spacing: 0pt)
#pad(left: 4pt, top: 2pt)[
#text(font: ("DejaVu Sans Mono",), size: 7.0pt)[
\# A tibble: 12 × 3
#table(
  columns: (11pt, 58pt, 32pt, 32pt),
  align: (right, left, right, right),
  stroke: none,
  inset: (x: 1pt, y: 0.7pt),
  table.header([], [*Action*], [*Mean*], [*SD*]),
  [], [#"<chr>"], [#"<dbl>"], [#"<dbl>"],
  [1], [Applications], [11.1], [9.83],
  [2], [Assignment], [56.7], [34.1],
  [3], [Course_view], [195.], [152.],
  [4], [Ethics], [11.7], [10.7],
  [5], [Feedback], [24.7], [16.2],
  [6], [General], [25.7], [21.4],
  [7], [Group_work], [252.], [163.],
  [8], [Instructions], [49.8], [40.3],
  [9], [La_types], [14.5], [7.58],
  [10], [Practicals], [77.1], [33.8],
  [11], [Social], [18.1], [19.0],
  [12], [Theory], [11.1], [6.92],
)
]]
