// 表 11.3 II 类与 III 类陶瓷电容器类型（温度范围、数值码、容差与类别）
// 原生 Typst 表格；Class II / Class III 使用 rowspan 合并单元格。
#set page(width: 16cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(
  stroke: 0.7pt + rgb("#222222"),
  inset: (x: 4pt, y: 2.2pt),
)
#align(center, table(
  columns: (0.8fr, 1.5fr, 1.0fr, 1.5fr, 0.8fr, 2.4fr, 1.0fr),
  align: (center, center, center, center, center, center, center),
  fill: (_, y) => if y == 0 { rgb("#d9d9d9") } else { white },
  table.header(
    [字母\代码],
    [范围下限温度 [°C]],
    [数字\代码],
    [范围上限温度 [°C]],
    [字母\代码],
    [温度范围内的最大电容变化 [%]],
    [班级],
  ),
  // 第 1 组：Z / +10 / 2 / +45 / A / ±1.0
  [Z], [+10], [2], [+45], [A], [±1.0],
  table.cell(rowspan: 9)[二级],
  [Y], [−30], [4], [+65], [B], [±1.5],
  [X], [−55], [5], [+85], [C], [±2.2],
  [], [], [6], [+105], [D], [±3.3],
  [], [], [7], [+125], [E], [±4.7],
  [], [], [8], [+150], [F], [±7.5],
  [], [], [9], [+200], [P], [±10],
  [], [], [], [], [R], [±15],
  [], [], [], [], [S], [±22],
  // Class III：L / T / U / V
  [], [], [], [], [L], [+15 至 −40],
  table.cell(rowspan: 4)[三级],
  [], [], [], [], [T], [+22 至 −33],
  [], [], [], [], [U], [+22 至 −56],
  [], [], [], [], [V], [+22 至 −82],
))
