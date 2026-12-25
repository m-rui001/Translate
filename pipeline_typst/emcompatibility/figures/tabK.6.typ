// 表 K.6 ESD 测试电压等级（接触放电 / 空气放电）
// 原生 Typst 表格编译为纯矢量 SVG；双层表头与脚注 a。
#set page(width: 12.5cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 1pt + rgb("#111111"), inset: (x: 6pt, y: 3.5pt))
#align(center, table(
  columns: (1fr, 1.35fr, 1.35fr),
  align: center + horizon,
  table.cell(rowspan: 2, align: center + horizon)[*测试级别*],
  table.cell(colspan: 2, align: center)[*测试电压*],
  [接触放电], [空气放电],
  [1], [2kV], [2kV],
  [2], [4kV], [4kV],
  [3], [6kV], [8kV],
  [4], [8kV], [15kV],
  [X#super[a]], [特别], [特别],
))
#v(3pt)
#text(size: 9pt)[
  #super[a] X 为开放测试电平 \
  表中给出的所有较低等级也应满足测试要求
]
