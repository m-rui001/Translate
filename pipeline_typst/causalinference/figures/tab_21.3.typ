// tab_21.3：由原始位图手写转录为纯 Typst 表格（无 <image>，比例保持原图）
#set page(width: 13cm, height: auto, margin: (top: 0.35cm, bottom: 0.35cm, left: 0.55cm, right: 0.55cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#align(left)[#block(width: 12cm)[
#table(
  columns: (0.7fr, 0.7fr, 0.7fr, 2.2fr),
  stroke: none,
  inset: (x: 5pt, y: 0.26cm),
  align: (center, center, center, left),
  table.hline(stroke: 1pt),
  table.header([$A_0$], [$L_1$], [$A_1$], [$"Mean " H_0(psi)$]),
  table.hline(stroke: 0.6pt),
  [0], [0], [0], [$84$],
  [0], [0], [1], [$84$],
  [0], [1], [0], [$52$],
  [0], [1], [1], [$52$],
  [1], [0], [0], [$76 - psi_0$],
  [1], [0], [1], [$76 - psi_0$],
  [1], [1], [0], [$44 - psi_0$],
  [1], [1], [1], [$44 - psi_0$],
  table.hline(stroke: 1pt),
)
]]
