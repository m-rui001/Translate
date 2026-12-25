// 表 15.1 有源与无源滤波器：优缺点
// 原生 Typst 表格编译为纯矢量 SVG；灰色表头与对比双栏。
#set page(width: 15cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.7pt + rgb("#222222"), inset: (x: 6pt, y: 4pt))
#set par(leading: 0.55em)
#align(center, table(
  columns: (1.05fr, 1.6fr, 1.6fr),
  align: (left + horizon, left, left),
  fill: (_, y) => if y == 0 { rgb("#d9d9d9") } else { white },
  table.header([], [有源滤波器], [无源滤波器]),
  [优点],
  [- 设计自由度更高 \
   - 通带到阻带的过渡更陡 \
   - 可获得 > 0 dB 的增益],
  [- 设计简单（稳定） \
   - 占用空间小 \
   - 成本低],
  [缺点],
  [- 设计较复杂（失调电压、非线性、电源） \
   - 成本较高（运算放大器） \
   - 可能不稳定（振荡）],
  [- 设计受限（增益、通带到阻带过渡） \
   - 通带到阻带过渡受限 \
   - 无法获得 > 0 dB 的增益],
))
