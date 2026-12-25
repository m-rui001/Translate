// tab_2.1：由原始位图手写转录为纯 Typst 表格（无 <image>，比例保持原图）
#set page(width: 13cm, height: 21.01cm, margin: (top: 0.35cm, bottom: 0.35cm, left: 0.55cm, right: 0.55cm))
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#align(left)[#block(width: 12cm)[
#table(
  columns: (1.8fr, 1fr, 1fr, 1fr, 1fr),
  stroke: none,
  inset: (x: 5pt, y: 0.26cm),
  align: (left, center, center, center, center),
  table.hline(stroke: 1pt),
  table.header([], [$A$], [$Y$], [$Y^(0)$], [$Y^(1)$]),

  table.hline(stroke: 0.6pt),
  [Rheia], [0], [0], [0], [?],
  [Kronos], [0], [1], [1], [?],
  [Demeter], [0], [0], [0], [?],
  [Hades], [0], [0], [0], [?],
  [Hestia], [1], [0], [?], [0],
  [Poseidon], [1], [0], [?], [0],
  [Hera], [1], [0], [?], [0],
  [Zeus], [1], [1], [?], [1],
  [Artemis], [0], [1], [1], [?],
  [Apollo], [0], [1], [1], [?],
  [Leto], [0], [0], [0], [?],
  [Ares], [1], [1], [?], [1],
  [Athena], [1], [1], [?], [1],
  [Hephaestus], [1], [1], [?], [1],
  [Aphrodite], [1], [1], [?], [1],
  [Polyphemus], [1], [1], [?], [1],
  [Persephone], [1], [1], [?], [1],
  [Hermes], [1], [0], [?], [0],
  [Hebe], [1], [0], [?], [0],
  [Dionysus], [1], [0], [?], [0],
  table.hline(stroke: 1pt),
)
]]
