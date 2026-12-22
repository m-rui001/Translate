#table(
  columns: (auto, auto, auto, auto, auto, auto),
  align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
  stroke: 0.5pt,
  table.header(
    [已知],
    [杨氏模量（#emph("E")）],
    [泊松比（\_ν\_）],
    [体积模量（#emph("B")）],
    [膨胀模量（#emph("D")）],
    [剪切模量（#emph("G")）],
  ),
  [$E, ν$], [$E$], [$ν$], [$E / (3(1 - 2ν))$], [$(1 - ν)E / ((1 + ν)(1 - 2ν))$], [$E / (2(1 + ν))$],
  [$B, E$], [$E$], [$1/2 - E / (6B)$], [$B$], [$3B(3B + E) / (9B - E)$], [$3"BE" / (9B - E)$],
  [$B, ν$], [$3B(1 - 2ν)$], [$ν$], [$B$], [$3B(1 - ν) / (1 + ν)$], [$3B(1 - 2ν) / (2(1 + ν))$],
  [$G, E$], [$E$], [$E / (2G) - 1$], [$"EG" / (3(3G - E))$], [$G(4G - E) / (3G - E)$], [$G$],
  [$G, B$], [$9"BG" / (3B + G)$], [$(3B - 2G) / (6B + 2G)$], [$B$], [$B + 4G / 3$], [$G$],
  [$G, ν$], [$2G(1 + ν)$], [$ν$], [$2G(1 + ν) / (3(1 - 2ν))$], [$2G(1 - ν) / (1 - 2ν)$], [$G$],
)
