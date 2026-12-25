// 表 15.3 数字与模拟滤波器
// 原生 Typst 表格编译为纯矢量 SVG；灰色表头与双栏对比。
#set page(width: 15cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.7pt + rgb("#222222"), inset: (x: 6pt, y: 4pt))
#set par(leading: 0.55em)
#align(center, table(
  columns: (1.05fr, 1.7fr, 1.7fr),
  align: (left + horizon, left, left),
  fill: (_, y) => if y == 0 { rgb("#d9d9d9") } else { white },
  table.header([], [模拟滤波器], [数字滤波器]),
  [优点],
  [- 速度快、带宽宽 \
   - 在系统内布置灵活（例如置于电缆入口处）],
  [- 硬件更少、成本更低 \
   - 滤波特性适配通用而灵活],
  [缺点],
  [- 需要硬件，成本较高 \
   - 对改动不灵活],
  [- 带宽取决于采样率（奈奎斯特—香农采样定理） \
   - 物理位置位于微控制器内部],
))
