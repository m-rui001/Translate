// 表 K.8 IEC 61000-4-3 RF 抗扰度测试等级
// 原生 Typst 表格编译为纯矢量 SVG；两列测试等级与场强，附脚注 a。
#set page(width: 9cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 1pt + rgb("#111111"), inset: (x: 6pt, y: 4pt))
#align(center, table(
  columns: (1fr, 1.4fr),
  align: center + horizon,
  table.header([*测试级别*], [*场强*]),
  [1], [1 V/m],
  [2], [3 V/m],
  [3], [10 V/m],
  [4], [30 V/m],
  [X#super[a]], [特别],
))
#v(3pt)
#text(size: 9pt)[#super[a] X 为开放测试电平，相应场强可为任意值；该测试电平可在 EMC 产品标准中规定。]
