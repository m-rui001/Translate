// 表 K.1 CISPR 11 组与类
// 原生 Typst 表格编译为纯矢量 SVG；三列对照，表头灰底。
#set page(width: 16.5cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 1pt + rgb("#111111"), inset: (x: 6pt, y: 5pt))
#align(center, table(
  columns: (1fr, 1.5fr, 1.6fr),
  align: (left + horizon, left + horizon, left + horizon),
  fill: (_, y) => if y == 0 { rgb("#f2f2f2") } else { white },
  table.header(
    [*CISPR 11*],
    [*第 1 组* \（所有其他 ISM）],
    [*第 2 组* \（带有故意辐射射频的 ISM）],
  ),
  [*A 级* \（工业）],
  [非预期射频发射器。 \ 工业环境。],
  [有意的射频发射器。 \ 工业环境。],
  [*B 级* \（住宅）],
  [非预期射频发射器。 \ 国内环境。],
  [有意的射频发射器。 \ 国内环境。],
))
