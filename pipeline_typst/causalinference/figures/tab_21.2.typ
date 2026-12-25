// tab_21.2：由原始位图手写转录为纯 Typst 表格（无 <image>，比例保持原图）
#set page(width: 13cm, height: auto, margin: (top: 0.35cm, bottom: 0.35cm, left: 0.55cm, right: 0.55cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#align(left)[#block(width: 12cm)[
#table(
  columns: (0.7fr, 0.7fr, 0.7fr, 2.2fr),
  stroke: none,
  inset: (x: 5pt, y: 0.26cm),
  align: (center, center, center, left),
  table.hline(stroke: 1pt),
  table.header([$A_0$], [$L_1$], [$A_1$], [$"Mean " H_1(psi)$]),
  table.hline(stroke: 0.6pt),
  [0], [0], [0], [$84$],
  [0], [0], [1], [$84 - psi_(1,1)$],
  [0], [1], [0], [$52$],
  [0], [1], [1], [$52 - psi_(11) - psi_(12)$],
  [1], [0], [0], [$76$],
  [1], [0], [1], [$76 - psi_(11) - psi_(13)$],
  [1], [1], [0], [$44$],
  [1], [1], [1], [$44 - psi_(11) - psi_(12) - psi_(13) - psi_(14)$],
  table.hline(stroke: 1pt),
)
]]
