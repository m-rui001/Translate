// 表 K.15 IEC 61000-4-11 交流电压中断测试等级
// 原生 Typst 表格编译为纯矢量 SVG；标题跨列，表下三条注释。
#set page(width: 17cm, height: auto, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.4pt, lang: "zh", region: "cn")
#show table: set par(first-line-indent: 0pt, justify: false)
#set table(stroke: 0.9pt + rgb("#222222"), inset: (x: 5pt, y: 3pt))
#align(center, table(
  columns: (0.7fr, 5fr),
  align: center + horizon,
  table.cell(colspan: 2, align: center)[*短时中断的首选测试等级和持续时间*],
  [*类别*], table.cell(align: center)[*50 Hz/60 Hz 短时中断（$t_s$）的抗扰度测试等级和持续时间*],
  [1], [根据 EUT 要求具体情况而定。],
  [2], [250/300 个周期期间为 0%],
  [3], [250/300 个周期期间为 0%],
  [X], [X],
))
#v(3pt)
#text(size: 9pt)[
  - 类别：按 IEC 61000-2-4 划分的类别；见附录 B \
  - X 类：由产品委员会定义。对于直接或间接连接到公共网络的设备，其严酷度不得低于 2 类 \
  - 示例：“250/300 个周期”表示“50 Hz 测试 250 个周期”和“60 Hz 测试 300 个周期”
]
