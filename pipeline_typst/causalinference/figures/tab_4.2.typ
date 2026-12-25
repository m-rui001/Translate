// tab_4.2：由原始位图手写转录为纯 Typst 表格（无 <image>，比例保持原图）
#set page(width: 13cm, height: auto, margin: (top: 0.35cm, bottom: 0.35cm, left: 0.55cm, right: 0.55cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#align(left)[#block(width: 12cm)[
#table(
  columns: (2.0fr, 1fr, 1fr, 1fr),
  stroke: none,
  inset: (x: 5pt, y: 0.26cm),
  align: (left, center, center, center),
  table.cell(colspan: 4, align: left)[Stratum $V = 0$],
  table.hline(stroke: 1pt),
  table.header([], [$L$], [$A$], [$Y$]),

  table.hline(stroke: 0.6pt),
  [Cybele], [0], [0], [0],
  [Saturn], [0], [0], [1],
  [Ceres], [0], [0], [0],
  [Pluto], [0], [0], [0],
  [Vesta], [0], [1], [0],
  [Neptune], [0], [1], [0],
  [Juno], [0], [1], [1],
  [Jupiter], [0], [1], [1],
  [Diana], [1], [0], [0],
  [Phoebus], [1], [0], [1],
  [Latona], [1], [0], [0],
  [Mars], [1], [1], [1],
  [Minerva], [1], [1], [1],
  [Vulcan], [1], [1], [1],
  [Venus], [1], [1], [1],
  [Seneca], [1], [1], [1],
  [Proserpina], [1], [1], [1],
  [Mercury], [1], [1], [0],
  [Juventas], [1], [1], [0],
  [Bacchus], [1], [1], [0],
  table.hline(stroke: 1pt),
)
]]
