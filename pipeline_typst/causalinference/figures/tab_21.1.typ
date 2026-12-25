// tab_21.1：由原始位图手写转录为纯 Typst 表格（无 <image>，比例保持原图）
#set page(width: 13cm, height: auto, margin: (top: 0.35cm, bottom: 0.35cm, left: 0.55cm, right: 0.55cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#align(left)[#block(width: 12cm)[
#table(
  columns: (0.8fr, 1fr, 1fr, 1fr, 1.5fr),
  stroke: none,
  inset: (x: 5pt, y: 0.26cm),
  align: (center,) * 5,
  table.hline(stroke: 1pt),
  table.header([$N$], [$A_0$], [$L_1$], [$A_1$], [$"Mean " Y$]),
  table.hline(stroke: 0.6pt),
  [2400], [0], [0], [0], [84],
  [1600], [0], [0], [1], [84],
  [2400], [0], [1], [0], [52],
  [9600], [0], [1], [1], [52],
  [4800], [1], [0], [0], [76],
  [3200], [1], [0], [1], [76],
  [1600], [1], [1], [0], [44],
  [6400], [1], [1], [1], [44],
  table.hline(stroke: 1pt),
)
]]
