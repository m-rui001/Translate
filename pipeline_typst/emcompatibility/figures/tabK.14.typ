// 表 K.14 IEC 61000-4-11 交流电压跌落测试等级
// 原生 Typst 表格编译为纯矢量 SVG；标题跨列、Class 2 合并列、表下三条注释。
#set page(width: 17cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.4pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.9pt + rgb("#222222"), inset: (x: 5pt, y: 3pt))
#align(center, table(
  columns: (0.7fr, 1fr, 1fr, 1.05fr, 1.05fr, 1.05fr),
  align: center + horizon,
  table.cell(colspan: 6, align: center)[*电压骤降的首选测试级别和持续时间。*],
  [*类别*], table.cell(colspan: 5, align: center)[*50 Hz/60 Hz 电压跌落（$t_s$）的抗扰度测试等级和持续时间*],
  [1], table.cell(colspan: 5)[根据 EUT 要求具体情况而定。],
  [2], [\ 0.5 周期期间为 0%], [\ 1 个周期期间为 0%], table.cell(colspan: 3)[\ 25/30 个周期为 70%],
  [3], [\ 0.5 周期期间为 0%], [\ 1 个周期期间为 0%], [\ 10/12 个周期期间为 40%], [\ 25/30 个周期期间为 70%], [\ 250/300 个周期期间为 80%],
  [X], [X], [X], [X], [X], [X],
))
#v(3pt)
#text(size: 9pt)[
  - 类别：按 IEC 61000-2-4 划分的类别；见附录 B \
  - X 类：由产品委员会定义。对于直接或间接连接到公共网络的设备，其严酷度不得低于 2 类 \
  - 示例：“25/30 个周期”表示“50 Hz 测试 25 个周期”和“60 Hz 测试 30 个周期”
]
