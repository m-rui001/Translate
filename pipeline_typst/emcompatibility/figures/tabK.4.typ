// 表 K.4 IEC 61000-3-2 D 类限值
// 原生 Typst 表格编译为纯矢量 SVG；三列限值，公式按原表排版。
#set page(width: 16.5cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.9pt + rgb("#222222"), inset: (x: 6pt, y: 3.5pt))
#align(center, table(
  columns: (1fr, 1.6fr, 1.6fr),
  align: center + horizon,
  table.cell(colspan: 3)[*IEC 61000-3-2 D 类设备的限值*],
  table.cell[*谐波次数* \ $h$],
  table.cell[*每瓦最大允许谐波电流* \ mA/W],
  table.cell[*最大允许谐波电流* \ A],
  [3], [3.40], [2.30],
  [5], [1.90], [1.14],
  [7], [1.00], [0.77],
  [9], [0.5], [0.40],
  [11], [0.35], [0.33],
  [$13 <= h <= 39$ \ （仅奇次谐波）], [$3.85 / h$], [$0.15 dot 15 / h$],
))
