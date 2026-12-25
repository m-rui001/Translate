// tab_10.2：由原始位图手写转录为纯 Typst 表格（无 <image>，比例保持原图）
#set page(width: 13cm, height: 7.52cm, margin: (top: 0.35cm, bottom: 0.35cm, left: 0.55cm, right: 0.55cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#align(left)[#block(width: 12cm)[
#table(
  columns: (2.0fr, 1fr, 1fr),
  stroke: none,
  inset: (x: 5pt, y: 0.16cm),
  align: (left, center, center),
  table.hline(stroke: 1pt),
  table.header([$L = 1$], [$Y = 1$], [$Y = 0$]),
  table.hline(stroke: 0.6pt),
  [$A = 1$], [4], [76],
  [$A = 0$], [2], [38],
  table.hline(stroke: 1pt),
)

#v(0.8em)
#table(
  columns: (2.0fr, 1fr, 1fr),
  stroke: none,
  inset: (x: 5pt, y: 0.16cm),
  align: (left, center, center),
  table.hline(stroke: 1pt),
  table.header([$L = 0$], [$Y = 1$], [$Y = 0$]),
  table.hline(stroke: 0.6pt),
  [$A = 1$], [20], [20],
  [$A = 0$], [40], [40],
  table.hline(stroke: 1pt),
)
]]
