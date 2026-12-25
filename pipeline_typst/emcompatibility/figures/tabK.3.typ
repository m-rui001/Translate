// 表 K.3 IEC 61000-3-2 C 类限值（含脚注 a、b）
// 原生 Typst 表格编译为纯矢量 SVG；公式与上标脚注按原表转录。
#set page(width: 12cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.9pt + rgb("#222222"), inset: (x: 6pt, y: 3.5pt))
#align(center, table(
  columns: (1fr, 1.6fr),
  align: center + horizon,
  table.cell(colspan: 2)[*IEC 61000-3-2 C 类设备的限值* #super[a]],
  table.cell[*谐波次数* \ $h$],
  table.cell[*以基波输入电流百分比表示的最大允许谐波电流* \ $%$],
  [2], [2],
  [3], [$30 dot lambda^b$],
  [5], [10],
  [7], [7],
  [9], [5],
  [$11 <= h <= 39$ \ （仅奇次谐波）], [3],
))
#v(3pt)
#text(size: 9pt)[
  #super[a] 对于某些 C 类产品，适用其他发射限值 \
  #super[b] $lambda$ 为电路功率因数
]
