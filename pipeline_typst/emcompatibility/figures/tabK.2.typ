// 表 K.2 IEC 61000-3-2 A 类限值
// 原生 Typst 表格编译为纯矢量 SVG；奇次/偶次谐波分组行，公式按原表排版。
#set page(width: 12cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.9pt + rgb("#222222"), inset: (x: 6pt, y: 3.5pt))
#align(center, table(
  columns: (1fr, 1.6fr),
  align: center + horizon,
  table.cell(colspan: 2)[*IEC 61000-3-2 A 类设备的限值*],
  table.cell[ *谐波次数* \ $h$ ],
  table.cell[ *最大允许谐波电流* \ $A$ ],
  table.cell(colspan: 2)[*奇次谐波*],
  [3], [2.30],
  [5], [1.14],
  [7], [0.77],
  [9], [0.40],
  [11], [0.33],
  [13], [0.21],
  [$15 <= h <= 39$], [$0.15 dot 15 / h$],
  table.cell(colspan: 2)[*偶次谐波*],
  [2], [1.08],
  [4], [0.43],
  [6], [0.30],
  [$8 <= h <= 40$], [$0.23 dot 8 / h$],
))
