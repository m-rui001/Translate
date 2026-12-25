// tab_5.2：由原始位图手写转录为纯 Typst 表格（无 <image>，比例保持原图）
#set page(width: 13cm, height: auto, margin: (top: 0.35cm, bottom: 0.35cm, left: 0.55cm, right: 0.55cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#align(left)[#block(width: 12cm)[
#table(
  columns: (1.5fr, 1fr, 1fr, 1fr, 1fr),
  stroke: none,
  inset: (x: 5pt, y: 0.25cm),
  align: (left, center, center, center, center),
  table.hline(stroke: 1pt),
  table.header(table.cell(colspan: 5, align: center)[$Y^(a,e)$ for each $a, e$ value]),
  table.hline(stroke: 0.6pt),
  table.header([Type], [$1, 1$], [$0, 1$], [$1, 0$], [$0, 0$]),

  table.hline(stroke: 0.6pt),
  [1], [1], [1], [1], [1],
  [2], [1], [1], [1], [0],
  [3], [1], [1], [0], [1],
  [4], [1], [1], [0], [0],
  [5], [1], [0], [1], [1],
  [6], [1], [0], [1], [0],
  [7], [1], [0], [0], [1],
  [8], [1], [0], [0], [0],
  [9], [0], [1], [1], [1],
  [10], [0], [1], [1], [0],
  [11], [0], [1], [0], [1],
  [12], [0], [1], [0], [0],
  [13], [0], [0], [1], [1],
  [14], [0], [0], [1], [0],
  [15], [0], [0], [0], [1],
  [16], [0], [0], [0], [0],
  table.hline(stroke: 1pt),
)
]]
