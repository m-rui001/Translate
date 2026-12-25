// tab_1.1：由原始位图手写转录为纯 Typst 表格（无 <image>，比例保持原图）
#set page(width: 13cm, height: 21.01cm, margin: (top: 0.35cm, bottom: 0.35cm, left: 0.55cm, right: 0.55cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#align(left)[#block(width: 12cm)[
#table(
  columns: (2.3fr, 1fr, 1fr),
  stroke: none,
  inset: (x: 5pt, y: 0.26cm),
  align: (left, center, center),
  table.hline(stroke: 1pt),
  table.header([], [$Y^(a=0)$], [$Y^(a=1)$]),

  table.hline(stroke: 0.6pt),
  [Rheia], [0], [1],
  [Kronos], [1], [0],
  [Demeter], [0], [0],
  [Hades], [0], [0],
  [Hestia], [0], [0],
  [Poseidon], [1], [0],
  [Hera], [0], [0],
  [Zeus], [0], [1],
  [Artemis], [1], [1],
  [Apollo], [1], [0],
  [Leto], [0], [1],
  [Ares], [1], [1],
  [Athena], [1], [1],
  [Hephaestus], [0], [1],
  [Aphrodite], [0], [1],
  [Polyphemus], [0], [1],
  [Persephone], [1], [1],
  [Hermes], [1], [0],
  [Hebe], [1], [0],
  [Dionysus], [1], [0],
  table.hline(stroke: 1pt),
)
]]
