// 表 K.5 ESD 放电电流波形参数
// 原生 Typst 表格编译为纯矢量 SVG；双层表头（Discharge Current Waveform Parameter）。
#set page(width: 17cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.9pt + rgb("#222222"), inset: (x: 5pt, y: 3.5pt))
#align(center, table(
  columns: (0.85fr, 1.15fr, 1.35fr, 1.3fr, 1.25fr, 1.25fr),
  align: center + horizon,
  table.cell(rowspan: 2, align: center + horizon)[*测试级别*],
  table.cell(colspan: 5, align: center)[*放电电流波形参数*],
  [#strong[显示电压]],
  [#strong[首次放电电流峰值\* \ （± 10 %）]],
  [#strong[上升时间 $t_r$，带放电开关]],
  [#strong[30 ns 时电流\* \ （± 30 %）]],
  [#strong[60 ns 时电流\* \ （± 30 %）]],
  [1], [2kV], [7.5 A], [0.7 至 1 纳秒], [4], [2],
  [2], [4kV], [15 A], [0.7 至 1 纳秒], [8], [4],
  [3], [6kV], [22.5 A], [0.7 至 1 纳秒], [12], [6],
  [4], [8kV], [30 A], [0.7 至 1 纳秒], [16], [8],
  table.cell(colspan: 6, align: left)[ESD 测试发生器的输出电流波形必须与所需波形匹配。],
))
