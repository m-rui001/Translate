// tab_4.1：由原始位图手写转录为纯 Typst 表格（无 <image>，比例保持原图）
#set page(width: 13cm, height: 21.03cm, margin: (top: 0.35cm, bottom: 0.35cm, left: 0.55cm, right: 0.55cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#align(left)[#block(width: 12cm)[
#table(
  columns: (2.0fr, 1fr, 1fr, 1fr),
  stroke: none,
  inset: (x: 5pt, y: 0.26cm),
  align: (left, center, center, center),
  table.hline(stroke: 1pt),
  table.header([], [$V$], [$Y^0$], [$Y^1$]),

  table.hline(stroke: 0.6pt),
  [Rheia], [1], [0], [1],
  [Demeter], [1], [0], [0],
  [Hestia], [1], [0], [0],
  [Hera], [1], [0], [0],
  [Artemis], [1], [1], [1],
  [Leto], [1], [0], [1],
  [Athena], [1], [1], [1],
  [Aphrodite], [1], [0], [1],
  [Persephone], [1], [1], [1],
  [Hebe], [1], [1], [0],
  [Kronos], [0], [1], [0],
  [Hades], [0], [0], [0],
  [Poseidon], [0], [1], [0],
  [Zeus], [0], [0], [1],
  [Apollo], [0], [1], [0],
  [Ares], [0], [1], [1],
  [Hephaestus], [0], [0], [1],
  [Polyphemus], [0], [0], [1],
  [Hermes], [0], [1], [0],
  [Dionysus], [0], [1], [0],
  table.hline(stroke: 1pt),
)
]]
