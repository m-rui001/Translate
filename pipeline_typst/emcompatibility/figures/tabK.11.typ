// 表 K.11 IEC 61000-4-5 浪涌测试最大电流
// 原生 Typst 表格编译为纯矢量 SVG；六列，按电压等级与 R_out+R_ext 列出峰值电流与示例。
#set page(width: 17cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.9pt + rgb("#222222"), inset: (x: 5pt, y: 3pt))
#align(center, table(
  columns: (0.85fr, 1fr, 1fr, 1fr, 1fr, 1.6fr),
  align: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, left + horizon),
  table.cell(colspan: 6, align: center)[*取决于电压等级和 R*#sub[ext]* 的最大峰值电流（±10%）*],
  table.cell(rowspan: 2, align: center + horizon)[*R*#sub[out] + *R*#sub[ext]],
  table.cell(colspan: 4, align: center)[*电压测试电平*],
  table.cell(rowspan: 2, align: center + horizon)[*示例*],
  [测试级别 1 \ *500 V*], [测试级别 2 \ *1 kV*], [测试级别 3 \ *2 kV*], [测试级别 4 \ *4kV*],
  [2 Ω], [250 A], [500 A], [1 kA], [2 kA], [交流（直流）电源：线对线],
  [12 Ω], [42 A], [84 A], [167 A], [334 A], [交流（直流）电源：线对地],
  [42 Ω], [12 A], [24 A], [48 A], [96 A], [信号：线对线、线对地],
))
