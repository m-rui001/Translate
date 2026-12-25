// 表 16.2 IO 滤波器电容与数据速率（经验法则）
// 原生 Typst 表格编译为纯矢量 SVG；两列居中，灰色表头。
#set page(width: 14.5cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.4pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.7pt + rgb("#222222"), inset: (x: 6pt, y: 4pt))
#align(center, table(
  columns: (1fr, 1.2fr),
  align: center + horizon,
  fill: (_, y) => if y == 0 { rgb("#d9d9d9") } else { white },
  table.header(
    [数据速率],
    [将 EMC、EMI、ESD 电容器用作 IO 滤波器的经验法则],
  ),
  [100 kbit/s], [小于 100 pF],
  [1 Mbit/s], [小于 22 pF],
  [10 Mbit/s], [小于 10 pF],
  [100 Mbit/s], [采用 $C$ < 1 pF 的 TVS 二极管],
  [>1 Gbit/s], [采用 $C$ < 0.1 pF 的 TVS 二极管],
))
