// 表 19.1：数据预览（R 输出 tibble；行 6..7159 省略；6 个心理构念的均值列）
// 原图 930×283 px；重绘为 Typst 矢量表格并导出 SVG。
#let W = 930
#let H = 283
#let u = 13.6cm / W
#set page(width: W * u, height: H * u, margin: 0pt, fill: white)
#set text(font: "Arial", size: 7.6pt, fill: rgb("#1a1a1a"))
#let ROWS = (
  ("1", "1.22", "2.05", "0.86", "2.00", "1.30", "1.68"),
  ("2", "1.36", "1.97", "1.03", "2.00", "1.33", "1.77"),
  ("3", "1.31", "1.87", "0.86", "2.00", "1.22", "1.58"),
  ("4", "1.47", "2.00", "1.34", "2.00", "1.56", "1.81"),
  ("5", "1.27", "2.18", "1.06", "2.00", "1.37", "1.74"),
  ("6..7159", "", "", "", "", "", ""),
  ("7160", "1.57", "2.15", "1.43", "2.00", "1.57", "2.00"),
)
#set par(leading: 0.4em)
#place(top + left, dx: 0.5cm, dy: 0.30cm, table(
  columns: (1.75cm, 1.95cm, 1.95cm, 1.95cm, 1.95cm, 1.95cm, 1.95cm),
  stroke: 0.35pt + rgb("#c8c8c8"),
  inset: (x: 4pt, y: 3.4pt),
  align: left,
  table.header(..("", "Relatedness", "Competence", "Autonomy", "Emotion", "Motivation", "SRL").map(c => text(c))),
  ..ROWS.flatten().map(c => text(c)),
))
