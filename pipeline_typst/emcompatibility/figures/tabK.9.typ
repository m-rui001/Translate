// 表 K.9 IEC 61000-4-4 EFT（群脉冲）电压测试等级
// 原生 Typst 表格编译为纯矢量 SVG；三层表头，端口分组 colspan，脚注 a。
#set page(width: 17cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.9pt + rgb("#222222"), inset: (x: 5pt, y: 3pt))
#align(center, table(
  columns: (0.9fr, 1.15fr, 1.15fr, 1.15fr, 1.15fr),
  align: center + horizon,
  table.header(
    table.cell(colspan: 5, align: center)[*开路输出测试电压和脉冲重复频率*],
    table.cell(rowspan: 3, align: center + horizon)[*测试级别*],
    table.cell(colspan: 2, align: center)[*电源端口、接地端口(PE)*],
    table.cell(colspan: 2, align: center)[*信号和控制端口*],
    [*电压峰值* \ [kV]], [*重复频率* \ [kHz]],
    [*电压峰值* \ [kV]], [*重复频率* \ [kHz]],
  ),
  [1], [0.5], [5 或 100], [0.25], [5 或 100],
  [2], [1], [5 或 100], [0.5], [5 或 100],
  [3], [2], [5 或 100], [1], [5 或 100],
  [4], [4], [5 或 100], [2], [5 或 100],
  [X#super[a]], [特别], [特别], [特别], [特别],
))
#v(3pt)
#text(size: 8.4pt)[#super[a] “X”可以是高于、低于或介于其他等级之间的任意等级；具体等级应在专用设备规范中规定。]
