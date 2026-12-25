// 表 11.2 I 类陶瓷电容器类型（温度系数字母码、乘数与容差）
// 原生 Typst 表格，编译为纯矢量 SVG；表头灰底，与原表一致。
#set page(width: 13cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(
  stroke: 0.7pt + rgb("#222222"),
  inset: (x: 4pt, y: 2.2pt),
)
#align(center, table(
  columns: (1.15fr, 1.5fr, 1.55fr, 2.1fr),
  align: (center, center, center, center),
  fill: (_, y) => if y == 0 { rgb("#d9d9d9") } else { white },
  table.header(
    [字母\代码],
    [温度系数 $alpha$ [ppm/K]],
    [温度系数乘数 $alpha$],
    [温度系数容差 $alpha$ [ppm/K]],
  ),
  [C], [0], [0: −1], [G: ±30],
  [B], [0.3], [1: −10], [H: ±60],
  [L], [0.8], [2: −100], [J: ±120],
  [A], [0.9], [3: −1000], [K: ±250],
  [M], [1.0], [4: +1], [L: ±500],
  [P], [1.5], [6: +10], [M: ±1000],
  [R], [2.2], [7: +100], [N: ±2500],
  [S], [3.3], [8: +1000], [],
  [T], [4.7], [], [],
  [V], [5.6], [], [],
  [U], [7.5], [], [],
))
