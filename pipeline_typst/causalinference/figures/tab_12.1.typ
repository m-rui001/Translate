// tab_12.1：由原始位图手写转录为纯 Typst 表格（无 <image>，比例保持原图）
#set page(width: 13cm, height: 11.24cm, margin: (top: 0.35cm, bottom: 0.35cm, left: 0.55cm, right: 0.55cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#align(left)[#block(width: 12cm)[
#table(
  columns: (1.6fr, 1fr, 1fr),
  stroke: none,
  inset: (x: 5pt, y: 0.23cm),
  align: (left, center, center),
  table.hline(stroke: 1pt),
  table.header(
    [Mean baseline characteristics],
    table.cell(colspan: 2, align: center)[$A$],
  ),
  table.header([], [1], [0]),
  table.hline(stroke: 0.6pt),
  [Age, years], [46.2], [42.8],
  [Men, %], [54.6], [46.6],
  [White, %], [91.1], [85.4],
  [University, %], [15.4], [9.9],
  [Weight, kg], [72.4], [70.3],
  [Cigarettes/day], [18.6], [21.2],
  [Years smoking], [26.0], [24.1],
  [Little exercise, %], [40.7], [37.9],
  [Inactive life, %], [11.2], [8.9],
  table.hline(stroke: 1pt),
)
]]
