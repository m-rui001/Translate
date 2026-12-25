// 表 K.13 IEC 61000-4-8 磁场抗扰度测试等级
// 原生 Typst 表格编译为纯矢量 SVG；连续磁场与短时脉冲磁场两栏，附注 X。
#set page(width: 15cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 1pt + rgb("#111111"), inset: (x: 6pt, y: 4pt))
#align(center, table(
  columns: (1fr, 1.35fr, 1.35fr),
  align: center + horizon,
  table.header(
    [*测试级别*],
    [*连续场强*],
    [*脉冲（1 至 3 秒）场强*],
  ),
  [1], [1 A/m], [不适用],
  [2], [3 A/m], [不适用],
  [3], [10 A/m], [不适用],
  [4], [30 A/m], [300 A/m],
  [5], [100 A/m], [1000 A/m],
  [X], [特别], [特别],
))
#v(3pt)
#text(size: 9.4pt)[X 是开放测试级别。该抗扰度测试等级可以在EMC产品标准中规定。]
