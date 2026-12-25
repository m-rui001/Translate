// 表 K.10 IEC 61000-4-5 浪涌电压测试等级
// 原生 Typst 表格编译为纯矢量 SVG；标题行跨列，脚注 a。
#set page(width: 12cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 1pt + rgb("#111111"), inset: (x: 6pt, y: 4pt))
#align(center, table(
  columns: (1fr, 1.4fr),
  align: center + horizon,
  table.cell(colspan: 2, align: center)[*开路输出测试电压*],
  [*测试级别*], [*电压峰值±10%* \ [kV]],
  [1], [0.5],
  [2], [1],
  [3], [2],
  [4], [4],
  [X#super[a]], [特别],
))
#v(3pt)
#text(size: 9pt)[#super[a] “X”可以是高于、低于或介于其他等级之间的任意等级；具体等级应在专用设备规范中规定。]
