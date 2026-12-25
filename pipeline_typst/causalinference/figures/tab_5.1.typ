// tab_5.1：由原始位图手写转录为纯 Typst 表格（无 <image>，比例保持原图）
#set page(width: 13cm, height: 5.38cm, margin: (top: 0.35cm, bottom: 0.35cm, left: 0.55cm, right: 0.55cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#align(left)[#block(width: 12cm)[
#table(
  columns: (2.3fr, 1fr, 1fr),
  stroke: none,
  inset: (x: 5pt, y: 0.19cm),
  align: (left, center, center),
  table.hline(stroke: 1pt),
  table.header([Type], [$Y^(a=0)$], [$Y^(a=1)$]),

  table.hline(stroke: 0.6pt),
  [Doomed], [1], [1],
  [Helped], [1], [0],
  [Hurt], [0], [1],
  [Immune], [0], [0],
  table.hline(stroke: 1pt),
)
]]
