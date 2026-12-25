// 表 13.1 电缆屏蔽到地终接：一端与两端对比
// 原生 Typst 表格编译为纯矢量 SVG；表头灰底，保留加粗关键词。
#set page(width: 16.5cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(
  stroke: 0.7pt + rgb("#222222"),
  inset: (x: 6pt, y: 5pt),
)
#set par(leading: 0.6em)
#align(center, table(
  columns: (1.05fr, 2.1fr, 2.1fr),
  align: (center + horizon, left, left),
  fill: (_, y) => if y == 0 { rgb("#d9d9d9") } else { white },
  table.header(
    [],
    [电缆屏蔽层在一侧连接到底盘/接地],
    [电缆屏蔽层两侧均连接至机箱/接地],
  ),
  [优势],
  [- 无#strong[低频]屏蔽层电流 \
   - 对低频#strong[电场]具有良好的屏蔽效能],
  [- 对#strong[高频]具有良好的屏蔽效能 \
   - 电缆屏蔽层不会成为#strong[天线]],

  [缺点],
  [- 屏蔽层可能成为#strong[天线]（例如 $l = lambda\/4$） \
   - 对#strong[磁场]的屏蔽效能低],
  [- 屏蔽层中的#strong[低频噪声电流]可能将噪声电压耦合到导线上],
))
