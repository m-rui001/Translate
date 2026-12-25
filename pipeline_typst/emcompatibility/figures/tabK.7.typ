// 表 K.7 ESD 抗扰度测试等级选择说明
// 原生 Typst 表格编译为纯矢量 SVG；双层表头与 X 标记行。
#set page(width: 17cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.9pt + rgb("#222222"), inset: (x: 5pt, y: 3.5pt))
#align(center, table(
  columns: (0.85fr, 1.5fr, 1.3fr, 1.35fr, 1.15fr),
  align: center + horizon,
  table.cell(rowspan: 2, align: center + horizon)[*测试级别*],
  table.cell(colspan: 4, align: center)[*选择 ESD 抗扰度测试级别的说明*],
  [*相对湿度，低至如下所述*],
  [*防静电材料*],
  [*合成材料*],
  [*最高电压*],
  [1], [35%], [X], [], [2kV],
  [2], [10%], [X], [], [4kV],
  [3], [50%], [], [X], [8kV],
  [4], [10%], [], [X], [15伏],
))
