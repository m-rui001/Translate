// 表 16.1 给定频率 f_max [赫兹] 与 PCB 材料 ε_r 的 λ/10
// 原生 Typst 表格编译为纯矢量 SVG；隔行浅灰底，六列数值逐格转录。
#set page(width: 16.5cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.7pt + rgb("#222222"), inset: (x: 4pt, y: 3pt))
#align(center, table(
  columns: (1.55fr, 1.15fr, 1.1fr, 1.0fr, 1.0fr, 1.0fr),
  align: center + horizon,
  fill: (_, y) => if y == 0 { rgb("#d9d9d9") } else if calc.odd(y) { rgb("#f2f2f2") } else { white },
  table.header(
    [PCB 上的最小上升/下降时间 [nsec]],
    [PCB 上最高频率 $f_"max"$],
    [$epsilon_r = 3.5$（陶瓷+PTFE）时的 $lambda \/ 10$ [mm]],
    [$epsilon_r = 4.5$（FR-4）时的 $lambda \/ 10$ [mm]],
    [$epsilon_r = 6$（高频层压板）时的 $lambda \/ 10$ [mm]],
    [$epsilon_r = 11$（高频层压板）时的 $lambda \/ 10$ [mm]],
  ),
  [500],   [0.7 MHz], [22908], [20203], [17496], [12922],
  [200], [1.75 MHz], [9163], [8081], [6999], [5169],
  [100], [3.5 MHz], [4582], [4041], [3499], [2584],
  [50.0], [7 MHz], [2291], [2020], [1750], [1292],
  [20.0], [17.5 MHz], [916], [808], [700], [517],
  [10.0], [35 MHz], [458], [404], [350], [258],
  [5.00], [70 MHz], [229], [202], [175], [129],
  [2.00], [175 MHz], [92], [81], [70], [52],
  [1.00], [350 MHz], [46], [40], [35], [26],
  [0.50], [700 MHz], [23], [20], [17], [13],
  [0.20], [1.75 GHz], [9.2], [8.1], [7.0], [5.2],
  [0.10], [3.5 GHz], [4.6], [4.0], [3.5], [2.6],
  [0.05], [7 GHz], [2.3], [2.0], [1.7], [1.3],
  [0.02], [17.5 GHz], [0.9], [0.8], [0.7], [0.5],
  [0.01], [35 GHz], [0.5], [0.4], [0.3], [0.3],
))
