// 表 K.12 IEC 61000-4-6 传导 RF 抗扰度测试等级
// 原生 Typst 表格编译为纯矢量 SVG；电压用 dBuV 与 V 两种单位，附脚注 a、b。
#set page(width: 13.5cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 1pt + rgb("#111111"), inset: (x: 6pt, y: 4pt))
#align(center, table(
  columns: (1.1fr, 1fr, 0.85fr),
  align: center + horizon,
  table.cell(colspan: 3, align: center)[*频率范围 150 kHz 至 80 MHz*],
  table.cell(rowspan: 2, align: center + horizon)[*测试级别*],
  table.cell(colspan: 2, align: center)[*电压 $V_0$（电动势）* \ *[V]*],
  [*[dBuV]*], [*[V]*#super[*b*]] ,
  [1], [120], [1],
  [2], [130], [3],
  [3], [140], [10],
  [X#super[a]], table.cell(colspan: 2)[特别],
))
#v(3pt)
#text(size: 9.4pt)[
  #super[a] X 为开放测试电平 \
  #super[b] 未调制电动势信号的均方根（RMS）值
]
